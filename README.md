# Pati Buddy 🐾

[![iOS 17.0+](https://img.shields.io/badge/iOS-17.0%2B-black.svg?style=for-the-badge&logo=apple)](https://developer.apple.com/ios/)
[![Swift 5.9](https://img.shields.io/badge/Swift-5.9-orange.svg?style=for-the-badge&logo=swift)](https://developer.apple.com/swift/)
[![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-blue.svg?style=for-the-badge&logo=swift)](https://developer.apple.com/xcode/swiftui/)
[![SwiftData](https://img.shields.io/badge/Data-SwiftData-green.svg?style=for-the-badge&logo=sqlite)](https://developer.apple.com/xcode/swiftdata/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

> **Smart Care Assistant for Your Pet**

**Pati Buddy** is a comprehensive, local-first iOS application designed to help pet owners track the health, growth, and daily activities of their furry friends. Built with the latest Apple technologies, it demonstrates a modern approach to iOS development using **SwiftUI** and **SwiftData**.

<p align="center">
  <img src="https://github.com/user-attachments/assets/adef071a-7cf9-47a8-a6cc-757693370f3f" width="40%" style="border-radius: 10px;" alt="Pati Buddy Banner">
</p>

## 📱 Application Overview

Pati Buddy solves the problem of scattered pet health records. Instead of using notes or physical papers, owners can track vaccination dates, weight trends, allergies, and nutrition logs in one beautiful, pastel-themed dashboard.

### Key Features

* **🐶 Pet Profiles:** Manage detailed profiles for multiple pets with photos, breeds, and age calculations.
* **📈 Smart Weight Tracking:** Visualize weight history with interactive **Swift Charts**. Includes trend analysis with smooth Catmull-Rom interpolation.
* **🏥 Health & Vet Journal:** Log vaccines, surgeries, and check-ups.
* **⚠️ Allergy Management:** Track food or environmental allergies with severity levels.
* **🥗 Nutrition & Activity Log:** Keep a daily diary of food intake and playtime activities.
* **🌙 Modern UI:** A clean, card-based interface designed with a custom color palette.

---

## 📸 Screenshots

<div align="center">
  <table>
    <tr>
        <td align="center"><b>Empty State</b></td>
        <td align="center"><b>Pet List</b></td>
        <td align="center"><b>Add New Pet</b></td>
        <td align="center"><b>Dashboard</b></td>
    </tr>
    <tr>
        <td><img src="https://github.com/user-attachments/assets/b7fb98a8-d9ad-44c9-a35e-6a31222ec066" width="200"></td>
        <td><img src="https://github.com/user-attachments/assets/8ce24eda-aafa-4032-acd7-5944187313b8" width="200"></td>
        <td><img src="https://github.com/user-attachments/assets/cf1b0ca7-76b9-4516-bbba-727f3d4b846b" width="200"></td>
        <td><img src="https://github.com/user-attachments/assets/f32387c7-da58-406c-acb3-89c5561a555a" width="200"></td>
    </tr>
    <tr>
        <td align="center"><b>Weight Charts</b></td>
        <td align="center"><b>Health & Allergies</b></td>
        <td align="center"><b>Nutrition & Activity</b></td>
        <td align="center"><b>Delete Mode</b></td>
    </tr>
    <tr>
        <td><img src="https://github.com/user-attachments/assets/6c3e9dfe-f599-4c98-abc9-3f71f8a92c75" width="200"></td>
        <td><img src="https://github.com/user-attachments/assets/ab5c06e9-3b9b-42b0-a3cc-f002e5b9a4ff" width="200"></td>
        <td><img src="https://github.com/user-attachments/assets/192660c6-dc5d-4539-bf30-8038110b7ff4" width="200"></td>
        <td><img src="https://github.com/user-attachments/assets/eee950b6-2e93-4584-a9d4-e12cc81417d2" width="200"></td>
    </tr>
  </table>
</div>

---

## 🛠 Technical Stack

This project demonstrates a **Native SwiftUI approach**, utilizing the framework's declarative nature for both UI and data management.

### 🏗 Architecture: Native SwiftUI (MV)
The app follows the standard SwiftUI data flow pattern:
* **Model:** SwiftData classes (`@Model`) serve as the single source of truth.
* **View:** The UI observes the database directly using the `@Query` macro, ensuring the interface is always in sync with the data.
* **Logic:** Data manipulation (Insert/Delete) is handled via the Environment's `modelContext` directly within the views, leveraging SwiftData's conciseness.

### 📦 Frameworks & Tools
* **SwiftData:** Used for persistent storage. Features `@Relationship` macros to manage dependencies (e.g., Pet -> WeightEntries) and cascading deletes.
* **Swift Charts:** Renders dynamic and interactive graphs for weight tracking.
* **PhotosUI:** Native photo picker integration for pet profiles.

