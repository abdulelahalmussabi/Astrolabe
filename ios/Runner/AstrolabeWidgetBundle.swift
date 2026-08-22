import SwiftUI
import WidgetKit

@main
struct AstrolabeWidgetBundle: WidgetBundle {
    var body: some Widget {
        AstrolabeLockScreenWidget()
        AstrolabeLiveActivityWidget()
    }
}
