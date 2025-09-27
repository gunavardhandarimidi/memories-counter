//
//  ContentView.swift
//  MemoriesCounter
//
//  Created on 27/09/2025.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var counterViewModel = CounterViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                // Counter Display
                VStack {
                    Text("Current Count")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Text("\(counterViewModel.currentCount)")
                        .font(.system(size: 72, weight: .thin, design: .rounded))
                        .foregroundColor(.primary)
                }
                
                // Counter Controls
                HStack(spacing: 40) {
                    Button(action: {
                        counterViewModel.decrement(context: viewContext)
                    }) {
                        Image(systemName: "minus")
                            .font(.title)
                            .frame(width: 60, height: 60)
                            .background(Color.red.opacity(0.1))
                            .foregroundColor(.red)
                            .clipShape(Circle())
                    }
                    
                    Button(action: {
                        counterViewModel.increment(context: viewContext)
                    }) {
                        Image(systemName: "plus")
                            .font(.title)
                            .frame(width: 60, height: 60)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .clipShape(Circle())
                    }
                }
                
                Spacer()
                
                // Timeline Button
                NavigationLink(destination: TimelineView()) {
                    HStack {
                        Image(systemName: "clock")
                        Text("View Timeline")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color.blue)
                    .cornerRadius(10)
                }
                .padding(.horizontal)
            }
            .padding()
            .navigationTitle("Memories Counter")
            .onAppear {
                counterViewModel.loadCurrentCount(context: viewContext)
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}