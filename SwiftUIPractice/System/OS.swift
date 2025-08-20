//
//  OSVersion.swift
//  SwiftUIPractice
//
//  Created by ladans on 12/07/25.
//

import Foundation

func detectOsVersion() {
    if #available(iOS 15, *) {
        print(ProcessInfo.processInfo.operatingSystemVersionString)
    }
}

func detectOs() {
    #if os(iOS)
        print("OS: iOS")
    #elseif os(macOS)
        print("OS: macOS")
    #endif
}
