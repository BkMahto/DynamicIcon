//
//  ContentView.swift
//  DynamicIcons
//
//  Created by Bandan.K on 05/01/26.
//

import SwiftUI

enum ImageAssets: String {
    case Google = "AppIconGoogle"
    case google
    case Instagram = "AppIconInstagram"
    case instagram
    case earth
}

struct ContentView: View {
    var body: some View {
        VStack {
            let currentIcon = UIApplication.shared.alternateIconName
            Image("earth")
                .resizable()
                .scaledToFit()
                .padding()
            Button("Back to Default") {
                changeIcon(to: "AppIcon")
            }
            Text(currentIcon ?? "earth")
            HStack(spacing: 25) {
                Button {
                    changeIcon(to: ImageAssets.Google.rawValue)
                } label: {
                    VStack(spacing: 20) {
                        Image(ImageAssets.google.rawValue)
                            .resizable()
                            .scaledToFit()
                        Text("Select")
                    }
                }
                Button {
                    changeIcon(to: ImageAssets.Instagram.rawValue)
                } label: {
                    VStack(spacing: 20) {
                        Image(ImageAssets.instagram.rawValue)
                            .resizable()
                            .scaledToFit()
                        Text("Select")
                    }
                }
                VStack(spacing: 20) {
                    Image(currentIcon?.lowercased() ?? "earth")
                        .resizable()
                        .scaledToFit()
                    Text("Selected Icon")
                }
            }
            .padding()
        }
    }

    func changeIcon(to iconName: String?) {
        guard UIApplication.shared.supportsAlternateIcons else {
            print("UIApplication.shared.supportsAlternateIcons: \(UIApplication.shared.supportsAlternateIcons)")
            return
        }

        DispatchQueue.main.async {
            let current = UIApplication.shared.alternateIconName
            if current != iconName {
                UIApplication.shared.setAlternateIconName(iconName) { error in
                    if let error = error {
                        print("Icon change failed:", error.localizedDescription)
                    } else {
                        print("Icon changed")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
