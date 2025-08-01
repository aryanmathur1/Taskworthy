//
//  MarkdownHelper.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 8/1/25.
//


import SwiftUI

enum MarkdownHelper {
    static func parse(_ input: String) -> Text {
        var result = Text("")
        var current = input
        var isBold = false
        var isItalic = false

        while !current.isEmpty {
            if let boldRange = current.range(of: "**") {
                let prefix = String(current[..<boldRange.lowerBound])
                result = result + applyStyle(to: prefix, bold: isBold, italic: isItalic)
                current = String(current[boldRange.upperBound...])
                isBold.toggle()
            } else if let italicRange = current.range(of: "*") {
                let prefix = String(current[..<italicRange.lowerBound])
                result = result + applyStyle(to: prefix, bold: isBold, italic: isItalic)
                current = String(current[italicRange.upperBound...])
                isItalic.toggle()
            } else {
                result = result + applyStyle(to: current, bold: isBold, italic: isItalic)
                break
            }
        }

        return result
    }

    private static func applyStyle(to text: String, bold: Bool, italic: Bool) -> Text {
        let lines = text.components(separatedBy: "\n")
        return lines.enumerated().reduce(Text("")) { acc, pair in
            let (i, line) = pair
            var styled = Text(line)
            if bold && italic {
                styled = styled.bold().italic()
            } else if bold {
                styled = styled.bold()
            } else if italic {
                styled = styled.italic()
            }
            return acc + styled + (i < lines.count - 1 ? Text("\n") : Text(""))
        }
    }
}
