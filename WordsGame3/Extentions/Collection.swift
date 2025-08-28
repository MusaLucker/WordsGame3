//
//  RangeReplaceableCollection.swift
//  WordsGame3
//
//  Created by MusaIstema on 05.06.2025.
//

import Foundation
import SwiftUI

extension Collection {
    func choose(_ n: Int) -> ArraySlice<Element> { shuffled().prefix(n) }
}
