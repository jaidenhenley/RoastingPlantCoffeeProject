//
//  CartView.swift
//  RoastingPlant
//
//  Created by Jaiden Henley on 1/6/26.
//

import SwiftUI

struct CartView: View {
    @Binding var orderedCoffees: [Coffee]
    @State private var showAlert: Bool = false
    
    private var subtotal: Double {
        orderedCoffees.reduce(0) { partial, item in
            partial + item.calculateFinalPrice()
        }
    }
    var tax: Double { subtotal * 0.06 }
    var total: Double { subtotal + tax }
    
    var body: some View {
        VStack {
            if orderedCoffees.isEmpty {
                Text("Cart Empty")
                    .font(.title)
            } else {
                List {
                    Section {
                        ForEach(orderedCoffees, id: \.self) { coffee in
                            HStack {
                                Image(coffee.assetName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 64, height: 64)
                                    .cornerRadius(8)
                                
                                VStack {
                                    if coffee.iced == true {
                                        Text("\(coffee.size.rawValue) Iced \(coffee.name)")
                                            .font(.body)
                                            .fontWeight(.semibold)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .padding(.horizontal)
                                    } else {
                                        Text("\(coffee.size.rawValue) \(coffee.name)")
                                            .font(.body)
                                            .fontWeight(.semibold)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .padding(.horizontal)
                                    }
                                    
                                    Text("\(coffee.milkType) milk, \(coffee.sugar) sugar")
                                        .font(.caption)
                                        .fontWeight(.light)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.horizontal)
                                }
                                if coffee.milkPrice() == 0 {
                                    VStack {
                                        Text("$\(coffee.basePrice(), specifier: "%.2f")")
                                    }
                                    .padding(.horizontal)
                                } else {
                                    VStack {
                                        Text("$\(coffee.basePrice(), specifier: "%.2f")")
                                        Text("$\(coffee.milkPrice(), specifier: "%.2f")")
                                            .font(.caption)
                                    }
                                    .padding(.horizontal)
                                }
                            }
                            .swipeActions(allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    if let index = orderedCoffees.firstIndex(where: { $0.name == coffee.name && $0.assetName == coffee.assetName}) {
                                        orderedCoffees.remove(at: index)
                                    }
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                      
                    }
                    Section("Cost Summary") {
                        HStack {
                            Text("Subtotal")
                            Spacer()
                            Text("$\(subtotal, specifier: "%.2f")")
                        }
                        HStack {
                            Text("Taxes")
                            Spacer()
                            Text("$\(tax, specifier: "%.2f")")
                        }
                        HStack {
                            Text("Total")
                                .fontWeight(.semibold)
                            Spacer()
                            Text("$\(total, specifier: "%.2f")")
                                .fontWeight(.semibold)
                        }
                    }
                    Section {
                        Button {
                            showAlert = true
                        } label: {
                            Text("Place Order")
                                .frame(maxWidth: .infinity, alignment: .center)
                                .font(.body)
                                .foregroundStyle(.white)
                        }
                        .listRowBackground(Color.main)
                        
                        
                    }
            
                }
                
                
            }
        }
        .navigationTitle("Cart")
        .toolbar {
            ToolbarItem {
                Image(systemName: "cart")
                    .badge(orderedCoffees.count)
            }
        }
        .alert("Order Placed", isPresented: $showAlert) {
            Button("OK") {
                orderedCoffees = []
            }
        } message: {
            Text("Thank you for ordering from Roasting Plant Coffee")
        }
    }
    

}

#Preview {
    CartView(orderedCoffees: .constant([Coffee(name: "Latte", assetName: "Latte")]))
}
