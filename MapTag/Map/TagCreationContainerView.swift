import SwiftUI
import SwiftData
import EmojiPicker
import MapKit
import os

// Container view that manages data persistence for tag creation/editing
struct TagCreationContainerView: View {
    let coordinate: CLLocationCoordinate2D?
    let existingTagId: UUID?
    let onCancel: () -> Void
    let onSave: () -> Void
    @Environment(\.modelContext) private var modelContext
    @State private var tagName = ""
    @State private var tagNote = ""
    @State private var selectedEmoji: Emoji? = Emoji(value: "😐", name: "Neutral Face")
    
    // Fetch existing tag for editing
    private var existingTag: MTPlacemark? {
        // guard let is needed here because:
        // 1. If no existingTagId, we can't fetch anything, so return nil immediately
        // 2. existingTagId is optional, we need to unwrap it safely
        // 3. Makes it clear that nil existingTagId means no existing tag
        // 4. Avoids unnecessary database query when we know there's no ID
        guard let existingTagId = existingTagId else {
            return nil
        }
        //Fetch the MTPlacemark with wanted id from the stored Tags
        return try? modelContext.fetch(FetchDescriptor<MTPlacemark>()).first { $0.id == existingTagId }
    }

    var body: some View {
        // Presentational view with all necessary bindings
        TagCreationView(
            tagName: $tagName,
            tagNote: $tagNote,
            selectedEmoji: $selectedEmoji,
            isEditing: existingTag != nil,
            onSave: saveTag,
            onCancel: onCancel,
            onDelete: deleteTag
        )
        .onAppear(perform: loadExistingTag)
    }
    // This function populates the form fields with existing tag data when EDITING 
    private func loadExistingTag() {
        if let tag = existingTag {
            // Populate form fields with existing tag data:
            tagName = tag.name
            tagNote = tag.note
            selectedEmoji = Emoji(value: tag.emotionCategory, name: "Selected Emoji")
        }
    }
    
    private func saveTag() {
        if let tag = existingTag {
            tag.name = tagName
            tag.note = tagNote
            tag.emotionCategory = selectedEmoji?.value ?? "😐"
        } else if let coordinate = coordinate {
            // MARK: - Create New Tag
            let newPlacemark = MTPlacemark(
                name: tagName,
                address: "",
                latitude: coordinate.latitude,
                longitude: coordinate.longitude,
                emotionCategory: selectedEmoji?.value ?? "😐",
                note: tagNote
            )
            modelContext.insert(newPlacemark)
        }
        
        do {
            try modelContext.save()
            onSave()
            onCancel()
        } catch {
            Logger.networking.error("Error saving tag: \(error)")
        }
    }
    
    private func deleteTag() {
        guard let tag = existingTag else {
            Logger.networking.info("Attempted to delete non-existent tag")
            return
        }
        modelContext.delete(tag)
        do {
            try modelContext.save()
            onSave()
            onCancel()
        } catch {
            Logger.networking.error("Error deleting tag: \(error)")
        }
    }
}
