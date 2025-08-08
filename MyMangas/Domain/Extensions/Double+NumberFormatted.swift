//
//  Double+NumberFormatted.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/6/25.
//
import Foundation

extension Double {
    
    var scoreConvertion: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 1
        formatter.maximumFractionDigits = 1
        return formatter.string(from: NSNumber(value: self)) ?? "\(self)"
    }
    
}
