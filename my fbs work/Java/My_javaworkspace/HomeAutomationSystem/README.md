
---

# 7. `Java/My_javaworkspace/HomeAutomationSystem/README.md`

```markdown
# Smart Home Automation System

## 📌 Description

Smart Home Automation System is a Java-based console application that simulates the management of rooms and smart devices in a home.

The application allows users to create rooms, add devices to rooms, control devices, view device status, and remove devices.

## ✨ Features

The system provides the following features:

- Add Room
- Add Device
- Turn Device ON/OFF
- Show Device Status
- Remove Device
- Manage multiple rooms
- Manage different types of home appliances

## 🏠 Supported Room Types

- Living Room
- Bedroom
- Kitchen
- Dining Hall
- Corridor
- Washroom

## 🔌 Supported Devices

- Light
- Fan
- AC
- TV
- Fridge
- Washing Machine
- Geyser
- Microwave
- Music Player

## 🏗️ Project Structure

```text
HomeAutomationSystem
│
├── controller
│   └── HomeController.java
│
├── model
│   ├── DAO
│   │   └── HomeDAO.java
│   │
│   ├── device
│   │   ├── Device.java
│   │   ├── AC.java
│   │   ├── Fan.java
│   │   ├── Fridge.java
│   │   ├── Geyser.java
│   │   ├── Light.java
│   │   ├── MicroWave.java
│   │   ├── MusicPlayer.java
│   │   ├── TV.java
│   │   └── WashingMachine.java
│   │
│   ├── house
│   │   └── House.java
│   │
│   ├── interface
│   │   └── Various device interfaces
│   │
│   └── room
│       └── Room classes
│
├── test
│   └── SmartHomeTest.java
│
└── view
    └── HomeView.java
