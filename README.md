# Bài Tập Về Nhà: MIT App Inventor — App Giải Phương Trình Bậc Nhất (3 Màn Hình)

> **Lưu ý:** Trong thư mục này đã có sẵn file project **`GiaiPhuongTrinhBacNhat.aia`** (import thẳng vào MIT App Inventor để build APK) và tool **`push_github.ps1`** (tự động commit & push lên GitHub).

---

## Phần 1: Hiểu biết về MIT App Inventor

### 1.1. MIT App Inventor là gì?
**MIT App Inventor** là một nền tảng phát triển ứng dụng di động (Android và iOS) dựa trên web, mã nguồn mở, ban đầu do Google phát triển và hiện do Học viện Công nghệ Massachusetts (MIT) duy trì tại địa chỉ: `https://ai2.appinventor.mit.edu`.

Điểm đặc biệt nhất của MIT App Inventor là lập trình theo kiểu **kéo-thả khối lệnh (Block-based Programming)** tương tự Scratch, giúp người chưa biết nhiều về code Java/Kotlin vẫn có thể tạo ra ứng dụng Android (`.apk` / `.aab`) hoàn chỉnh chỉ trong vài phút.

### 1.2. Cấu trúc 2 chế độ làm việc chính
| Chế độ | Vai trò | Thao tác chính |
|---|---|---|
| **Designer (Thiết kế)** | Xây dựng giao diện người dùng (UI) và chọn thành phần | Kéo-thả Button, Label, TextBox, Layout, Sensor... vào màn hình giả lập và chỉnh thuộc tính (Properties). |
| **Blocks (Lập trình khối)** | Xây dựng logic xử lý cho ứng dụng | Ghép các khối sự kiện (`when Button.Click`), điều kiện (`if/then/else`), toán học (`+ - * /`), chuyển màn hình... |

### 1.3. Ưu điểm và hạn chế
- **Ưu điểm:**
  - Chạy trực tiếp trên trình duyệt web, không cần cài đặt Android Studio nặng máy.
  - Trực quan, dễ học, không lo lỗi cú pháp (syntax error) nhờ ghép khối.
  - Hỗ trợ test trực tiếp trên điện thoại thật theo thời gian thực qua ứng dụng **MIT AI2 Companion** bằng mã QR.
  - Xuất file `.apk` nhanh chóng để cài đặt và chia sẻ.
- **Hạn chế:**
  - Khó tối ưu giao diện phức tạp hoặc hiệu năng cao như ứng dụng viết native (Kotlin/Java/Flutter).
  - Quản lý dự án lớn có nhiều màn hình/khối lệnh dễ rối.

---

## Phần 2: Hướng dẫn tạo App 3 Màn Hình bằng MIT App Inventor (Siêu Dễ)

### 2.1. Chọn bài toán
- **Bài toán:** Giải phương trình bậc nhất một ẩn $ax + b = 0$.
- **Lý do chọn:** Siêu dễ hiểu, đầu vào chỉ có 2 số $a, b$, nhưng vẫn đủ logic rẽ nhánh 3 trường hợp để kiểm chứng ứng dụng:
  1. $a = 0, b = 0 \Rightarrow$ Phương trình có vô số nghiệm.
  2. $a = 0, b \neq 0 \Rightarrow$ Phương trình vô nghiệm.
  3. $a \neq 0 \Rightarrow$ Phương trình có nghiệm duy nhất $x = -\frac{b}{a}$.

### 2.2. Kiến trúc 3 màn hình của ứng dụng
1. **`Screen1` (Màn hình chính):** Thông báo giới thiệu bài toán + 2 nút bấm:
   - Nút **Vào Giải Toán** $\rightarrow$ mở `Screen3_GiaiToan`.
   - Nút **Xem Thông Tin Tác Giả** $\rightarrow$ mở `Screen2_TacGia`.
