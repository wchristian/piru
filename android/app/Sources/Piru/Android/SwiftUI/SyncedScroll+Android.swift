// Horizontal scrollers that move as one, for a table with a frozen column (the pharma table,
// patch 0042). Upstream gives the frozen column and the data rows a `LazyVStack` each, inside
// one vertical `ScrollView`. Skip turns each lazy stack into a lazy column that scrolls itself,
// so the two came apart. Here each row holds its frozen cell and an `AndroidSyncedHorizontalScroll`
// with its data cells, in one lazy stack; every scroller inside an `androidSyncedScrollGroup()`
// shares one offset (Skip/AndroidSyncedScrollComposer.kt), which stands in for the single
// horizontal `ScrollView` around all rows. A scroller is as wide as its content unless it is
// given a frame, and shows no scroll indicator.

import SkipBridge
import SwiftUI

struct AndroidSyncedHorizontalScroll<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        let children = content.Java_viewOrEmpty
        return ComposeView {
            try! AnyDynamicObject(className: "piru.module.AndroidSyncedScrollComposer", children)
        }
    }
}

private struct AndroidSyncedScrollGroup<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        let children = content.Java_viewOrEmpty
        return ComposeView {
            try! AnyDynamicObject(className: "piru.module.AndroidSyncedScrollGroupComposer", children)
        }
    }
}

extension View {
    /// Makes every `AndroidSyncedHorizontalScroll` inside this view scroll with the others.
    func androidSyncedScrollGroup() -> some View {
        AndroidSyncedScrollGroup { self }
    }
}
