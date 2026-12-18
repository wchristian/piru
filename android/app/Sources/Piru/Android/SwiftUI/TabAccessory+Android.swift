// The iOS tab-bar bottom accessory, which holds Piru's Log button and live-session pill.
// Compose's navigation bar has no accessory slot, so the content floats just above the bar.
// iOS minimizes the tab bar on scroll and folds the accessory inline beside it; the Material bar
// stays put, so here the accessory folds on its own: scrolling toward the end shrinks it to a
// small capsule on the trailing side in its inline placement, and scrolling back or changing
// tabs expands it. The scroll direction comes from Skip/AndroidDockFoldComposer.kt.

import SkipBridge
import SwiftUI

enum TabViewBottomAccessoryPlacement: Equatable {
    case expanded
    case inline
}

extension EnvironmentValues {
    @Entry var tabViewBottomAccessoryPlacement: TabViewBottomAccessoryPlacement? = .expanded
}

extension View {
    func tabViewBottomAccessory(@ViewBuilder content: () -> some View) -> some View {
        AndroidAccessoryHost(tabs: self, accessory: content())
    }

    /// Room below a tab's scroll content, so that its last row can scroll clear of the dock,
    /// which floats over every tab and, folded, still covers the trailing side. iOS needs none:
    /// its tab bar minimizes on scroll and takes the accessory along. Vendor patch 0022 keeps
    /// the scroll views nested in a screen from adding the room again.
    func dockClearance() -> some View {
        let dockTop = DockMetrics.expandedHeight + DockMetrics.navigationBarClearance - DockMetrics.navigationBarHeight
        return contentMargins(.bottom, dockTop + Spacing.xxl, for: .scrollContent)
    }
}

private enum DockMetrics {
    /// How far the dock sits above the bottom: the Material navigation bar and a gap.
    static let navigationBarClearance: CGFloat = 88

    /// SkipUI's navigation bar, where a tab's content ends.
    static let navigationBarHeight: CGFloat = 80

    static let expandedHeight: CGFloat = 52
}

/// Whether the dock is folded, written by the scroll observer and the tab bar.
@Observable
final class DockFold {
    static let shared = DockFold()

    var isFolded = false

    private init() {}
}

/// Receives the scroll direction from Skip/AndroidDockFoldComposer.kt.
/* SKIP @bridge */ public final class AndroidDockFold: @unchecked Sendable {
    /* SKIP @bridge */ public static let shared = AndroidDockFold()

    private init() {}

    /* SKIP @bridge */ public func setFolded(_ folded: Bool) {
        Task(name: "Dock fold") { @MainActor in
            let fold = DockFold.shared
            if fold.isFolded != folded {
                fold.isFolded = folded
            }
        }
    }
}

/// The tabs under the scroll observer, with the dock over them. Only the dock reads the fold,
/// so folding never re-renders the tabs.
private struct AndroidAccessoryHost<Tabs: View, Accessory: View>: View {
    let tabs: Tabs
    let accessory: Accessory

    var body: some View {
        let children = tabs.Java_viewOrEmpty
        return ComposeView {
            try! AnyDynamicObject(className: "piru.module.AndroidDockFoldComposer", children)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay(alignment: .bottom) {
            FoldingDock(accessory: accessory)
        }
    }
}

private struct FoldingDock<Accessory: View>: View {
    let accessory: Accessory

    @Environment(\.appNavigator) private var navigator

    /// The folded capsule's size: about the width iOS gives the inline accessory between the
    /// minimized tab bar's two buttons, which is the layout the inline placement is drawn for.
    private static var foldedSize: CGSize { CGSize(width: 200, height: 44) }

    var body: some View {
        let folded = DockFold.shared.isFolded
        // The spacer, not a trailing-aligned `maxWidth: .infinity` frame, puts the folded
        // capsule on the right: on Android a view's modifiers become one Compose node, where
        // that frame's fill would override the capsule's width and stretch its background.
        HStack(spacing: 0) {
            if folded {
                Spacer(minLength: 0)
            }
            accessory
                .environment(\.tabViewBottomAccessoryPlacement, folded ? .inline : .expanded)
                .frame(
                    minWidth: folded ? Self.foldedSize.width : nil,
                    maxWidth: folded ? Self.foldedSize.width : .infinity,
                    minHeight: folded ? Self.foldedSize.height : DockMetrics.expandedHeight,
                    maxHeight: folded ? Self.foldedSize.height : DockMetrics.expandedHeight,
                )
                // iOS's glass bar: gray on a dark page (a shadow cannot show on black),
                // near-white on a light one, edged by a hairline.
                .background(Capsule().fill(.androidThickMaterial))
                .overlay(Capsule().strokeBorder(Color.primary.opacity(0.08), lineWidth: 1))
                .clipShape(Capsule())
                .shadow(color: .black.opacity(0.15), radius: 8, y: 2)
        }
        .padding(.horizontal, 16)
        .padding(.bottom, DockMetrics.navigationBarClearance)
        .animation(.snappy, value: folded)
        .onChange(of: navigator.selectedTab) {
            DockFold.shared.isFolded = false
        }
    }
}
