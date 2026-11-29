import Foundation

class SerialsPage : Page {
    
    private let serials: Serials
    
    init(_ serials: Serials) {
        self.serials = serials
    }
    
    override func renderContent() -> SmlNode {
        var mainChildren: [SmlNode] = [newLine]
        let filteredSerials = filterSerials()
        mainChildren.append(filteredSerials.renderTags())
        
        mainChildren.append(newLine)
        return main(mainChildren)
    }
    
    func setTitle() {
        setTitle(serialsTitle)
    }
    
    private func filterSerials() -> Serials {
        var filteredTagItems = [TagItem]()
        for tagItem in serials.tagItems where tagItem.key != portalTitle{
            filteredTagItems.append(tagItem)
        }
        return Serials(tagItems: filteredTagItems)
    }
}
