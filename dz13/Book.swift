//
//  LibraryModel.swift
//  dz13
//
//  Created by Akhmed Mongush on 08/02/2026.
//
import UIKit

struct BookSection {
    let title: String
    let color: UIColor
    let books: [Book]
}

struct Book {
    let name: String
    let author: String
    let image: String
}
