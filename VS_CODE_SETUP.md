# Hướng dẫn thiết lập Flutter Development trong VS Code

## 🚀 Cài đặt cần thiết

### 1. Flutter SDK

- Tải và cài đặt Flutter SDK từ: https://flutter.dev/docs/get-started/install
- Thêm Flutter vào PATH environment variable

### 2. VS Code Extensions

Cài đặt các extensions sau trong VS Code:

| Extension                | ID                                   | Mô tả                             |
| ------------------------ | ------------------------------------ | --------------------------------- |
| Flutter                  | `Dart-Code.flutter`                  | Hỗ trợ Flutter development        |
| Dart                     | `Dart-Code.dart-code`                | Hỗ trợ Dart language              |
| Flutter Widget Snippets  | `alexisvt.flutter-snippets`          | Code snippets cho Flutter widgets |
| Awesome Flutter Snippets | `Nash.awesome-flutter-snippets`      | Thêm snippets hữu ích             |
| Error Lens               | `usernamehw.errorlens`               | Hiển thị lỗi inline               |
| Bracket Pair Colorizer   | `CoenraadS.bracket-pair-colorizer-2` | Màu sắc cho brackets              |

## 🔧 Cấu hình VS Code

### Settings đã được tạo trong `.vscode/settings.json`:

- Format code tự động khi save
- Hiển thị UI guides cho Flutter
- Cấu hình line length 80 ký tự
- Loại trừ các file build khỏi search

### Launch configurations đã được tạo trong `.vscode/launch.json`:

- Flutter (Chrome) - Chạy trên web browser
- Flutter (Windows) - Chạy trên Windows desktop
- Flutter (Profile Mode) - Chạy với profile mode
- Flutter (Release Mode) - Chạy với release mode

## 🎯 Cách sử dụng

### 1. Mở dự án

```bash
code .
```

### 2. Kiểm tra Flutter setup

```bash
flutter doctor
```

### 3. Cài đặt dependencies

```bash
flutter pub get
```

### 4. Chạy ứng dụng

- **Trên web**: `flutter run -d chrome`
- **Trên Windows**: `flutter run -d windows`
- **Debug trong VS Code**: F5 hoặc Ctrl+F5

### 5. Hot Reload

- **Hot Reload**: Ctrl+S (save file)
- **Hot Restart**: Ctrl+Shift+F5

## ⌨️ Shortcuts hữu ích

| Shortcut           | Hành động                  |
| ------------------ | -------------------------- |
| `Ctrl + .`         | Quick fixes và refactoring |
| `F12`              | Go to definition           |
| `Shift + F12`      | Find all references        |
| `Ctrl + Shift + O` | Go to symbol               |
| `Ctrl + T`         | Go to type                 |
| `Ctrl + Shift + P` | Command palette            |
| `F5`               | Start debugging            |
| `Ctrl + F5`        | Start without debugging    |

## 🔍 Debugging

### 1. Breakpoints

- Click vào gutter để đặt breakpoint
- F9 để toggle breakpoint

### 2. Debug Console

- Xem output và errors
- Evaluate expressions

### 3. Variables Panel

- Xem giá trị của variables
- Inspect objects

## 📱 Device Selection

### Chọn device để chạy:

1. Mở Command Palette (`Ctrl + Shift + P`)
2. Gõ "Flutter: Select Device"
3. Chọn device mong muốn

### Các device có sẵn:

- Chrome (web)
- Windows (desktop)
- Android devices (nếu có)
- iOS devices (nếu có)

## 🛠️ Troubleshooting

### Android toolchain issues:

```bash
flutter doctor --android-licenses
```

### Clean và rebuild:

```bash
flutter clean
flutter pub get
flutter run
```

### Update Flutter:

```bash
flutter upgrade
```

## 📚 Tài liệu tham khảo

- [Flutter Documentation](https://flutter.dev/docs)
- [VS Code Flutter Extension](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

## 🎉 Bắt đầu coding!

Bây giờ bạn đã sẵn sàng để phát triển Flutter app trong VS Code. Hãy mở file `lib/main.dart` và bắt đầu coding!
