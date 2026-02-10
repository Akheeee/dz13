//
//  BookRanking.swift
//  dz13
//
//  Created by Akhmed Mongush on 08/02/2026.
//

import UIKit

class Library: UITableViewCell {
    
    private let bookImage = UIImageView()
    private let bookTitle = UILabel()
    private let bookAuthor = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .default
        let backgroundView = UIView()
        backgroundView.backgroundColor = .systemGray6
        selectedBackgroundView = backgroundView
        setupSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(book: Book) {
        bookTitle.text = book.name
        bookAuthor.text = book.author
        bookImage.image = UIImage(named: book.image)
    }
    private func setupSubviews() {
        bookImage.translatesAutoresizingMaskIntoConstraints = false
        bookTitle.translatesAutoresizingMaskIntoConstraints = false
        bookAuthor.translatesAutoresizingMaskIntoConstraints = false
        
        bookImage.contentMode = .scaleAspectFill
        bookImage.clipsToBounds = true
        bookImage.layer.cornerRadius = 6
        bookImage.backgroundColor = .systemGray6
        
        bookTitle.adjustsFontSizeToFitWidth = true
        bookTitle.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        bookTitle.textColor = .label
        bookTitle.numberOfLines = 2
        
        bookAuthor.textColor = .secondaryLabel
        bookAuthor.numberOfLines = 1
        bookAuthor.adjustsFontSizeToFitWidth = true
        bookAuthor.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        
        contentView.addSubview(bookImage)
        contentView.addSubview(bookTitle)
        contentView.addSubview(bookAuthor)
    }
    
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            bookImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            bookImage.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            bookImage.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            bookImage.widthAnchor.constraint(equalToConstant: 80),
            bookImage.heightAnchor.constraint(equalToConstant: 110),
            
            bookTitle.leadingAnchor.constraint(equalTo: bookImage.trailingAnchor, constant: 16),
            bookTitle.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            bookTitle.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            
            bookAuthor.leadingAnchor.constraint(equalTo: bookTitle.leadingAnchor),
            bookAuthor.trailingAnchor.constraint(equalTo: bookTitle.trailingAnchor),
            bookAuthor.topAnchor.constraint(equalTo: bookTitle.bottomAnchor, constant: 4),
            bookAuthor.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -8)
        ])
    }
    
}
