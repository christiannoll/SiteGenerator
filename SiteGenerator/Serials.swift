//
//  Serials.swift
//  SiteGenerator
//
//  Created by Christian Noll on 19.12.26.
//  Copyright © 2026 Christian. All rights reserved.
//

class Serials : Tags {
    
    override var headerText: String {
        SiteGeneratorEnv.forGerman() ? "Serien" : "Serials"
    }
    
    internal override func getTagItems(_ post: Item) -> [TagItem] {
        var tagItems: [TagItem] = []
        for serial in post.serials {
            if serial.count > 0 {
                var found = false
                for tagItem in _tagItems {
                    if serial == tagItem.key {
                        tagItems.append(tagItem)
                        found = true
                    }
                }
                if !found {
                    let tagItem = TagItem(serial, "serials/")
                    tagItems.append(tagItem)
                    _tagItems.append(tagItem)
                }
            }
        }
        return tagItems
    }
}

class SerialsFactory {
    
    func createSerials(_ posts: [Item]) -> Serials {
        let serials = Serials()

        for post in posts {
            serials.addPost(post)
        }
        
        serials.sort()
        return serials
    }
}
