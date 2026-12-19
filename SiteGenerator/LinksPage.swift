import Foundation

class LinksPage : Page {
    
    private let links: Links
    
    init(_ links: Links) {
        self.links = links
    }
    
    override func renderContent() -> SmlNode {
        var mainChildren: [SmlNode] = [newLine]
        mainChildren.append(links.renderTags())
        
        mainChildren.append(newLine)
        return main(mainChildren)
    }
    
    func setTitle() {
        setTitle(linksTitle)
    }
}

