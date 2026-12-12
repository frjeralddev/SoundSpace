//
//  TrackFormData.swift
//  SoundSpace
//
//  Created by Alumno on 28/11/26.
//

import Foundation

struct TrackFormData: Identifiable {
    let id: String
    var title: String
    var duration: String
    
    init(id: String = UUID().uuidString,
         title: String = "",
         duration: String = "") {
        self.id = id
        self.title = title
        self.duration = duration
    }
}
