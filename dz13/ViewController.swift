//
//  ViewController.swift
//  dz13
//
//  Created by Akhmed Mongush on 08/02/2026.
//

import UIKit

class ViewController: UIViewController {
    
    private let bookSections = [
        BookSection(title: "Modern Literature", color: UIColor.systemTeal.withAlphaComponent(0.1), books: [
            Book(name: "My Brilliant Friend", author: "by Elena Ferrante", image: "myBrillianFriend"),
            Book(name: "The Corrections", author: "by Jonathan Franzen", image: "theCorrections"),
        ]),
        BookSection(title: "World Classics", color: UIColor.systemPurple.withAlphaComponent(0.1), books: [
            Book(name: "Wolf Hall", author: "by Hilary Mantel", image: "wolfHall"),
            Book(name: "The Known World", author: "by Edward P Jones", image: "theKnownWorld"),
        ]),
        BookSection(title: "Lauret Nominees", color: UIColor.systemOrange.withAlphaComponent(0.1), books: [
            Book(name: "The Nightingale", author: "by Kristin Hannah", image: "theNightingale"),
            Book(name: "2666", author: "by Roberto Bolano", image: "2666")
        ])
    ]
    private let tableView = UITableView()
    private let headerLabel = UILabel()
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties ()
        setupSubviews()
        setupConstraints()
        
    }
    
    private func setupViewProperties() {
        view.backgroundColor = .systemBackground
    }
    private func setupSubviews() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.rowHeight = 130
        tableView.backgroundColor = .white
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        tableView.separatorColor = .systemGray5
        tableView.register(Library.self, forCellReuseIdentifier: "Library")
        tableView.register(SectionHeaderView.self, forHeaderFooterViewReuseIdentifier: "SectionHeaderView")
        
        headerLabel.translatesAutoresizingMaskIntoConstraints = false
        headerLabel.text = "My Library"
        headerLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        headerLabel.textColor = .label
        
        view.addSubview(headerLabel)
        view.addSubview(tableView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            headerLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            headerLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            
            tableView.topAnchor.constraint(equalTo: headerLabel.bottomAnchor, constant: 5),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}

extension ViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return bookSections.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return bookSections[section].books.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Library", for: indexPath) as! Library
        
        let section = bookSections[indexPath.section]
        guard indexPath.row < section.books.count else {
            return cell
        }
        
        let book = section.books[indexPath.row]
        cell.configure(book: book)
        return cell
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: "SectionHeaderView") as! SectionHeaderView
        let sectionData = bookSections[section]
        header.configure(title: sectionData.title, color: sectionData.color)
        return header
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 140
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        guard indexPath.section < bookSections.count else { return }
        let section = bookSections[indexPath.section]
        guard indexPath.row < section.books.count else { return }
        
        let book = section.books[indexPath.row]
    }
}

