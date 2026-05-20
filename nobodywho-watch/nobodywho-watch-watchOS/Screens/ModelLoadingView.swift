import SwiftUI

struct ModelLoadingView: View {
    let modelPath: String
    @State private var session = ChatSession()

    var body: some View {
        Group {
            if session.modelLoaded {
                ChatView(session: session)
            } else {
                LoadingView(hasError: session.errorLoadingModel, errorMessage: "Failed to load model. Please try again.") {
                    session.loadModel(path: modelPath)
                }
            }
        }
        .onDisappear {
            session.unloadModel()
        }
    }
}

#Preview {
    ModelLoadingView(modelPath: "/fake/path/model.gguf")
}
