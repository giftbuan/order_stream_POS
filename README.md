
# Order Stream 🍜

A real-time restaurant order management system built with **Flutter** and **Supabase**. This project follows the **MVVM (Model-View-ViewModel)** architecture to ensure a scalable and maintainable codebase.

## 🚀 Key Features
* **Real-time Order Tracking**: Waiters receive instant notifications when customers place orders.
* **Staff Approval Pipeline**: Secure Row Level Security (RLS) ensures only authenticated staff can approve or modify orders.
* **Live Inventory Management**: Synchronized stock levels that update as orders are processed.

## 🛠️ Tech Stack
* **Frontend**: Flutter (Provider for State Management).
* **Backend**: Supabase (PostgreSQL, Auth, and Realtime).
* **Architecture**: MVVM.

## 📁 Project Structure
```text
lib/
├── models/         # Data blueprints
├── services/       # Supabase & API logic
├── viewmodels/     # Business & State logic
└── views/          # Flutter UI widgets