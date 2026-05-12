import SwiftUI
import EmojiPicker

struct TagCreationView: View {
    @Binding var tagName: String
    @Binding var tagNote: String
    @Binding var selectedEmoji: Emoji?
    
    let isEditing: Bool
    let onSave: () -> Void
    let onCancel: () -> Void
    let onDelete: () -> Void
    
    @State private var showEmojiPicker = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text(isEditing ? "Edit Tag" : "Create a Tag")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.top)
                
                VStack(alignment: .leading, spacing: 15) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Tag Name").font(.headline)
                        TextField("Enter tag name", text: $tagName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Note").font(.headline)
                        TextField("Add a note (optional)", text: $tagNote, axis: .vertical)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .lineLimit(3...6)
                    }
                    
                    emotionSelection
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    if isEditing {
                        Button("Delete", action: onDelete).foregroundStyle(.red)
                    } else {
                        Button("Cancel", action: onCancel)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: onSave) {
                        Text(isEditing ? "Save" : "Create")
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                    }
                    .buttonStyle(.glassProminent)
                    .tint(.purple)
                    .disabled(tagName.isEmpty)
                }
            }
        }
    }
    // yes, that one should be keeped in sepparate variable. if you still have question on how to split the views -> ask me. and see for reusable view modifiers if you have them. you can create custom viewModifier and apply it to the views with common modifiers
    // MARK: - Emoji Selection Component
    // Use a EmojiPicker Package
    private var emotionSelection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Emotion").font(.headline)
            
            Button(action: { showEmojiPicker = true }) {
                HStack {
                    Text(selectedEmoji?.value ?? "😐").font(.title2)
                    Text("Choose Emoji").foregroundStyle(.primary)
                    Spacer()
                    Image(systemName: "chevron.right").foregroundStyle(.secondary).font(.caption)
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 8).fill(Color.gray.opacity(0.1)))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3), lineWidth: 1))
            }
            .buttonStyle(PlainButtonStyle()) // Remove default button styling
        }
        .sheet(isPresented: $showEmojiPicker) {
            NavigationStack {
                EmojiPickerView(selectedEmoji: $selectedEmoji, selectedColor: .blue)
                    .navigationTitle("Choose Emoji")
                    .navigationBarTitleDisplayMode(.inline)
            }
        }
    }
}
