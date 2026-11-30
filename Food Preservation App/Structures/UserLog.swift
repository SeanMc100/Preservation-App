//
//  UserLog.swift
//  Food Preservation App
//
//  Created by Sean McDonnell on 11/25/26.
//


import Foundation
import Observation

@Observable
class UserLog {

    var foods: [Foods] = []
    
}

struct Foods: Hashable {
    let itemName: String = ""
    var fresh: Bool = false
    var frozen: Bool = false
    var cooked: Bool = false
    let logDATE = Date()
    var preserved: Bool = false
    let preservationType: String = ""
}
