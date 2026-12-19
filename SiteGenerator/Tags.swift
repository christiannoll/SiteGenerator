import Foundation

class Tags {
    
    fileprivate var _tagItems: [TagItem]
    
    var headerText: String {
        SiteGeneratorEnv.forGerman() ? "Kategorien" : "Tags"
    }
    
    var tagItems: [TagItem] {
        get { return _tagItems }
    }
    
    var numberOfTagItems: Int {
        get { return _tagItems.count }
    }
    
    fileprivate init() {
        _tagItems = []
    }
    
    init(tagItems: [TagItem]) {
        _tagItems = tagItems
    }
    
    func sort() {
        _tagItems.sort { $0.key < $1.key }
    }
    
    func addPost(_ post: Item) {
        for tagItem in getTagItems(post) {
            tagItem.addPost(post)
        }
    }
    
    fileprivate func getTagItems(_ post: Item) -> [TagItem] {
        var tagItems: [TagItem] = []
        for tag in post.tags {
            var found = false
            for tagItem in _tagItems {
                if tag == tagItem.key {
                    tagItems.append(tagItem)
                    found = true
                }
            }
            if !found {
                let tagItem = TagItem(tag, "tags/")
                tagItems.append(tagItem)
                _tagItems.append(tagItem)
            }
        }
        return tagItems
    }
    
    func renderTags() -> SmlNode {
        var divChildren: [SmlNode] = []
        divChildren.append(newLine)
        let h_3 = h3([.text(headerText)])
        divChildren.append(h_3)
        divChildren.append(newLine)
        
        var ulChildren: [SmlNode] = []
        
        for tagItem in _tagItems {
            if tagItem.count > 0 {
                ulChildren.append(tagItem.renderTagItem())
                ulChildren.append(newLine)
            }
        }
        
        let u_l = ul(ulChildren)
        divChildren.append(u_l)
        divChildren.append(newLine)
        let div = div_blogArchiveIndex(divChildren)
        return div
    }
}

class TagsFactory {
    
    func createTags(_ posts: [Item]) -> Tags {
        let tags = Tags()
        
        for post in posts {
            tags.addPost(post)
        }
        
        tags.sort()
        return tags
    }
}

class Serials : Tags {
    
    override var headerText: String {
        SiteGeneratorEnv.forGerman() ? "Serien" : "Serials"
    }
    
    fileprivate override func getTagItems(_ post: Item) -> [TagItem] {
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

class Links : Tags {
    
    override var headerText: String {
        "Links"
    }
    
    fileprivate override func getTagItems(_ post: Item) -> [TagItem] {
        var tagItems: [TagItem] = []
        for tag in post.tags {
            var found = false
            for tagItem in _tagItems {
                if tag == tagItem.key {
                    tagItems.append(tagItem)
                    found = true
                }
            }
            if !found {
                let tagItem = LinkItem(tag, "links/")
                tagItems.append(tagItem)
                _tagItems.append(tagItem)
            }
        }
        return tagItems
    }
}

class LinksFactory {
    
    func createLinks(_ posts: [Item]) -> Links {
        let links = Links()

        for post in posts {
            links.addPost(post)
        }
        
        links.sort()
        return links
    }
}
