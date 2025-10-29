## Voltoria Demo Guide

### Credentials
- Admin: username `admin`, password `password`
- Consumer: username `alice`, password `password`

### Steps
1) Admin login → open Admin Panel (`AdminPanel.fxml`).
   - Load demo data (toolbar button) to ensure a tariff plan and a customer exist.
   - Optionally create/edit tariff plan, slabs, and TOU windows.
2) Consumer login → Enter Usage (`EnterUsage.fxml`).
   - Select the consumer (e.g., Alice), enter Year/Month and Units Import (kWh).
   - Submit: reading is saved, bill is calculated and persisted.
   - Bill Details opens automatically.
3) Export PDF
   - Click "Export PDF", choose a file path.
   - The PDF includes breakdown, totals, CO2, and a QR payment code.
4) Dashboard
   - Consumer Dashboard shows current month CO2, any anomaly alert, and a chart with 12 months history + 3-month forecast.

### Create Tariff (Admin)
- Use New Plan → Add Slab → Add TOU (optional) → Save Plan.

### Create Consumption (Consumer)
- EnterUsage → Units Import (optionally Units Export) → Submit.

### Build & Run
```bash
mvn clean package
mvn javafx:run
```


