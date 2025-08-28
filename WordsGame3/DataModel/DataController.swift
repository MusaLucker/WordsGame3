//
//  DataController.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import Foundation
import CoreData

class DataController:ObservableObject {
    //MARK: - Properties
    let container = NSPersistentContainer(name:"WordModel")
    
    init() {
        container.loadPersistentStores { desc, error in
            if let error = error {
                print("Failed to load the data \(error.localizedDescription)")
            }
        }
    }
    
    //MARK: - Funcs
    func save(context:NSManagedObjectContext) {
        do {
            try context.save()
            print("data saved")
        }catch {
            print("we could't save data")
        }
    }
    func addWord(name:String, context:NSManagedObjectContext) {
        let word = Word(context: context)
        word.id = UUID()
        word.name = name
        save(context: context)
    }
    func editWord(word:Word, name:String, context:NSManagedObjectContext) {
        word.name = name
        save(context: context)
    }
}