2. **`Screen2_TacGia` (Màn hình tác giả):** Hiển thị thông tin tác giả (Họ tên, MSSV, Lớp, Môn học) + nút **Quay Lại**.
3. **`Screen3_GiaiToan` (Màn hình giải toán):** Ô nhập hệ số `a`, ô nhập hệ số `b`, nút **Giải Phương Trình**, nút **Nhập Lại**, vùng hiển thị **Output (Kết quả)**, và nút **Quay Lại Trang Chủ**.

---

### 2.3. Cách 1 — Dùng nhanh file `.aia` có sẵn (Khuyên dùng)
1. Truy cập `https://ai2.appinventor.mit.edu` và đăng nhập bằng tài khoản Google.
2. Trên thanh menu chọn **Projects** $\rightarrow$ **Import project (.aia) from my computer...**
3. Chọn file **`GiaiPhuongTrinhBacNhat.aia`** trong thư mục này và bấm **OK**.
4. Chuyển sang màn hình **`Screen2_TacGia`** $\rightarrow$ chọn `lblThongTin` $\rightarrow$ sửa lại Họ tên, MSSV, Lớp của bạn ở mục `Text`.
5. Chuyển thẳng sang **Phần 3** để xuất file APK.

---

### 2.4. Cách 2 — Tự tay làm từ đầu (Hướng dẫn cho người mới thấy dễ)

#### Bước 1: Tạo dự án mới
1. Vào `https://ai2.appinventor.mit.edu` $\rightarrow$ đăng nhập Google.
2. Bấm **Start new project** $\rightarrow$ đặt tên `GiaiPhuongTrinhBacNhat` $\rightarrow$ **OK**.

#### Bước 2: Thiết kế `Screen1` (Màn hình thông báo bài toán)
- Ở chế độ **Designer**, chọn `Screen1`, chỉnh `AlignHorizontal` = `Center: 3`, `Title` = `Giải Phương Trình Bậc Nhất`.
- Kéo từ **Palette $\rightarrow$ User Interface** thả vào màn hình:
  - `Label` (đổi tên `lblTieuDe`): `Text` = `ỨNG DỤNG GIẢI TOÁN`, `FontBold` = tích chọn, `FontSize` = `22`.
  - `Label` (đổi tên `lblMoTa`): `Text` = `Bài toán: Giải phương trình bậc nhất một ẩn ax + b = 0. Chọn chức năng bên dưới để bắt đầu.`
  - `Button` (đổi tên `btnVaoGiaiToan`): `Text` = `Vào Giải Toán`, `Width` = `Fill parent`.
  - `Button` (đổi tên `btnInfoTacGia`): `Text` = `Xem Thông Tin Tác Giả`, `Width` = `Fill parent`.
- Chuyển sang chế độ **Blocks** và ghép 2 khối:
  ```text
  when btnVaoGiaiToan.Click do
      open another screen (screenName: "Screen3_GiaiToan")

  when btnInfoTacGia.Click do
      open another screen (screenName: "Screen2_TacGia")
  ```

![Screen1 Designer](images/01_screen1_designer.png)
![Screen1 Blocks](images/02_screen1_blocks.png)

#### Bước 3: Tạo & thiết kế `Screen2_TacGia` (Màn hình thông tin tác giả)
- Bấm nút **Add Screen...** trên thanh công cụ $\rightarrow$ nhập tên `Screen2_TacGia` $\rightarrow$ **OK**.
- Ở **Designer**, kéo vào:
  - `Label` (`lblTieuDeTacGia`): `Text` = `THÔNG TIN TÁC GIẢ`, `FontBold` = tích chọn, `FontSize` = `22`.
  - `Label` (`lblThongTin`): `Text` = điền Họ tên, MSSV, Lớp, Email của bạn.
  - `Button` (`btnQuayLai`): `Text` = `Quay Lại Màn Hình Chính`, `Width` = `Fill parent`.
- Ở **Blocks**, ghép:
  ```text
  when btnQuayLai.Click do
      close screen
  ```

