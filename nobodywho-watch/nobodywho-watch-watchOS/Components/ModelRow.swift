import SwiftUI

struct ModelRow: View {
    let name: String
    let author: String
    let modelSizeMB: Int
    var showDownloadIcon: Bool = false
    var downloadProgress: Double? = nil

    var body: some View {
        HStack(spacing: 8) {
            if showDownloadIcon {
                Image(systemName: "arrow.down.circle")
                    .font(.title3)
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.caption)
                    .fontWeight(.medium)
                    .lineLimit(2)
                if let downloadProgress {
                    HStack {
                        Text(author).font(.caption2).hidden()
                        Spacer()
                    }
                    .overlay {
                        ProgressView(value: downloadProgress)
                            .tint(.blue)
                    }
                } else {
                    HStack(spacing: 6) {
                        Text(author)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("\(modelSizeMB) MB")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding(.vertical, 2)
    }
}

#Preview("Default") {
    ModelRow(name: "Qwen 2.5 Coder", author: "Qwen", modelSizeMB: 214)
}

#Preview("Download Icon") {
    ModelRow(name: "Qwen 3 Coder", author: "Qwen", modelSizeMB: 512, showDownloadIcon: true)
}

#Preview("Downloading") {
    ModelRow(name: "Qwen 3.5 Coder", author: "Qwen", modelSizeMB: 826, downloadProgress: 0.65)
}
