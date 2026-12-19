class Links : Tags {
    
    override var headerText: String {
        "Links"
    }
    
    internal override func getTagItems(_ post: Item) -> [TagItem] {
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
