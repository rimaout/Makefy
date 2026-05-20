//
//  PostType.swift
//  Makefy
//
//  Created by Rima on 19/05/26.
//

enum PostType: String, Identifiable {
    case project
    case helpme
    
    var id: String { self.rawValue }
}
