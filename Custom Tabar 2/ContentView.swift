//
//  ContentView.swift
//  Custom Tabar 2
//
//  Created by José Benito Aldazabal on 1/01/22.
//

import SwiftUI

private struct TabItem {
    let title: LocalizedStringKey
    let icon: String
    let color: Color
}

private let tabs: [TabItem] = [
    TabItem(title: "Home", icon: "house.fill", color: .red),
    TabItem(title: "Personal", icon: "person.fill", color: .blue),
    TabItem(title: "Bell", icon: "bell.fill", color: .green),
    TabItem(title: "Tv", icon: "tv.fill", color: .yellow)
]

struct ContentView: View {
    @State private var index = 0

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                switch index {
                case 0:
                    Color.red.edgesIgnoringSafeArea(.top)
                    VStack {
                        Text("Vista 1")
                        Text("Otro texto")
                    }
                case 1:
                    Color.blue.edgesIgnoringSafeArea(.top)
                    Text("Vista 2")
                case 2:
                    Color.green.edgesIgnoringSafeArea(.top)
                    Text("Esta es la vista 3")
                case 3:
                    Color.yellow.edgesIgnoringSafeArea(.top)
                    Text("Esta es la vista 4")
                default:
                    EmptyView()
                }
            } // ZStack

            TabBar(index: $index)
        } // VStack
        .animation(.spring(), value: index)
    }
}

struct TabBar: View {
    @Binding var index: Int

    var body: some View {
        HStack(spacing: 15) {
            ForEach(tabs.indices, id: \.self) { i in
                TabBarButton(item: tabs[i], isSelected: index == i) {
                    index = i
                }
            }
        }
        .padding(.top, 8)
        .frame(maxWidth: .infinity)
        .background(Color.gray.opacity(0.5).ignoresSafeArea(.all))
        .animation(.default, value: index)
    }
}

private struct TabBarButton: View {
    let item: TabItem
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        HStack {
            Image(systemName: item.icon)
                .resizable()
                .frame(width: 35, height: 30)
            if isSelected {
                Text(item.title)
                    .fontWeight(.light)
                    .font(.system(size: 14))
            }
        }
        .padding(15)
        .background(isSelected ? item.color.opacity(0.5) : Color.clear)
        .clipShape(Capsule())
        .contentShape(Capsule())
        .onTapGesture(perform: action)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(item.title)
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
