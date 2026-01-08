//
//  CustomizationView.swift
//  RoastingPlant
//
//  Created by Jaiden Henley on 10/14/25.
//

import SwiftUI

struct CustomizationView: View {
    
    @State var showingConfirmation = false
    
    @State var showingSheet: Bool = false
    
    @State var coffee: Coffee
    @Binding var orderedCoffees: [Coffee]
    @State private var customerName: String = ""
    @State private var sRequests: String = ""
    
    
    var body: some View { 
        VStack{
            ZStack {
                Color.main
                    .frame(width: 240, height: 240)
                    .cornerRadius(16)
                
                Image(coffee.assetName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200)
            }
            
                Text("Size")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.title)
                    .padding(.horizontal)
            
            Picker("", selection: $coffee.size) {
                ForEach(Size.allCases, id:\.self) { size in
                    Text(size.rawValue)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(.horizontal)
            .onAppear{
                UISegmentedControl.appearance()
                    .selectedSegmentTintColor = .main
                UISegmentedControl.appearance()
                    .setTitleTextAttributes([.foregroundColor : UIColor.white], for: .selected)
            }
            
            
                Text("Type of Milk")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.title)
                    .padding(.horizontal)
            
            Picker("", selection: $coffee.milkType) {
                ForEach(MilkType.allCases, id:\.self) { milk in
                    Text(milk.rawValue)
                        
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            
            HStack {
                Text("Sugar Packets:")
                    .font(.title)
                Spacer()

                Stepper("              \(coffee.sugar)", value:$coffee.sugar, in:0...5)
            }
            .padding(.horizontal)
            
            Toggle("Iced", isOn:$coffee.iced).padding(.horizontal)
                .font(.title)
            
            VStack(spacing: 30) {
                TextField("Enter your name", text:$customerName)
                    .frame(width: 250)
                    .textFieldStyle(UnderlineTextFieldStyle())
                    .multilineTextAlignment(.leading)
                                
                TextField("Special Requests", text:$sRequests)
                    .frame(width: 250)
                    .textFieldStyle(UnderlineTextFieldStyle())
                    .multilineTextAlignment(.leading)
            }
            
            
            Button("Add") {
                
                updateOrder()
                showingSheet.toggle()
            }
            .foregroundStyle(.black)
            .frame(width: 100, height: 44)
            .background(Color.white)
                       .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color(red: 1.0, green: 0.6, blue: 0.0),
                                        .purple,
                                        .blue
                                    ]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    )
            .padding()
            
        }
        .sheet(isPresented: $showingSheet) {
            OrderConfirmationView(
                coffee: coffee,
                customerName: customerName,
                orderedCoffees: $orderedCoffees
            )
            .presentationDetents([.medium])
        }
            
        
    }
    
    func updateOrder() {
        if sRequests != "" {
            coffee.specialRequests = sRequests
        }
        if customerName != "" {
            coffee.customerName = customerName
        }
    }
}

#Preview {
    CustomizationView(coffee: Coffee(name: "Latte", assetName: "Latte"), orderedCoffees: .constant([Coffee(name: "Example", assetName: "example", iced: false, sugar: 2, size: .Small, milkType: .Almond, specialRequests: nil, customerName: nil, coffeeType: .espresso)]))
}

