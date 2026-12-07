//
//  PreservationDefinitions.swift
//  Food Preservation App
//
//  Created by Asha  on 12/4/26.
//

import Foundation
//
struct PreservationDefinitions:Hashable {
    var method: PreservationMethod = .frozen
    var imageName: String
    var symbolName: String
    var definition: String
}
//
//
//
//
//var preservationDefintion: [PreservationDefinitions] = [
//    PreservationDefinitions(method: .frozen, imageName: "frozenFOOD",symbolName: "snowflake", definition: "A preservation method using temperatures between 0°F or below. "),
//    PreservationDefinitions(method: .jarred, imageName: "jarringFOOD", symbolName: "waterbottle.fill", definition: "Packing food into glass jars and heating them to kill bacteria and create an airtight vacuum seal."),
//    PreservationDefinitions(method: .pickled, imageName: "picklingFOOD",symbolName: "archivebox.fill", definition: "A method that extends shelf life by soaking foods in an acidic vinegar solution or a salty brine.")
//]
