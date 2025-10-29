# ⚡ Voltage Detection & Popup Implementation

## Overview
I've successfully implemented a comprehensive voltage monitoring system with real-time popup alerts for your JavaFX application. The system detects voltage anomalies and displays immediate visual alerts to users.

## 🎯 What Was Implemented

### 1. **VoltageMonitoringService** (`src/main/java/com/ebg/service/VoltageMonitoringService.java`)
- **Purpose**: Core service for monitoring voltage levels and detecting anomalies
- **Features**:
  - Real-time voltage simulation (90% normal, 10% anomalies)
  - Configurable voltage thresholds:
    - Normal: 220-240V
    - High/Low: 180-280V  
    - Critical: <180V or >280V
  - Automatic anomaly detection
  - Callback-based alert system

### 2. **VoltageAlertPopup** (`src/main/java/com/ebg/ui/VoltageAlertPopup.java`)
- **Purpose**: Custom JavaFX popup for displaying voltage alerts
- **Features**:
  - Color-coded alerts based on severity
  - Blinking animation for critical alerts
  - Auto-close for non-critical alerts (10 seconds)
  - Professional styling with icons and timestamps
  - Acknowledge/Dismiss buttons

### 3. **Updated ConsumerDashboardController** (`src/main/java/com/ebg/ui/ConsumerDashboardController.java`)
- **Purpose**: Integration point for voltage monitoring in the main dashboard
- **Features**:
  - Real-time voltage display updates
  - Automatic popup triggering
  - Status color coding
  - Cleanup on logout

### 4. **Enhanced FXML Interface** (`src/main/resources/fxml/ConsumerDashboard.fxml`)
- **Purpose**: Added voltage monitoring section to the dashboard
- **Features**:
  - Live voltage display
  - Status indicators
  - Voltage range information
  - Professional layout

### 5. **CSS Styling** (`src/main/resources/styles/dashboard.css`)
- **Purpose**: Visual styling for voltage monitoring components
- **Features**:
  - Color-coded status indicators
  - Professional card layouts
  - Responsive design

## 🚀 How It Works

### Voltage Detection Flow:
1. **Monitoring Starts**: `VoltageMonitoringService` begins checking voltage every 5 seconds
2. **Voltage Reading**: Simulates realistic voltage readings (90% normal, 10% anomalies)
3. **Anomaly Detection**: Compares readings against predefined thresholds
4. **Alert Generation**: Creates `VoltageAlert` objects for non-normal readings
5. **Popup Display**: `VoltageAlertPopup` shows visual alerts with appropriate styling
6. **Real-time Updates**: Dashboard displays current voltage and status

### Alert Types:
- **✅ Normal**: 220-240V (Green)
- **⚠️ High/Low**: 180-280V (Orange) 
- **🚨 Critical High**: >280V (Red, Blinking)
- **🚨 Critical Low**: <180V (Red, Blinking)

## 📁 Files Updated/Created

### New Files:
1. `src/main/java/com/ebg/service/VoltageMonitoringService.java`
2. `src/main/java/com/ebg/ui/VoltageAlertPopup.java`
3. `src/main/java/com/ebg/test/VoltageMonitoringTest.java`
4. `VOLTAGE_MONITORING_README.md`

### Modified Files:
1. `src/main/java/com/ebg/ui/ConsumerDashboardController.java`
2. `src/main/resources/fxml/ConsumerDashboard.fxml`
3. `src/main/resources/styles/dashboard.css`

## 🎮 Testing the Implementation

### Method 1: Run the Application
```bash
mvn javafx:run
```
- Login to the dashboard
- Navigate to Consumer Dashboard
- Watch the voltage monitoring section
- Popups will appear automatically when anomalies are detected

### Method 2: Run Test Class
```bash
mvn exec:java -Dexec.mainClass="com.ebg.test.VoltageMonitoringTest"
```
- Tests voltage monitoring in console
- Shows alert generation
- Demonstrates different voltage scenarios

## 🔧 Customization Options

### 1. **Adjust Voltage Thresholds**
Edit `VoltageMonitoringService.java`:
```java
private static final double NORMAL_VOLTAGE_MIN = 220.0;
private static final double NORMAL_VOLTAGE_MAX = 240.0;
private static final double CRITICAL_VOLTAGE_MIN = 180.0;
private static final double CRITICAL_VOLTAGE_MAX = 280.0;
```

### 2. **Modify Alert Messages**
Edit `VoltageMonitoringService.java` in `generateAlertMessage()` method:
```java
case HIGH:
    return String.format("⚠️ Voltage High: %.1fV detected. Check electrical connections.", voltage);
```

### 3. **Change Popup Appearance**
Edit `VoltageAlertPopup.java`:
- Modify colors in `getBackgroundColor()` and `getTextColor()`
- Adjust popup size in `createPopupContent()`
- Change auto-close timing in `startAutoClose()`

### 4. **Update Monitoring Frequency**
Edit `VoltageMonitoringService.java`:
```java
// Change from 5 seconds to desired interval
scheduler.scheduleAtFixedRate(this::checkVoltage, 0, 5, TimeUnit.SECONDS);
```

## 🔌 Integration with Real Hardware

To connect with actual voltage sensors, replace the `simulateVoltageReading()` method in `VoltageMonitoringService.java`:

```java
private double simulateVoltageReading() {
    // Replace with actual hardware reading
    // Example: return voltageSensor.readVoltage();
    return actualVoltageValue;
}
```

## 📊 Real-time Features

- **Live Updates**: Voltage display updates every second
- **Instant Alerts**: Popups appear immediately when anomalies detected
- **Visual Feedback**: Color-coded status indicators
- **Professional UI**: Modern, responsive design
- **User Control**: Acknowledge/Dismiss buttons

## 🎯 Key Benefits

1. **Immediate Detection**: Real-time voltage monitoring
2. **Visual Alerts**: Clear, attention-grabbing popups
3. **User-Friendly**: Easy to understand status indicators
4. **Customizable**: Flexible thresholds and messages
5. **Professional**: Modern UI design
6. **Reliable**: Robust error handling and cleanup

The voltage monitoring system is now fully integrated and ready to use! Users will see real-time voltage readings and receive immediate popup alerts when voltage goes out of range.
