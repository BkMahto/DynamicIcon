//
//  ContentView.swift
//  DynamicIcons
//
//  Created by Bandan.K on 05/01/26.
//

import SwiftUI

enum ImageAssets: String {
    case AppIconGoogle
    case AppIconInstagram
    case instagram
    case earth

    func imageName() -> String {
        switch self {
            case .AppIconGoogle:
            return "google"
        case .AppIconInstagram:
            return "instagram"
        default:
            return ""
        }
    }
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
                changeIcon(to: nil)
            }
            Text(currentIcon ?? "earth")
            HStack(spacing: 25) {
                Button {
                    changeIcon(to: ImageAssets.AppIconGoogle.rawValue)
                } label: {
                    VStack(spacing: 20) {
                        Image(ImageAssets.AppIconGoogle.imageName())
                            .resizable()
                            .scaledToFit()
                        Text("Select")
                    }
                }
                Button {
                    changeIcon(to: ImageAssets.AppIconInstagram.rawValue)
                } label: {
                    VStack(spacing: 20) {
                        Image(ImageAssets.AppIconInstagram.imageName())
                            .resizable()
                            .scaledToFit()
                        Text("Select")
                    }
                }
                Button {
                    changeIcon(to: "Google.icon")
                } label: {
                    VStack(spacing: 20) {
                        Image("Google")
                            .resizable()
                            .scaledToFit()
                        Text("Select")
                    }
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
//        DispatchQueue.main.async {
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
//        }
    }
}

#Preview {
    ContentView()
}
