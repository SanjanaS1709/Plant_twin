# PlantTwin: Intelligent Plant Care Assistant 🌱📱

**PlantTwin** is a comprehensive, AI-powered Digital Twin application for indoor and outdoor plant care. It bridges the gap between physical plants and digital management by providing real-time identification, disease diagnosis, environmental monitoring, and personalized care schedules.

Built with a **Flutter** frontend and a **FastAPI** backend, PlantTwin leverages a dual-model **Deep Learning** architecture (MobileNetV2 and ResNet50) to help users keep their plants healthy and thriving.

## 🚀 Key Features

### 1. 🌿 AI-Powered Plant Identification
Instantly identify plants by simply taking a photo.
- **Technology**: Deep Convolutional Neural Networks (MobileNetV2).
- **Capabilities**: Recognizes **17 distinct plant species** perfectly.
- **Output**: Provides common name, botanical name, and immediate access to care guides.

### 2. 🩺 Universal Disease Detection (Offline ResNet50 Fallback)
Early diagnosis of plant health issues to prevent spread and damage.
- **Technology**: Specialized Image Classification models trained on plant pathology datasets (PyTorch).
- **Primary Model**: A highly accurate local model detecting diseases for Aloe Vera, Pothos, and Snake Plant.
- **Universal Fallback (Phase 2)**: A 90MB **ResNet50** model analyzing 17 unique disease classes (including Early Blight, Late Blight, Target Spot, etc.). For the remaining 14 unsupported plants, this universal offline model acts as a "substitute teacher," utilizing highly generalized fungal and bacterial visual features to successfully flag sick plants and reduce their health scores, ensuring a 100% offline, privacy-first diagnostic experience.

### 3. 💧 Smart Care Reminders & Scheduling
Never forget to water or fertilize again.
- **Dynamic Scheduling**: Generates strict specific schedules for Watering, Fertilizing, Pruning, and Repotting based on the plant species.
- **PostgreSQL Persistence**: Task schedules are safely stored and synced across devices using **Supabase PostgreSQL**.

### 4. 📚 Comprehensive Plant Knowledge Base
- Detailed care profiles for supported plants.
- Translates dynamic backend data into actionable "To-Do" lists.

---

## 🛠️ Technical Architecture

The project is structured as a disjoint client-server application.

### 📱 Frontend (Mobile & Web App)
- **Framework**: **Flutter** (Dart) - Cross-platform (iOS/Android/Web). Web environment runs via Web Server build.
- **State Management**: Stateful widgets with dynamic Secure Storage tokens.
- **Network Security**: Strict 127.0.0.1 CORS loopback alignment to bypass Safari WebKit origin blocks.
- **Key Libraries**: `http` for REST, `shared_preferences` for JWT caching.

### 🔙 Backend (API Server)
- **Framework**: **FastAPI** (Python 3.12) - High-performance, async-ready web framework.
- **Database**: **Supabase PostgreSQL** in the Cloud, connected via SQLAlchemy ORM.
- **Authentication**: **OAuth2** with Password flow & **Bcrypt** hashed JWT (JSON Web Tokens) for impenetrable user sessions.

### 🧠 Machine Learning (The "Brain")
The core intelligence of PlantTwin is powered by local offline PyTorch instances.

#### **1. Plant Identification Model (`universal_model-2.pth`)**
- **Classes**: 17
- **Base**: MobileNetV2

#### **2. Disease Detection Model (`indoor_disease_model.pth` & `resnet50_phase2.pth`)**
- **Classes**: 16 (Primary), 17 (Fallback)
- **Base**: MobileNetV2 & ResNet50

---

## 🚀 Getting Started

### Prerequisites
- Python 3.12+
- Flutter SDK
- A Supabase PostgreSQL database URL

### 1. Backend Setup
Navigate to the `backend` directory.

```bash
cd backend
# Create and activate virtual environment
python3 -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Create .env file with Supabase URL & JWT Secret
echo "DATABASE_URL=postgresql://postgres.xxx:password@aws-0-eu-central-1.pooler.supabase.com:6543/postgres" > .env
echo "SECRET_KEY=your_secret_key" >> .env

# Run database migrations
alembic upgrade head

# Start the API server
sh ../run_backend.sh
```
The API is live at `http://127.0.0.1:8000`.

### 2. Frontend Setup
Navigate to the root directory.

```bash
# Run the Flutter App as a Web Server on Port 51152
sh ./run_frontend.sh
```
Access the dashboard via Web Browser at `http://127.0.0.1:51152`.

---
## 🤝 Contribution
Contributions are welcome! Please fork the repository and submit a Pull Request.

## 📄 License
This project is licensed under the MIT License.