![Screen2_TacGia Designer](images/03_screen2_designer.png)
![Screen2_TacGia Blocks](images/04_screen2_blocks.png)

#### Bước 4: Tạo & thiết kế `Screen3_GiaiToan` (Màn hình nhập input, nút giải, output)
- Bấm **Add Screen...** $\rightarrow$ nhập tên `Screen3_GiaiToan` $\rightarrow$ **OK**.
- Ở **Designer**, kéo vào:
  - `Label` (`lblHuongDan`): `Text` = `Nhập hệ số a và b cho phương trình ax + b = 0:`
  - `TextBox` (`txtA`): `Hint` = `Nhập hệ số a`, tích chọn `NumbersOnly`, `Width` = `Fill parent`.
  - `TextBox` (`txtB`): `Hint` = `Nhập hệ số b`, tích chọn `NumbersOnly`, `Width` = `Fill parent`.
  - `Button` (`btnGiai`): `Text` = `Giải Phương Trình`, `Width` = `Fill parent`.
  - `Button` (`btnXoa`): `Text` = `Nhập Lại`, `Width` = `Fill parent`.
  - `Label` (`lblTieuDeKQ`): `Text` = `Kết quả:`, `FontBold` = tích chọn.
  - `Label` (`lblKetQua`): `Text` = `Chưa có kết quả`, `FontSize` = `18`.
  - `Button` (`btnVeTrangChu`): `Text` = `Quay Lại Trang Chủ`, `Width` = `Fill parent`.
- Ở **Blocks**, ghép logic giải toán:
  ```text
  when btnGiai.Click do
      if (txtA.Text = "") or (txtB.Text = "") then
          set lblKetQua.Text to "Vui lòng nhập đầy đủ hệ số a và b!"
      else if (txtA.Text = 0) then
          if (txtB.Text = 0) then
              set lblKetQua.Text to "Phương trình có vô số nghiệm."
          else
              set lblKetQua.Text to "Phương trình vô nghiệm."
      else
          set lblKetQua.Text to join("Nghiệm x = ", (0 - txtB.Text) / txtA.Text)

  when btnXoa.Click do
      set txtA.Text to ""
      set txtB.Text to ""
      set lblKetQua.Text to "Chưa có kết quả"

  when btnVeTrangChu.Click do
      close screen
  ```

![Screen3_GiaiToan Designer](images/05_screen3_designer.png)
![Screen3_GiaiToan Blocks](images/06_screen3_blocks.png)

---

## Phần 3: Kết quả file APK và mã QR — Dùng để làm gì?

Trên thanh menu MIT App Inventor, chọn **Build** $\rightarrow$ **Android App (.apk)**. Sau khi biên dịch xong (~30 giây), hệ thống trả về **2 thứ**: nút **Download .apk now** và một **mã QR**.

![Kết quả Build APK và mã QR](images/07_build_apk_qr.png)

### 3.1. File APK làm gì với nó?
- **APK (Android Package Kit)** là file cài đặt trọn gói của ứng dụng Android (tương tự file `.exe` / `.msi` trên Windows).
- Dùng để:
  1. **Cài trực tiếp vào máy ảo Android** (kéo thả file `.apk` vào BlueStacks, LDPlayer, Android Studio Emulator, hoặc dùng lệnh `adb install`).
  2. **Chép vào điện thoại Android thật** (qua cáp USB, Zalo, Google Drive...) để cài đặt offline mà không cần đưa lên Google Play Store.
  3. **Lưu trữ / nộp bài** lên GitHub hoặc gửi cho người khác dùng thử.

### 3.2. Mã QR làm gì với nó?
Trong MIT App Inventor có 2 loại mã QR cần phân biệt rõ:
1. **QR khi bấm `Build -> Android App (.apk)`:** Chứa đường link tải trực tiếp file `.apk` vừa biên dịch (có hiệu lực trong **2 giờ**). Dùng camera điện thoại Android hoặc app quét QR để tải ngay file `.apk` về máy và cài đặt mà không cần cáp USB.
2. **QR khi bấm `Connect -> AI Companion`:** Dùng app **MIT AI2 Companion** trên điện thoại quét để **chạy thử trực tiếp (live testing)** ngay khi đang chỉnh sửa giao diện/khối lệnh, không cần build APK.

