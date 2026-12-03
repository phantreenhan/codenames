# Mật Từ

Web Flutter cho hai đội đoán từ tiếng Việt trên bàn 5×5.

## Chạy trên máy

```sh
flutter pub get
flutter run -d web-server --web-port 8080
```

Mở http://localhost:8080. Tiếp tục dùng cùng địa chỉ và cổng để thấy các ván đã lưu.

## Chơi trong mạng nội bộ

```sh
flutter build web
python3 -m http.server 8080 --bind 0.0.0.0 --directory build/web
```

Máy trong cùng mạng mở địa chỉ IP nội bộ của máy chủ ở cổng 8080.

1. **Captain** tạo ván, giữ riêng Keycard và gửi mã cho nhóm.
2. **Người chơi** chọn mã trong mục **Ván đã lưu**. Trên thiết bị khác, chọn **Nhập mã ván** và điền mã Captain gửi.
3. Cả nhóm dùng một màn hình người chơi chung để lật thẻ và theo dõi lượt. Hai chế độ có thể xem cùng một ván trên cùng trình duyệt.

Mỗi mã tái tạo đúng 25 từ, thứ tự thẻ và bố trí phe trên mọi thiết bị. Danh sách ván và tiến độ lật thẻ lưu trong trình duyệt. Các tab dùng cùng hồ sơ trình duyệt có thể theo dõi tiến độ của nhau. Thiết bị khác có tiến độ riêng.

## Danh sách từ

Danh sách từ tiếng Việt nằm trong [assets/words/vi.json](assets/words/vi.json).
Các mã ván hiện tại dựa vào thứ tự và số lượng mục. Đổi thứ tự hoặc số lượng sẽ làm mã cũ mở bàn khác.
