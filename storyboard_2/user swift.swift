//
//  user swift.swift
//  storyboard_2
//
//  Created by ІПЗ-31/2 on 21.10.2025.

//import Foundation

class User
{
    var firstName: String
    var lastName: String
    var age: Int?
    var country: String
    var isStudent: Bool

    init(firstName: String, lastName: String, age: Int?, country: String, isStudent: Bool) {
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
        self.country = country
        self.isStudent = isStudent
    }

}
