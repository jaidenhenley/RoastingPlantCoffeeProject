//
//  ContentView.swift
//  RoastingPlant
//
//  Created by Jaiden Henley on 10/13/25.
//

import SwiftUI


struct ContentView: View {
    @State private var searchResults = ""
    @State private var isSearching = false
    @State private var searchText = ""
    @State private var orderedCoffees: [Coffee] = []
    
    
    
    var whenSearching: [Coffee] {
        if searchResults.isEmpty {
            coffee
        } else {
            coffee.filter { $0.name.localizedStandardContains(searchResults) }
        }
    }

    
    let coffee: [Coffee] = [
        Coffee(name: "Dark Coffee", assetName: "DarkDrip", coffeeType: .drips),
        Coffee(name: "Medium Coffee", assetName: "LightDrip", coffeeType: .drips),
        Coffee(name: "Light Coffee", assetName: "MediumDrip",coffeeType: .drips),
        Coffee(name: "Cappuccino", assetName: "Capp",coffeeType: .espresso),
        Coffee(name: "Latte", assetName: "Latte", coffeeType: .espresso),
        Coffee(name: "Americano", assetName: "Americano", coffeeType: .espresso)
    ]
    
    var body: some View {
        NavigationStack { // makes the user able to go to customization view
         //   CoffeeTitleView()
            HStack {
                Text("Order")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding()
                Spacer()
                Image("Logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
            }
            .padding(.vertical)

            
            Text("Espresso:")
                .font(.title2)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            
            ScrollView(.horizontal) {
                HStack {
                    ForEach(whenSearching, id: \.name) { Coffee in
                        NavigationLink {
                            CustomizationView(coffee: Coffee, orderedCoffees: $orderedCoffees)
                                .navigationTitle("\(Coffee.name)")
                                .toolbar {
                                    ToolbarItem(placement: .navigationBarTrailing) {
                                        Image("Logo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 40)
                                        
                                        
                                    }
                                }
                        } label: {
                            if Coffee.coffeeType == .espresso {
                                CoffeeTileView(coffee: Coffee)
                            }
                        }
                        
                        
                    }
                    
                }
            }
                Text("Drip Coffee:")
                    .font(.title2)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(whenSearching, id: \.name) { Coffee in
                            NavigationLink {
                                CustomizationView(coffee: Coffee, orderedCoffees: $orderedCoffees)
                                    .navigationTitle("\(Coffee.name)")
                                    .toolbar {
                                        ToolbarItem(placement: .navigationBarTrailing) {
                                            Image("Logo")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 40)
                                            
                                            
                                        }
                                    }
                            } label: {
                                if Coffee.coffeeType == .drips {
                                    CoffeeTileView(coffee: Coffee)
                                }
                            }
                            
                            
                        }
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .secondaryAction) {
                        Button("Reset Cart", systemImage: "arrow.counterclockwise") {
                            orderedCoffees = []
                        }
                    }
                    
                    ToolbarItem(placement: .primaryAction) {
                        NavigationLink {
                            CartView(orderedCoffees: $orderedCoffees)
                        } label: {
                            Image(systemName: "cart")
                                .badge(orderedCoffees.count)
                        }
                    }
                    
                }
                
            }
        .searchable(text: $searchResults, placement: .sidebar)
    
        }
    }
        

    #Preview {
        ContentView()
    }
    
