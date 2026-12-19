// The Compose side of the synced horizontal scroll (Android/SwiftUI/SyncedScroll+Android.swift):
// every scroller inside a group scrolls with one ScrollState, so a drag on any of them moves all
// of them in the same frame. That lets a table's rows share one lazy column and still scroll
// sideways as one, which two lazy columns side by side cannot do: each would scroll on its own.
package piru.module

import androidx.compose.foundation.ScrollState
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.rememberScrollState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.compositionLocalOf
import skip.ui.ComposeBuilder
import skip.ui.ComposeContext
import skip.ui.ContentComposer
import skip.ui.View

private val LocalSyncedScrollState = compositionLocalOf<ScrollState?> { null }

class AndroidSyncedScrollGroupComposer(bridgedContent: Any) : ContentComposer {
    private val content = ComposeBuilder.from { bridgedContent as View }

    @Composable
    override fun Compose(context: ComposeContext) {
        val renderables = content.Evaluate(context = context, options = 0)
        val scrollState = rememberScrollState()
        // No layout node of its own, so the content is sized as if the group were not there.
        CompositionLocalProvider(LocalSyncedScrollState provides scrollState) {
            for (renderable in renderables) {
                renderable.Render(context = context)
            }
        }
    }
}

class AndroidSyncedScrollComposer(bridgedContent: Any) : ContentComposer {
    private val content = ComposeBuilder.from { bridgedContent as View }

    @Composable
    override fun Compose(context: ComposeContext) {
        val renderables = content.Evaluate(context = context, options = 0)
        val contentContext = context.content()
        // Outside a group the scroller scrolls alone.
        val scrollState = LocalSyncedScrollState.current ?: rememberScrollState()
        Box(modifier = context.modifier.horizontalScroll(scrollState)) {
            for (renderable in renderables) {
                renderable.Render(context = contentContext)
            }
        }
    }
}
