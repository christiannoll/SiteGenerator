import Foundation

class LinkItem: TagItem {
    
    private var links: [String: String] = [:]
    
    override var count: Int {
        links.count
    }
    
    override func renderTagItemPosts() -> [SmlNode] {
        var liChildren: [SmlNode] = []
        let sortedLinks = links.sorted { $0.value < $1.value }
        for (url, title) in sortedLinks {
            let htmlLink = a([href => url], [.text(title)])
            let l = li([htmlLink])
            liChildren.append(l)
            liChildren.append(newLine)
        }
        let u_l = ul(liChildren)
        return [u_l]
    }
    
    override func addPost(_ post: Item) {
        addLinks(post)
    }
    
    private func sanitizeLinkTitle(_ linkTitle: String) -> String {
        var title = linkTitle.removingPercentEncoding ?? ""
        title = title.trimmingCharacters(in: CharacterSet(charactersIn: "\""))
        return title.capitalizingFirstLetter()
    }
    
    private func addLinks(_ post: Item) {
        for link in post.links {
            let urlString = link.key
            if urlString.contains("wikipedia.org") {
                links[link.key] = sanitizeLinkTitle(link.value)
            }
        }
    }
}
