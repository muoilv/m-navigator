# Cài m-navigator bằng AltStore (Windows, Apple ID miễn phí)

AltStore tự ký lại app bằng Apple ID của bạn. **Không cần** tài khoản Apple Developer $99 và **không cần** máy Mac.

File cài đặt mới nhất: [Releases → latest](https://github.com/muoilv/m-navigator/releases/tag/latest) → `m-navigator.ipa`. Mỗi lần push lên `main`, workflow **Unsigned IPA (AltStore)** sẽ build lại file này.

## Giới hạn của Apple ID miễn phí

| Giới hạn | Ảnh hưởng |
|---|---|
| App hết hạn sau **7 ngày** | Hết hạn thì app không mở được. Dữ liệu vẫn còn, refresh là dùng lại được. AltStore tự refresh nếu máy tính chạy AltServer cùng mạng Wi-Fi với iPhone |
| Tối đa **3 app** cài cùng lúc | AltStore chiếm 1 chỗ, m-navigator chiếm 1 chỗ |
| Tối đa **10 App ID trong 7 ngày** | m-navigator dùng 2 App ID: app chính và widget. Đừng gỡ ra cài lại liên tục |

Nên dùng một **Apple ID phụ** để đăng nhập AltStore, không dùng Apple ID chính.

## Cài đặt lần đầu (khoảng 20 phút)

### Trên máy tính Windows
1. Cài **iTunes** và **iCloud** theo hướng dẫn tại [altstore.io](https://altstore.io). AltServer yêu cầu đúng bản tải từ trang của Apple, bản trên Microsoft Store có thể không chạy.
2. Tải và cài **AltServer for Windows** từ [altstore.io](https://altstore.io), rồi chạy. Icon AltServer sẽ hiện ở khay hệ thống.
3. Cắm iPhone vào máy qua cáp USB và bấm **Tin cậy** trên iPhone.
4. Mở iTunes, chọn iPhone và bật **Đồng bộ với iPhone này qua Wi-Fi**. AltStore cần tuỳ chọn này để tự refresh mà không cần cắm cáp.
5. Bấm icon AltServer → **Install AltStore** → chọn iPhone → đăng nhập Apple ID.

### Trên iPhone
6. Vào **Cài đặt → Cài đặt chung → Quản lý VPN & thiết bị**, chọn Apple ID của bạn → **Tin cậy**.
7. Vào **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển**, bật lên và khởi động lại máy. iOS 16 trở lên bắt buộc bước này.
8. Mở Safari, vào trang [Releases](https://github.com/muoilv/m-navigator/releases/tag/latest), tải `m-navigator.ipa`. File được lưu trong app Tệp.
9. Mở **AltStore → My Apps → +**, chọn `m-navigator.ipa`. Chờ AltStore ký và cài xong.

## Dùng hằng ngày

- **Refresh trước khi hết hạn 7 ngày:** để máy tính chạy AltServer cùng mạng Wi-Fi với iPhone, AltStore sẽ tự refresh trong nền. Nếu không, mở AltStore và bấm **Refresh All**.
- **Cập nhật bản mới:** tải `m-navigator.ipa` mới ở trang Releases, rồi trong AltStore chọn **+** và chọn file đó. AltStore cài đè lên bản cũ, AuthKey và cài đặt vẫn giữ nguyên.
- **Nếu app không mở được:** thường là đã quá 7 ngày. Mở AltStore → **Refresh All**.

## Cài cho người khác

Mỗi người cần **máy tính riêng chạy AltServer** và **Apple ID riêng**, rồi làm lại các bước ở trên. Với khoảng 10 người, mỗi người phải tự refresh hằng tuần và rất dễ quên. Khi đó **TestFlight** sẽ đỡ việc hơn: app sống 90 ngày, chỉ cần một link mời, không cần máy tính. Cách thiết lập TestFlight xem trong [ci-setup.md](ci-setup.md).

Một lựa chọn khác là **SideStore**: sau khi thiết lập lần đầu thì tự refresh ngay trên iPhone, không cần máy tính chạy AltServer. Đổi lại, phần thiết lập ban đầu phức tạp hơn AltStore. Hướng dẫn: [sidestore.md](sidestore.md).