---

## Phần 4: Hướng dẫn cài đặt lên Máy Ảo và Điện Thoại Thật

### 4.1. Cài đặt APK trên Máy ảo Android (Emulator)
Có thể dùng một trong các máy ảo sau:
- **Trên Windows (BlueStacks / LDPlayer / NoxPlayer):**
  1. Tải và cài đặt phần mềm giả lập (ví dụ **LDPlayer** hoặc **BlueStacks**).
  2. Khởi động máy ảo Android.
  3. Kéo thả file `GiaiPhuongTrinhBacNhat.apk` trực tiếp vào cửa sổ máy ảo (hoặc bấm biểu tượng **Cài đặt APK** ở thanh công cụ bên phải rồi chọn file `.apk`).
  4. Chờ 3–5 giây, biểu tượng app `GiaiPTBacNhat` xuất hiện trên màn hình chính máy ảo $\rightarrow$ bấm mở.
- **Trên Ubuntu / Android Studio Emulator (dùng ADB / Waydroid):**
  - Với Android Emulator: `adb install GiaiPhuongTrinhBacNhat.apk`
  - Với Waydroid (Ubuntu): `waydroid app install GiaiPhuongTrinhBacNhat.apk`

### 4.2. Cài đặt APK trên Điện thoại Android thật
1. **Cách A (Quét QR):** Mở camera / Zalo / trình quét QR $\rightarrow$ quét mã QR sau khi Build trên MIT App Inventor $\rightarrow$ bấm link để tải file `.apk`.
2. **Cách B (Copy file):** Gửi file `.apk` sang điện thoại (qua cáp USB, Zalo, Drive) $\rightarrow$ mở bằng trình quản lý tệp (**Files / Tệp của bạn**).
3. Bấm vào file `GiaiPhuongTrinhBacNhat.apk`:
   - Nếu hệ thống hỏi quyền, chọn **Cài đặt (Settings)** $\rightarrow$ bật **Cho phép từ nguồn này (Install unknown apps)**.
   - Nếu hiện cảnh báo Google Play Protect (do app tự build chưa ký lên CH Play), chọn **Chi tiết khác (More details)** $\rightarrow$ **Vẫn cài đặt (Install anyway)**.
4. Bấm **Cài đặt (Install)** $\rightarrow$ **Mở (Open)** để sử dụng.

![Cài đặt APK trên điện thoại Android thật](images/11_phone_install.png)

---

## Phần 5: Sử dụng thành quả, Tương tác & Đánh giá kết quả

### 5.1. Hình ảnh chạy thực tế

#### Trên máy ảo Android (Emulator)
| Màn hình chính (`Screen1`) | Thông tin tác giả (`Screen2_TacGia`) | Giải toán (`Screen3_GiaiToan`) |
|---|---|---|
| ![Emulator Screen1](images/08_emulator_screen1.png) | ![Emulator Screen2](images/09_emulator_screen2.png) | ![Emulator Screen3](images/10_emulator_screen3.png) |

#### Trên điện thoại Android thật
| Màn hình chính (`Screen1`) | Thông tin tác giả (`Screen2_TacGia`) | Giải toán (`Screen3_GiaiToan`) |
|---|---|---|
| ![Phone Screen1](images/12_phone_screen1.png) | ![Phone Screen2](images/13_phone_screen2.png) | ![Phone Screen3](images/14_phone_screen3.png) |

### 5.2. Kịch bản kiểm thử (Test Cases)
Mở ứng dụng trên máy ảo hoặc điện thoại thật và thực hiện lần lượt:

