import Combine
import SwiftUI

struct ChatMessage: Identifiable {
    let id = UUID()
    let role: Role
    var content: String
    var thinking: String?
    var isStreaming: Bool

    enum Role {
        case user, assistant
    }

    init(role: Role, content: String, thinking: String? = nil, isStreaming: Bool = false) {
        self.role = role
        self.content = content
        self.thinking = thinking
        self.isStreaming = isStreaming
    }
}

struct MessageBubble: View {
    let message: ChatMessage
    @State private var showThinking = false

    var body: some View {
        VStack(alignment: message.role == .user ? .trailing : .leading, spacing: 4) {
            if let thinking = message.thinking, !thinking.isEmpty {
                ThinkingBlock(thinking: thinking, isExpanded: $showThinking)
            }

            if message.isStreaming && message.content.isEmpty {
                TypingIndicator()
            } else {
                HStack(spacing: 0) {
                    Text(message.content)
                        .font(.caption2)
                    if message.isStreaming {
                        StreamingCursor()
                    }
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 5)
                .background(message.role == .user ? Color.clear : Color.gray.opacity(0.3))
                .foregroundStyle(message.role == .user ? .white : .primary)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .frame(maxWidth: .infinity, alignment: message.role == .user ? .trailing : .leading)
        .padding(.horizontal, 8)
    }
}

struct ThinkingBlock: View {
    let thinking: String
    @Binding var isExpanded: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack(spacing: 3) {
                    Image(systemName: "brain")
                        .font(.system(size: 9))
                    Text("Thinking")
                        .font(.system(size: 10, weight: .medium))
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 8))
                }
                .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)

            if isExpanded {
                Text(thinking)
                    .font(.system(size: 9))
                    .foregroundStyle(.secondary)
                    .padding(6)
                    .background(Color.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 6))
            }
        }
        .padding(.horizontal, 8)
    }
}

struct StreamingCursor: View {
    @State private var visible = true
    private let timer = Timer.publish(every: 0.5, on: .main, in: .common).autoconnect()

    var body: some View {
        Text("|")
            .font(.caption2)
            .opacity(visible ? 1 : 0)
            .onReceive(timer) { _ in visible.toggle() }
    }
}

#Preview("User Message") {
    MessageBubble(message: ChatMessage(role: .user, content: "Can I ask you a very very very very long question?"))
}

#Preview("Assistant Message") {
    MessageBubble(message: ChatMessage(role: .assistant, content: "I'm doing well! How can I help you today?"))
}

#Preview("Streaming") {
    MessageBubble(message: ChatMessage(role: .assistant, content: "I'm currently typing", isStreaming: true))
}

#Preview("Streaming Empty") {
    MessageBubble(message: ChatMessage(role: .assistant, content: "", isStreaming: true))
}

#Preview("With Thinking") {
    MessageBubble(message: ChatMessage(role: .assistant, content: "The answer is 42.", thinking: "Let me reason about this step by step..."))
}

#Preview("Streaming Cursor") {
    StreamingCursor()
}
