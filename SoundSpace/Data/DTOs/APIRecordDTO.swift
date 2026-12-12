//
//  APIRecordDTO.swift
//  SoundSpace
//
//  Created by Alumno on 17/11/26.
//


import Foundation

struct APIRecordDTO<Payload: Decodable>: Decodable {
    let id: String
    let payload: Payload
    let createdAt: String
    let updatedAt: String
}

//la estructura externa que devuelve la API.


//[
//  {
//    "id": "A8bFbEB4-16fF-AB31-Aaac-FabDb9dDb3cc",
//    "payload": [],
//    "createdAt": "2022-03-10T16:15:50Z",
//    "updatedAt": "2022-03-10T16:15:50Z"
//  }
//]
