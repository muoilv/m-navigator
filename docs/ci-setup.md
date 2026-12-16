# Build iOS từ Windows: GitHub Actions + fastlane → TestFlight

Không cần máy Mac. Mọi bước dưới đây làm trên trình duyệt hoặc PowerShell. Việc build và ký app chạy trên máy macOS của GitHub.

```
push / bấm Run workflow
   │
   ├─ CI (mỗi lần push)        band: npm test + aiot build (Linux) · iOS: swift test + xcodebuild test (macOS)
   ├─ Signing setup (1 lần)    tạo bundle ID + chứng chỉ Apple Distribution + profile → lưu mã hoá vào repo certs
   └─ TestFlight               build .rpk → build/ký app (kèm .rpk) → upload TestFlight → 10 người cài qua app TestFlight
```

Thời gian thiết lập lần đầu: khoảng 1–2 giờ, chưa tính thời gian Apple duyệt tài khoản developer.

## 1. Tài khoản Apple Developer

1. Đăng ký [Apple Developer Program](https://developer.apple.com/programs/) ($99/năm). Duyệt có thể mất 1–2 ngày.
2. Vào [Membership details](https://developer.apple.com/account#MembershipDetailsCard) và ghi lại **Team ID** (10 ký tự).
3. Chọn **bundle ID** cho app, dạng tên miền đảo ngược, ví dụ `com.tenban.mnavigator`. Widget sẽ tự dùng `<bundle ID>.RideWidget`.

## 2. App Store Connect API key

1. Vào [App Store Connect → Users and Access → Integrations → App Store Connect API](https://appstoreconnect.apple.com/access/integrations/api) → **Team Keys** → **+**.
2. Đặt tên `github-actions`, chọn quyền **Admin** (cần quyền này để tạo chứng chỉ và profile).
3. **Download API Key** để lấy file `AuthKey_XXXXXXXXXX.p8`. File này **chỉ tải về được một lần**. Cất kỹ và không commit vào repo.
4. Ghi lại **Key ID** và **Issuer ID** (hiện ở đầu trang).

## 3. Repo chứa chứng chỉ ký app (fastlane match)

1. Trên GitHub, tạo một repo **private** và để trống, ví dụ `m-navigator-certs`.
2. Tạo [fine-grained token](https://github.com/settings/personal-access-tokens/new):
   - Repository access: chỉ chọn `m-navigator-certs`.
   - Permissions: **Contents: Read and write**.
3. Tạo chuỗi xác thực trong PowerShell (thay `tenban` và token):

   ```powershell
   [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes("tenban:github_pat_xxx"))
   ```

4. Nghĩ một **mật khẩu match** đủ mạnh. Mật khẩu này dùng để mã hoá chứng chỉ trong repo certs, nên hãy lưu vào trình quản lý mật khẩu.

## 4. Đẩy repo lên GitHub và khai báo secrets

```powershell
cd d:\OTHER\m-navigator
git remote add origin https://github.com/tenban/m-navigator.git
git push -u origin main
```

**Nên để repo public:**
- Máy macOS của GitHub Actions miễn phí không giới hạn cho repo public. Repo private chỉ có khoảng 200 phút macOS/tháng, tương đương 15–20 lần build.
- Mã gốc theo giấy phép AGPL-3.0, vốn yêu cầu công khai mã cho người dùng.
- Repo không chứa bí mật nào: key và chứng chỉ đều nằm trong secrets.

Vào **Settings → Secrets and variables → Actions** của repo:

| Loại | Tên | Giá trị |
|---|---|---|
| Secret | `ASC_KEY_ID` | Key ID ở bước 2 |
| Secret | `ASC_ISSUER_ID` | Issuer ID ở bước 2 |
| Secret | `ASC_KEY_P8` | **Toàn bộ nội dung** file `.p8`, kể cả dòng `-----BEGIN PRIVATE KEY-----` (mở bằng Notepad rồi copy) |
| Secret | `MATCH_GIT_URL` | `https://github.com/tenban/m-navigator-certs.git` |
| Secret | `MATCH_GIT_BASIC_AUTHORIZATION` | Chuỗi base64 ở bước 3 |
| Secret | `MATCH_PASSWORD` | Mật khẩu match |
| Variable | `APP_IDENTIFIER` | Bundle ID, ví dụ `com.tenban.mnavigator` |
| Variable | `TEAM_ID` | Team ID |
| Variable (tuỳ chọn) | `APP_DISPLAY_NAME` | Tên hiện dưới icon, ví dụ `M Navigator` (mặc định: Maps4MiBand) |
| Variable (tuỳ chọn) | `TESTFLIGHT_GROUPS` | Tên nhóm tester bên ngoài, ví dụ `Ban be`, để mỗi bản build tự gửi tới nhóm này (xem bước 7) |
| Variable (tuỳ chọn) | `EXPORT_COMPLIANCE_EXEMPT` | `true` để tự trả lời câu hỏi về mã hoá (xem bước 8) |

## 5. Tạo chứng chỉ ký app (chạy 1 lần)

Vào **Actions → Signing setup → Run workflow**. Workflow sẽ:
- Đăng ký 2 bundle ID: app và `.RideWidget`.
- Tạo chứng chỉ **Apple Distribution** và 2 profile App Store.
- Đẩy tất cả, đã mã hoá, vào repo `m-navigator-certs`.

Chỉ cần chạy lại khi chứng chỉ hết hạn (sau 1 năm) hoặc bị thu hồi.

## 6. Tạo app trong App Store Connect (1 lần)

Bước này phải làm trên web vì API của Apple không hỗ trợ tạo app.

[Apps](https://appstoreconnect.apple.com/apps) → **+** → **New App**:
- Platform: **iOS**
- Name: tên phải là duy nhất trên toàn App Store, ví dụ `M Navigator VN`. Tên này chỉ hiện trong TestFlight.
- Primary language: Vietnamese
- Bundle ID: chọn bundle ID vừa được tạo ở bước 5
- SKU: tuỳ ý, ví dụ `mnavigator`

## 7. Build và phát hành

Có hai cách chạy:
- **Actions → TestFlight → Run workflow**, có thể điền "What to test".
- Push tag: `git tag v0.2.0; git push origin v0.2.0`. Số version `0.2.0` lấy từ tên tag.

Mỗi lần build mất khoảng 10–20 phút. Sau đó Apple xử lý thêm khoảng 5–15 phút thì bản build mới hiện trong TestFlight.

**Mời 10 người dùng**, chọn một trong hai cách:

| Cách | Ưu điểm | Nhược điểm |
|---|---|---|
| **Internal testers** | Bản build có ngay, không phải chờ Apple duyệt | Phải mời từng người vào **Users and Access** của App Store Connect (quyền tối thiểu, ví dụ *Customer Support*) |
| **External testers** (khuyến nghị cho bạn bè) | Tạo nhóm trong tab TestFlight, bật **Public Link**, gửi link là xong. Đặt `TESTFLIGHT_GROUPS` bằng tên nhóm để bản sau tự gửi tới nhóm | Bản build đầu của mỗi version phải qua Beta App Review, khoảng 1 ngày |

Người dùng cài app **TestFlight** từ App Store, mở link mời rồi bấm Install. Mỗi bản build **hết hạn sau 90 ngày**, nên cần chạy lại workflow định kỳ.

## 8. Câu hỏi về mã hoá (Export compliance)

App dùng AES và HMAC để nói chuyện với vòng. Mỗi bản build, App Store Connect sẽ hỏi app có dùng mã hoá thuộc diện phải khai báo không:
- Nếu không đặt `EXPORT_COMPLIANCE_EXEMPT`, bạn trả lời câu hỏi này trên web cho từng bản build, trong tab TestFlight → Manage.
- Nếu bạn đã tự xác định app thuộc diện được miễn, đặt `EXPORT_COMPLIANCE_EXEMPT=true` để bỏ qua câu hỏi. **Đây là quyết định của bạn.**

## 9. Lấy bản cập nhật từ maps4miband

Repo giữ lịch sử upstream ở remote `upstream`:

```powershell
git fetch upstream
git merge upstream/main
```

Fastlane chỉ sửa bundle ID, team và profile trong bản checkout trên CI, **không sửa file `.xcodeproj` trong repo**. Nhờ vậy merge từ upstream sẽ ít bị xung đột.

## Sửa lỗi thường gặp

| Lỗi | Cách xử lý |
|---|---|
| `Could not find App ... with bundle identifier` lúc upload | Chưa làm bước 6, hoặc chọn sai bundle ID khi tạo app |
| `No matching provisioning profiles found` / match báo thiếu profile | Chạy lại **Signing setup**. Kiểm tra `APP_IDENTIFIER` không có khoảng trắng thừa |
| `Authentication credentials are missing or invalid` | `ASC_KEY_P8` thiếu dòng BEGIN/END, hoặc Key ID và Issuer ID bị đảo nhau |
| match không clone được repo certs | Token đã hết hạn hoặc thiếu quyền Contents: Read and write. Tạo lại chuỗi base64 |
| `The bundle version must be higher` | Bản build cũ có số build lớn hơn. Chạy lại workflow, vì số build tăng theo `run_number` |
| Warning `no band/dist/*.rpk` trong log | Bước build band bị lỗi. Xem log bước "Build band quick app" |
| Cần xem log build chi tiết | Tải artifact **ios-build** của lượt chạy (có log của gym) |
