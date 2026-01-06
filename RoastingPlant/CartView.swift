//
//  CartView.swift
//  RoastingPlant
//
//  Created by Jaiden Henley on 1/6/26.
//

import SwiftUI

struct CartView: View {
    var orderedCoffee: [Coffee] = []
    
  //  let exampleCoffee = Coffee(
    
    
    
    var body: some View {
        
        ForEach(orderedCoffee, id: \.self) { coffee in
            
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
        }
    }
}

#Preview {
    CartView()
}
