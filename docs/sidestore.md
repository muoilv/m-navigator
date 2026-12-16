# Cài m-navigator bằng SideStore (Windows, Apple ID miễn phí)

SideStore cũng ký lại app bằng Apple ID của bạn, giống AltStore. Khác biệt chính: **sau khi thiết lập xong, SideStore tự refresh ngay trên iPhone**, không cần máy tính bật AltServer mỗi tuần. Máy tính chỉ cần dùng một lần lúc cài đặt.

File cài đặt dùng chung với AltStore: [Releases → latest](https://github.com/muoilv/m-navigator/releases/tag/latest) → `m-navigator.ipa`.

## So với AltStore

| | AltStore | SideStore |
|---|---|---|
| Refresh mỗi 7 ngày | Cần máy tính chạy AltServer, cùng mạng Wi-Fi | Ngay trên iPhone, chỉ cần bật LocalDevVPN |
| Máy tính | Cần thường xuyên | Chỉ lúc cài đặt, và khi phải tạo lại file ghép đôi |
| Thiết lập ban đầu | Đơn giản hơn | Thêm file ghép đôi và VPN cục bộ |
| Giới hạn Apple ID miễn phí | 3 app, 7 ngày, 10 App ID / 7 ngày | Như AltStore |

## Chuẩn bị

- Máy tính **Windows 64-bit (x64)**. Windows on ARM không chạy được.
- Cáp USB để cắm iPhone.
- Một **Apple ID phụ**. Không nên dùng Apple ID chính.
- Nếu iPhone đang có AltStore, nên gỡ AltStore trước để tránh hai bên cùng chiếm chỗ app và App ID.

## Cài đặt lần đầu (khoảng 20–30 phút)

### 1. Trên iPhone: cài LocalDevVPN
Cài **LocalDevVPN** từ App Store. Đây là VPN cục bộ: nó không gửi dữ liệu ra ngoài mà chỉ giúp SideStore "giả làm máy tính" để tự ký và cài app ngay trên iPhone.

### 2. Trên Windows: cài driver và iloader
1. Cài **iTunes** từ trang của Apple, mở iTunes ít nhất một lần để Windows nhận driver iPhone.
2. Tải **iloader** bản x64 `.msi` từ [GitHub releases của iloader](https://github.com/nab138/iloader/releases) và cài đặt.

### 3. Cài SideStore lên iPhone
1. Cắm iPhone vào máy tính, mở khoá màn hình và bấm **Tin cậy**.
2. Mở iloader và đăng nhập Apple ID phụ.
3. Chọn **Install SideStore (Stable)**. iloader sẽ tự tạo file ghép đôi (pairing file), chứng chỉ, và cài SideStore lên iPhone.

### 4. Trên iPhone: cho phép chạy app
1. Vào **Cài đặt → Cài đặt chung → Quản lý VPN & thiết bị**, chọn Apple ID của bạn → **Tin cậy**. Trên iOS 18 trở lên, nút này có thể là **Cho phép & Khởi động lại**.
2. Vào **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển**, bật lên và khởi động lại máy.
3. Mở **LocalDevVPN** → **Connect**, cho phép thêm cấu hình VPN và nhập mật mã máy.
4. Mở **SideStore**, đăng nhập Apple ID phụ nếu được hỏi.

Từ bước này trở đi không cần máy tính nữa.

### 5. Cài m-navigator
1. Mở Safari, vào trang [Releases](https://github.com/muoilv/m-navigator/releases/tag/latest), tải `m-navigator.ipa`. File được lưu vào app Tệp.
2. Bật **LocalDevVPN** (Connect).
3. Mở **SideStore → My Apps → +**, chọn `m-navigator.ipa`. Chờ SideStore ký và cài xong.

## Dùng hằng ngày

- **Refresh trước khi hết hạn 7 ngày:** bật LocalDevVPN → mở SideStore → **Refresh All**. Cách này refresh cả SideStore lẫn m-navigator.
  - Nên tạo một automation trong app **Phím tắt** (Shortcuts), ví dụ mỗi 3 ngày tự chạy refresh của SideStore, để khỏi quên.
  - Nếu LocalDevVPN đang tắt, SideStore không refresh được, kể cả refresh nền.
- **Cập nhật bản mới:** tải `m-navigator.ipa` mới, rồi chọn **+** trong SideStore và chọn file đó. AuthKey và cài đặt vẫn giữ nguyên.
- **LocalDevVPN và m-navigator không xung đột:** VPN này chỉ chạy cục bộ trên iPhone, không ảnh hưởng Bluetooth, GPS hay việc gọi API Vietmap.

## Sửa lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| SideStore báo lỗi kết nối hoặc lỗi pairing khi refresh/cài | Kiểm tra LocalDevVPN đang **Connected**. Tắt rồi bật lại VPN, thử lại |
| Vẫn lỗi pairing sau khi **cập nhật iOS** hoặc reset máy | File ghép đôi đã mất hiệu lực. Cắm lại máy tính, dùng iloader tạo và nhập lại pairing file |
| App không mở được | Đã quá 7 ngày. Bật LocalDevVPN → SideStore → **Refresh All**. Nếu chính SideStore cũng đã hết hạn, phải dùng iloader cài lại SideStore |
| Báo hết App ID | Apple ID miễn phí chỉ được 10 App ID trong 7 ngày, mà m-navigator dùng 2. Chờ hết chu kỳ, hoặc dùng Apple ID khác |

## Cài cho người khác

Mỗi người dùng Apple ID của riêng họ, và làm lại từ bước 1. Ai không có máy tính Windows thì bạn có thể làm bước 2–3 giúp họ trên máy của bạn. Từ đó trở đi họ tự refresh trên iPhone.

So với AltStore, SideStore hợp hơn cho nhóm khoảng 10 người, vì không ai phải để máy tính bật. Tuy vậy, mỗi người vẫn phải tự nhớ refresh hằng tuần.

---

Nguồn tham khảo: [iloader](https://github.com/nab138/iloader), [iloader wiki](https://github.com/nab138/iloader/wiki), [hướng dẫn cài SideStore của LiveContainer](https://livecontainer.github.io/docs/installation/lc_sidestore). Các bước có thể thay đổi theo phiên bản, nên đối chiếu với tài liệu chính thức khi gặp khác biệt.
