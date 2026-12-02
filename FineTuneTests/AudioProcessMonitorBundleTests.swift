// FineTuneTests/AudioProcessMonitorBundleTests.swift
//
// Nested helper apps (Electron/Chromium renderers inside Contents/Frameworks) are listed by
// NSWorkspace as running .app bundles. They must not be treated as top-level apps, or their
// audio splits into a separate "Helper" row instead of merging into the parent app.

import AppKit
import Foundation
import Testing
@testable import FineTune

@Suite @MainActor struct AudioProcessMonitorBundleTests {
    @Test func topLevelAppIsReal() {
        #expect(AudioProcessMonitor.isTopLevelAppBundle(URL(fileURLWithPath: "/Applications/Discord.app")))
    }

    @Test func nestedHelperAppIsNotReal() {
        let url = URL(fileURLWithPath: "/Applications/Discord.app/Contents/Frameworks/Discord Helper (Renderer).app")
        #expect(!AudioProcessMonitor.isTopLevelAppBundle(url))
    }

    @Test func xpcServiceAndNilAreNotReal() {
        #expect(!AudioProcessMonitor.isTopLevelAppBundle(URL(fileURLWithPath: "/System/Library/Frameworks/WebKit.framework/XPCServices/com.apple.WebKit.GPU.xpc")))
        #expect(!AudioProcessMonitor.isTopLevelAppBundle(nil))
    }
    @Test("Discord renderer resolves to the parent bundle used for the real name and icon")
    func discordRendererResolvesToDiscordBundle() {
        let path = "/Applications/Discord.app/Contents/Frameworks/Discord Helper (Renderer).app"
        let parent = AudioProcessMonitor.topLevelAppBundleURL(URL(fileURLWithPath: path))
        #expect(parent?.path == "/Applications/Discord.app")
    }

    @Test("Multiple Roblox Studio processes share one stable row and one list of audio clients")
    func robloxWindowsShareOneRow() throws {
        let icon = NSImage(size: .init(width: 16, height: 16))
        let first = AudioApp(id: 42, processObjectIDs: [101], name: "Roblox Studio", icon: icon, bundleID: "com.Roblox.RobloxStudio")
        let other = AudioApp(id: 43, processObjectIDs: [102, 103], name: "Roblox Studio", icon: icon, bundleID: "com.Roblox.RobloxStudio")
        let third = AudioApp(id: 44, processObjectIDs: [104], name: first.name, icon: icon, bundleID: first.bundleID)
        let fourth = AudioApp(id: 45, processObjectIDs: [105], name: first.name, icon: icon, bundleID: first.bundleID)
        let player = AudioApp(id: 46, processObjectIDs: [106], name: "Roblox", icon: icon, bundleID: "com.roblox.RobloxPlayer")
        var bundleIDs: [String: pid_t] = [:]
        let grouped = AudioProcessMonitor.groupRunningApps([other, player, first, third, fourth], bundleIDs: &bundleIDs)
        #expect(grouped.count == 2)
        let row = try #require(grouped.first { $0.bundleID == first.bundleID })
        #expect(row.name == "Roblox Studio")
        #expect(row.icon === icon)
        #expect(row.processObjectIDs == [101, 102, 103, 104, 105])

        let unbundledProcess = AudioApp(id: first.id, processObjectIDs: [107], name: "Other", icon: icon, bundleID: nil)
        _ = AudioProcessMonitor.groupRunningApps([player], bundleIDs: &bundleIDs)
        let remaining = AudioProcessMonitor.groupRunningApps(
            [other, player, third, fourth, unbundledProcess], bundleIDs: &bundleIDs
        )
        let remainingStudio = try #require(remaining.first { $0.bundleID == first.bundleID })
        #expect(remainingStudio.id == row.id)
        #expect(remainingStudio.id != unbundledProcess.id)
        #expect(remainingStudio.processObjectIDs == [102, 103, 104, 105])
    }

    @Test("An app stays listed after its audio clients vanish and is removed when it quits")
    func openAppOutlivesItsCoreAudioClients() {
        let app = AudioApp(id: -1, processObjectIDs: [101], name: "Google Chrome", icon: NSImage(), bundleID: "com.google.Chrome")
        let open: Set<String> = ["com.google.Chrome"]
        let paused = AudioProcessMonitor.retainIdleApps([app], streamingApps: [], openBundleIDs: open)
        #expect(paused.map(\.id) == [app.id])
        #expect(AudioProcessMonitor.retainIdleApps(paused, streamingApps: [app], openBundleIDs: open).isEmpty)
        #expect(AudioProcessMonitor.retainIdleApps(paused, streamingApps: [], openBundleIDs: []).isEmpty)
    }

}
