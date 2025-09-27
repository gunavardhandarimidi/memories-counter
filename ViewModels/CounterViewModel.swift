//
//  CounterViewModel.swift
//  MemoriesCounter
//
//  Created on 27/09/2025.
//

import Foundation
import CoreData
import CoreLocation

class CounterViewModel: ObservableObject {
    @Published var currentCount: Int = 0
    private let locationManager = CLLocationManager()
    
    func loadCurrentCount(context: NSManagedObjectContext) {
        let request: NSFetchRequest<CounterEntry> = CounterEntry.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \CounterEntry.timestamp, ascending: false)]
        request.fetchLimit = 1
        
        do {
            let entries = try context.fetch(request)
            if let lastEntry = entries.first {
                currentCount = Int(lastEntry.count)
            }
        } catch {
            print("Error loading current count: \(error)")
        }
    }
    
    func increment(context: NSManagedObjectContext) {
        currentCount += 1
        saveEntry(count: currentCount, context: context)
    }
    
    func decrement(context: NSManagedObjectContext) {
        currentCount = max(0, currentCount - 1)
        saveEntry(count: currentCount, context: context)
    }
    
    private func saveEntry(count: Int, context: NSManagedObjectContext) {
        let newEntry = CounterEntry(context: context)
        newEntry.count = Int32(count)
        newEntry.timestamp = Date()
        newEntry.hasLocation = false
        
        // Optional: Request location if permission granted
        if locationManager.authorizationStatus == .authorizedWhenInUse ||
           locationManager.authorizationStatus == .authorizedAlways {
            if let location = locationManager.location {
                newEntry.latitude = location.coordinate.latitude
                newEntry.longitude = location.coordinate.longitude
                newEntry.hasLocation = true
            }
        }
        
        do {
            try context.save()
        } catch {
            print("Error saving entry: \(error)")
        }
    }
}