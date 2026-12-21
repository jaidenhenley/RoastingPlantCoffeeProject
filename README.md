# Roasting Plant

Mobile ordering app for a local Detroit coffee shop. Browse the menu, customize your drink, review it in a confirmation sheet, and add it to a cart with itemized pricing and tax. My first solo iOS project, built in a month.

<p>
  <img src="docs/screenshots/menu.jpg" alt="Menu split into espresso and drip coffee" width="200">
  <img src="docs/screenshots/customize.jpg" alt="Drink customization screen" width="200">
  <img src="docs/screenshots/cart.jpg" alt="Cart with itemized pricing and tax" width="200">
</p>

## Stack

Swift, SwiftUI

## Features

- Menu split into espresso and drip coffee sections with search
- Drink customization for size, milk type, sugar, iced/hot, special requests, and customer name
- Order confirmation sheet to review before adding to cart
- Multi-item cart with swipe-to-delete, itemized pricing, milk upcharges, subtotal, tax, and total
- Cart reset from the toolbar
- Place order with confirmation alert

## Architecture

**Coffee model.** A single struct holds all the drink data: name, asset, size, milk type, sugar count, iced flag, special requests, and customer name. Pricing logic is inside the struct too. The base price comes from the size, with $0.50 added if iced. Milk upcharges layer on top of that. There are separate functions for the base price, the milk upcharge by itself, and the tax calculation at 6%. The cart calls these directly so prices stay accurate as drinks are added or removed.

**Menu.** The main screen holds an array of drinks split into espresso and drip sections, each in a horizontal scroll. A search bar filters the list by name. Tapping a drink pushes to the customization screen.

**Customization.** Size and milk type use segmented pickers, sugar uses a stepper capped at 5, and iced is a toggle. There are text fields for customer name and special requests. Hitting "Add" attaches the name and requests to the drink, then presents a confirmation sheet as a half-height modal.

**Order confirmation.** The sheet shows the drink summary with base price, milk upcharge if any, tax, and drink total. The user can dismiss or confirm, and confirming adds the drink to the shared order array.

**State management.** The order array lives at the top level and passes down through bindings to every view that needs it. No view models, no persistence layer. The whole app shares one source of truth.

**Cart.** Each drink shows in a list with swipe-to-delete. The cost summary computes subtotal by looping through the order, applies 6% tax, and shows the total. "Place Order" triggers an alert and clears the cart.

## Requirements

- Xcode 16+
- iOS 18+

## Setup

```bash
git clone https://github.com/jaidenhenley/RoastingPlantCoffeeProject.git
```

Open RoastingPlant.xcodeproj in Xcode and run on a physical device or Simulator.

## Developer

Jaiden Henley | [Portfolio](https://jaidenhenley.com) | [LinkedIn](https://www.linkedin.com/in/jaiden-henley) | [jaidenhenleydev@gmail.com](mailto:jaidenhenleydev@gmail.com)
