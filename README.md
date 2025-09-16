# Orders Page - Flutter Mobile UI

This project is a **Flutter implementation of the 'Orders Page'** from the provided web application screenshot.  
The goal is to make the page **responsive and user-friendly on mobile**.

---

## Features
- Clean **mobile card-based layout** instead of table view
- Filters, Search Bar (placeholder for now)
- Buy/Sell labels with color coding
- Executed/Total Qty display
- Pagination buttons (Previous/Next)
- Download & Cancel All actions in AppBar

---

## Project Structure
```
lib/
 ├── main.dart
 ├── models/order.dart
 └── screens/orders_page.dart
```

---

##  UI/UX Approach
- **Web → Mobile conversion**: Instead of a grid/table, each order is shown as a card for better readability on small screens.
- **Color Cues**: Buy → Green, Sell → Red.
- **Responsive Design**: Uses `ListView` and `Card` widgets for flexible layouts.

---

## Tech Stack
- Flutter (Dart)
- Material Design 3 Components

---

## How to Run
1. Clone this repository:
   ```bash
   git clone https://github.com/your-username/orders-app.git
   ```
2. Navigate to project folder:
   ```bash
   cd orders-app
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

---

## Future Enhancements
- API integration for live orders
- Search & filter functionality
- Pagination with backend support
- Dark Mode support

---