import Foundation

struct AboutEntryRepository {
    static func create(version: String?) -> [AboutEntryModel] {
        var versionSection = AboutEntryModel(
            title: "Version",
            text: "Software version is unknown",
            hasButton: false,
            textButton: "Empty",
            linkButton: "Empty"
        )
        
        if let version {
            versionSection = AboutEntryModel(
                title: String(localized: "string.software_version_title"),
                text: "\(String(localized: "string.software_version")) \(version)",
                hasButton: false,
                textButton: "Empty",
                linkButton: "Empty"
            )
        }
        
        let softwareSection = AboutEntryModel(
            title: String(localized: "string.credits_software_title"),
            text: String(localized: "string.credits_software_content"),
            hasButton: true,
            textButton: String(localized: "string.credits_software_button"),
            linkButton: "https://www.github.com/xxxcucus/planes"
        )
        
        let graphicsSection = AboutEntryModel(
            title: String(localized: "string.credits_graphics_title"),
            text: String(localized: "string.credits_graphics_content1"),
            hasButton: true,
            textButton: String(localized: "string.credits_graphics_button"),
            linkButton: "https://axa951.wixsite.com/portfolio"
        )
        
        let otherContributionText = """
        \(String(localized: "string.credits_othercontributions_1"))
        \(String(localized: "string.credits_othercontributions_2"))
        \(String(localized: "string.credits_othercontributions_3"))
        """
        
        let othersSection = AboutEntryModel(
            title: String(localized: "string.credits_othercontributions_title"),
            text: otherContributionText,
            hasButton: false,
            textButton: "Empty",
            linkButton: "Empty"
        )
        
        let websiteSection = AboutEntryModel(
            title: String(localized: "string.credits_website_title"),
            text: String(localized: "string.credits_website"),
            hasButton: true,
            textButton: String(localized: "string.credits_website_button"),
            linkButton: "https://xxxcucus.github.io/planes/"
        )
        
        return [
            versionSection,
            softwareSection,
            graphicsSection,
            othersSection,
            websiteSection
        ]
    }
}
