# TaskFlow — To-Do List App (Flutter)

แอป To-Do List สร้างด้วย Flutter รองรับ Android, Web และ Desktop

## Features
- ✅ เพิ่ม / ลบ / แก้ไข รายการงาน (CRUD ครบ)
- ✅ กดติ๊กเพื่อทำเครื่องหมาย "เสร็จแล้ว" พร้อมขีดทับข้อความ
- ✅ บันทึกข้อมูลลง Local Storage (`shared_preferences`) — ข้อมูลคงอยู่หลังปิดแอป
- ✅ แสดงแยกประเภท: งานค้างอยู่ / งานที่เสร็จแล้ว
- ✅ รองรับ Android, Web, Desktop

## โครงสร้างโปรเจกต์

```
lib/
├── main.dart               # Entry point
├── app.dart                # MaterialApp + theme + Provider
├── models/
│   └── task.dart           # Task model + JSON serialization
├── services/
│   └── storage_service.dart # SharedPreferences CRUD
├── providers/
│   └── task_provider.dart  # State management (ChangeNotifier)
├── screens/
│   └── home_screen.dart    # Main screen
└── widgets/
    ├── add_task_bar.dart    # Input bar
    ├── stats_row.dart       # นับจำนวนงาน
    ├── task_section.dart    # Section header + list
    └── task_tile.dart       # รายการงาน (view/edit mode)
```

## วิธีรัน

```bash
# ติดตั้ง dependencies
flutter pub get

# Android
flutter run -d android

# Web
flutter run -d chrome

# Desktop (Windows/macOS/Linux)
flutter run -d windows   # หรือ macos / linux
```

## Dependencies

| Package | Version | ใช้ทำอะไร |
|---|---|---|
| `shared_preferences` | ^2.2.2 | Local storage |
| `uuid` | ^4.3.3 | สร้าง unique ID สำหรับแต่ละ task |
| `provider` | ^6.1.2 | State management |

## Architecture

- **Model**: `Task` — ข้อมูลงาน (id, title, isDone, createdAt)
- **Service**: `StorageService` — อ่าน/เขียน JSON ลง SharedPreferences
- **Provider**: `TaskProvider` — จัดการ state + เรียก service
- **UI**: Widgets แยกชัดเจน ไม่มี business logic ใน widget
