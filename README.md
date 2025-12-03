# 🌎 Simple Translator Mobile Application

A fully-featured, cross-platform mobile translator application for real-time language translation, built using **Flutter**.  
This project emphasizes **API integration**, **local caching of translation history**, and **efficient state management**.

---

## 🚀 Core Features

### 🔤 Real-time Translation  
Fetches translations through asynchronous **GET** requests to an external translation API.

### 🌐 Dynamic Language Control  
Users can select **source** and **target** languages from a predefined list:  
**English, French, Italian, Spanish, Arabic**.  
Includes:
- Language filtering  
- Instant language swap button  

### 🗂️ Translation History Persistence  
Uses **Hive** (NoSQL database) to store all translations locally with high performance.

### 📄 Detailed History View  
History entries are expandable and display:
- Original text  
- Translated text  
- Language pair  
- Detailed translation segments (match/mapping data)

### 🧹 History Management  
Allows users to **clear all saved translations** from the local database (with confirmation prompt).

---

## 🏗️ Technical Architecture

| Component           | Technology     | Role                                                                |
|--------------------|----------------|---------------------------------------------------------------------|
| Frontend Framework | Flutter        | Cross-platform mobile UI development                                |
| Language           | Dart           | Application and business logic                                      |
| State Management   | GetX           | Reactive observables (.obs) and simplified routing                  |
| Networking         | Dio            | Handles asynchronous HTTP requests to the translation API           |
| Local Database     | Hive           | Fast NoSQL storage for translation history                          |
| Data Modeling      | Custom Classes | Defines `TranslateModel` and other models for JSON serialization    |

---

## ⚙️ Setup and Run Instructions

1. **Clone the Repository**
   ```bash
   git clone [Your_Repo_URL]
   cd translator_app
   
2. Install Dependencies
    ```bash
    flutter pub get

3. Run the Application
    ```bash
    flutter run
