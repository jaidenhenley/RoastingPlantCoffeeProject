//
//  OrderConfirmationView.swift
//  RoastingPlant
//
//  Created by Jaiden Henley on 10/16/25.
//

import SwiftUI

struct OrderConfirmationView: View {
    let coffee: Coffee
    @State var customerName: String
    @Environment(\.dismiss) private var dismiss
    
    @Binding var orderedCoffees: [Coffee]
    
    var body: some View {
        
        NavigationStack {
            VStack {
                
                if let customerName = coffee.customerName {
                    Text("Thanks \(customerName) for your order!")
                        .padding(.horizontal)
                        .font(.title)
                        .fontWeight(.medium)
                } else {
                    
                    Text("Thanks for your order!")
                        .padding(.horizontal)
                        .font(.title)
                        .fontWeight(.semibold)
                }
                
                Divider()
                    .frame(height: 0.7)
                    .overlay(.black.opacity(0.6))
                
                if coffee.iced == true {
                    
                    HStack {
                        VStack {
                            Text("\(coffee.size.rawValue) Iced \(coffee.name)")
                                .font(.body)
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal)
                            
                            
                            
                            Text("\(coffee.milkType) Milk, \(coffee.sugar) Sugar")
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
                    
                } else {
                    HStack {
                        VStack {
                            Text("\(coffee.size.rawValue) \(coffee.name)")
                                .font(.body)
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal)
                            
                            
                            
                            Text("\(coffee.milkType) Milk, \(coffee.sugar) Sugar")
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
                }
                
                Divider()
                    .frame(height: 0.7)
                    .overlay(.black.opacity(0.6))
                
                if let specialRequests = coffee.specialRequests {
                    Text("Special Requests: \(specialRequests)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                } else {
                    
                    Text("No special requests")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                }
                
                Text("Tax          $\(coffee.calculateTaxPrice(), specifier: "%.2f")")                .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.horizontal)
                    .font(.caption)
                
                Text("Drink Total     $\(coffee.calculateFinalPrice() * 1.06, specifier: "%.2f")")                .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(8)
                    .font(.title3)
                
            }
            .navigationTitle("Add to Order")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        // Label containing the SF Symbol
                        Label("Settings", systemImage: "multiply")
                            .buttonStyle(.borderedProminent)
                            .tint(.gray)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        addToOrder()
                        dismiss()
                    } label: {
                        // Label containing the SF Symbol
                        Label("Settings", systemImage: "checkmark")
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.blue)
                    
                }
            }
        }
        
        Spacer()
        
    }
    
    func addToOrder() {
        orderedCoffees.append(coffee)
    }
}

    #Preview {
        OrderConfirmationView(coffee: Coffee(name: "Latte", assetName: "Latte", iced: true), customerName: "Jaiden", orderedCoffees: .constant([Coffee(name: "Example", assetName: "example", iced: false, sugar: 2, size: .Small, milkType: .Almond, specialRequests: nil, customerName: nil, coffeeType: .espresso)]))
    }

