//
//  Counter.swift
//  MemoriesCounter
//
//  Created on 27/09/2025.
//

import Foundation
import CoreData

@objc(CounterEntry)
public class CounterEntry: NSManagedObject {
    
}

extension CounterEntry {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<CounterEntry> {
        return NSFetchRequest<CounterEntry>(entityName: "CounterEntry")
    }

    @NSManaged public var count: Int32
    @NSManaged public var timestamp: Date
    @NSManaged public var note: String?
    @NSManaged public var photoData: Data?
    @NSManaged public var latitude: Double
    @NSManaged public var longitude: Double
    @NSManaged public var hasLocation: Bool

}

extension CounterEntry : Identifiable {

}