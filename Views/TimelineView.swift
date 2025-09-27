//
//  TimelineView.swift
//  MemoriesCounter
//
//  Created on 27/09/2025.
//

import SwiftUI
import CoreData

struct TimelineView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \CounterEntry.timestamp, ascending: false)],
        animation: .default)
    private var entries: FetchedResults<CounterEntry>
    
    @State private var selectedEntry: CounterEntry?
    
    var body: some View {
        List {
            ForEach(entries) { entry in
                TimelineRowView(entry: entry)
                    .onTapGesture {
                        selectedEntry = entry
                    }
            }
        }
        .navigationTitle("Timeline")
        .navigationBarTitleDisplayMode(.large)
        .sheet(item: $selectedEntry) { entry in
            EntryDetailView(entry: entry)
        }
    }
}

struct TimelineRowView: View {
    let entry: CounterEntry
    
    var body: some View {
        HStack {
            // Count Badge
            Text("\(entry.count)")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(Color.blue)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                // Timestamp
                Text(entry.timestamp, style: .time)
                    .font(.headline)
                
                Text(entry.timestamp, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                // Note preview
                if let note = entry.note, !note.isEmpty {
                    Text(note)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
            }
            
            Spacer()
            
            // Indicators
            VStack {
                if entry.photoData != nil {
                    Image(systemName: "photo")
                        .foregroundColor(.blue)
                }
                
                if entry.hasLocation {
                    Image(systemName: "location")
                        .foregroundColor(.green)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TimelineView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}