# Shop Smart Admin

A Flutter admin panel for managing the Shop Smart e-commerce application.

## Features

*   **Dashboard:** View key metrics and get an overview of your store's performance.
*   **Product Management:** Easily add, edit, and delete products.
*   **Category Management:** Organize your products into categories for better browsing.
*   **Image Uploads:** Upload product images directly to Firebase Storage.
*   **Search Functionality:** Quickly find products in your inventory.

## Technologies Used

*   **Flutter:** For building the cross-platform mobile application.
*   **Firebase:**
    *   **Cloud Firestore:** As the NoSQL database for storing product and category information.
    *   **Firebase Storage:** For hosting product images.
    *   **Firebase Core:** For integrating with the Firebase ecosystem.
*   **Provider:** For state management.
*   **Image Picker:** For selecting images from the device's gallery.
*   **Fluttertoast:** For displaying toast notifications.


## Project Structure

```
lib/
├── consts/         # Constants like colors, themes, and validators.
├── models/         # Data models for products, categories, etc.
├── providers/      # State management using Provider.
├── screens/        # UI screens for different parts of the app.
├── services/       # Services for interacting with Firebase.
└── widgets/        # Reusable UI components.
```

## Contributing

Contributions are welcome! Please feel free to submit a pull request.