| STT | Màn hình | Thao tác người dùng | Kết quả mong đợi | Kết quả thực tế | Đánh giá |
|---|---|---|---|---|---|
| 1 | `Screen1` | Bấm nút **Xem Thông Tin Tác Giả** | Chuyển sang `Screen2_TacGia`, hiện đủ thông tin tác giả | Chuyển màn hình mượt, hiển thị đúng | Đạt |
| 2 | `Screen2_TacGia` | Bấm **Quay Lại Màn Hình Chính** | Quay về `Screen1` | Đóng màn hình 2, quay về `Screen1` | Đạt |
| 3 | `Screen1` | Bấm nút **Vào Giải Toán** | Chuyển sang `Screen3_GiaiToan` | Mở đúng màn hình giải toán | Đạt |
| 4 | `Screen3_GiaiToan` | Để trống `a`, `b` $\rightarrow$ bấm **Giải Phương Trình** | Hiện: `Vui lòng nhập đầy đủ hệ số a và b!` | Hiện đúng thông báo lỗi, không crash | Đạt |
| 5 | `Screen3_GiaiToan` | Nhập `a = 0`, `b = 0` $\rightarrow$ bấm **Giải Phương Trình** | Hiện: `Phương trình có vô số nghiệm.` | Hiện đúng kết quả | Đạt |
| 6 | `Screen3_GiaiToan` | Nhập `a = 0`, `b = 5` $\rightarrow$ bấm **Giải Phương Trình** | Hiện: `Phương trình vô nghiệm.` | Hiện đúng kết quả | Đạt |
| 7 | `Screen3_GiaiToan` | Nhập `a = 2`, `b = -4` $\rightarrow$ bấm **Giải Phương Trình** | Hiện: `Nghiệm x = 2` | Hiện `Nghiệm x = 2` | Đạt |
| 8 | `Screen3_GiaiToan` | Nhập `a = 3`, `b = 6` $\rightarrow$ bấm **Giải Phương Trình** | Hiện: `Nghiệm x = -2` | Hiện `Nghiệm x = -2` | Đạt |
| 9 | `Screen3_GiaiToan` | Bấm nút **Nhập Lại** | Xóa sạch ô `a`, `b`, reset kết quả | Xóa sạch đúng yêu cầu | Đạt |

### 5.3. Đánh giá chung
- **Tính đúng đắn:** Ứng dụng xử lý đủ 3 trường hợp nghiệm của phương trình bậc nhất và bắt lỗi đầu vào rỗng, không bị treo hay crash.
- **Giao diện & trải nghiệm:** Bố cục rõ ràng, dễ nhìn, nút bấm lớn dễ thao tác trên màn hình cảm ứng, điều hướng 3 màn hình mạch lạc.
- **Khả năng mở rộng:** Có thể nâng cấp thêm phương trình bậc hai ($ax^2 + bx + c = 0$), lưu lịch sử bài toán bằng `TinyDB`, hoặc thêm đọc kết quả bằng giọng nói (`TextToSpeech`).

---

## Phần 6: Đưa lên GitHub bằng Tool Push & Commit

Thư mục dự án đã kèm sẵn script **`push_github.ps1`** giúp tự động hóa việc `git init`, gắn remote, `git add`, `git commit`, và `git push`.

### Cách chạy tool trên Windows PowerShell
1. Tạo một repository trống trên GitHub (ví dụ `https://github.com/<username>/mit-app-inventor-btvn.git`).
2. Mở PowerShell tại thư mục dự án và chạy:
   ```powershell
   .\push_github.ps1
   ```
3. Làm theo hướng dẫn trên màn hình:
   - Nhập URL repo GitHub (nếu chạy lần đầu).
   - Nhập nội dung commit (ví dụ: `Hoan thanh bai tap MIT App Inventor 3 man hinh`).
   - Script sẽ tự động add toàn bộ file (báo cáo, file `.aia`, file `.apk` nếu bạn copy vào thư mục) và push lên nhánh `main`.
