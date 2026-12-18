# Đáp ứng cơ chế điều chỉnh biên giới carbon EU CBAM và chống phá rừng EUDR

> **Nhóm chuyên môn:** Xuất Nhập Khẩu, Hải quan & Logistics | **Kho độc lập:** `vbc-official/xnk-eu-cbam-eudr-compliance` | **Giấy phép:** MIT

Hướng dẫn doanh nghiệp xuất khẩu sang Liên minh Châu Âu (EU) chuẩn bị dữ liệu phát thải khí nhà kính (Embedded Emissions) theo cơ chế CBAM và hồ sơ truy xuất nguồn gốc tọa độ địa lý (Geolocation) theo quy định EUDR.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Đáp ứng cơ chế điều chỉnh biên giới carbon EU CBAM và chống phá rừng EUDR** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi xuất khẩu sang EU các nhóm hàng chịu điều chỉnh của CBAM: Sắt thép, Nhôm, Xi măng, Phân bón, Điện, Hydro (và các sản phẩm hạ nguồn liên quan).
- Khi xuất khẩu sang EU các nhóm hàng thuộc phạm vi EUDR: Gỗ và sản phẩm gỗ, Cao su, Cà phê, Ca cao, Dầu cọ, Đậu nành, Gia súc.
- Khi nhà nhập khẩu EU gửi biểu mẫu yêu cầu cung cấp dữ liệu phát thải CBAM hoặc tọa độ vùng trồng EUDR.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `xnk-eu-cbam-eudr-compliance` để thực hiện: Đáp ứng cơ chế điều chỉnh biên giới carbon EU CBAM và chống phá rừng EUDR."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Đáp ứng cơ chế điều chỉnh biên giới carbon EU CBAM và chống phá rừng EUDR."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Đáp ứng cơ chế điều chỉnh biên giới carbon EU CBAM và chống phá rừng EUDR."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Quy định (EU) 2023/956 về Cơ chế điều chỉnh biên giới carbon (CBAM) - Giai đoạn chuyển tiếp báo cáo 2023-2025 và giai đoạn thu phí tài chính từ 01/01/2026.
- Quy định (EU) 2023/1115 về Chống phá rừng và suy thoái rừng (EUDR) - mốc thời gian không phá rừng sau ngày 31/12/2020.
- Thông tư hướng dẫn kiểm kê khí nhà kính và truy xuất nguồn gốc của Việt Nam.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mã CN / Mã HS 6-8 số xuất sang EU** | Để đối chiếu xem sản phẩm có nằm trong Phụ lục I của CBAM hoặc Phụ lục I của EUDR không. |
| **Dữ liệu sản xuất & năng lượng (nếu là CBAM)** | Lượng điện tiêu thụ, nhiên liệu đốt (than, dầu, gas), nguyên liệu tiền chất đầu vào và sản lượng sản xuất. |
| **Dữ liệu vùng trồng & chuỗi cung ứng (nếu là EUDR)** | Tọa độ đa giác (Polygon) hoặc tọa độ điểm (Point) của lô đất trồng nguyên liệu, ngày thu hoạch và bằng chứng sử dụng đất hợp pháp. |
| **Thông tin nhà nhập khẩu tại EU** | Mã số EORI, tên pháp nhân EU và kỳ báo cáo (Quý/Năm) để đồng bộ định dạng file nộp lên hệ thống EU. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Mã CN / Mã HS 6-8 số xuất sang EU": "<Để đối chiếu xem sản phẩm có nằm trong Phụ lục I>",
  "Dữ liệu sản xuất & năng lượng (nếu là CBAM)": "<Lượng điện tiêu thụ, nhiên liệu đốt (than, dầu, >",
  "Dữ liệu vùng trồng & chuỗi cung ứng (nếu là EUDR)": "<Tọa độ đa giác (Polygon) hoặc tọa độ điểm (Point>",
  "Thông tin nhà nhập khẩu tại EU": "<Mã số EORI, tên pháp nhân EU và kỳ báo cáo (Quý/>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác định phạm vi áp dụng (CBAM hay EUDR) theo mã HS/CN
  - Kiểm tra mã HS xuất khẩu đối chiếu với danh mục hàng hóa thuộc CBAM (nhóm sắt thép chương 72-73, nhôm chương 76, phân bón chương 31...) và EUDR (gỗ chương 44/94, cao su chương 40, cà phê 0901...).
  - Xác định nghĩa vụ áp dụng theo lộ trình thời gian (giai đoạn báo cáo chuyển tiếp hay giai đoạn bắt buộc thu phí/nộp DDS).

### Bước 2: Thu thập và tính toán phát thải CBAM (nếu thuộc CBAM)
  - Tính phát thải trực tiếp (Scope 1 - từ quá trình sản xuất/đốt nhiên liệu) và phát thải gián tiếp (Scope 2 - từ điện tiêu thụ) theo mẫu CBAM Communication Template của Ủy ban Châu Âu.
  - Thu thập số liệu phát thải của nguyên liệu tiền chất (Precursors) từ nhà cung cấp đầu vào.

### Bước 3: Lập hồ sơ truy xuất nguồn gốc EUDR (nếu thuộc EUDR)
  - Thu thập tọa độ địa lý (Geolocation - định dạng GeoJSON hoặc Lat/Long) của tất cả các lô đất tạo ra nguyên liệu cho lô hàng xuất khẩu (với lô đất > 4 hecta bắt buộc phải có Polygon).
  - Chứng minh lô đất không bị phá rừng hoặc suy thoái rừng sau ngày 31/12/2020 và tuân thủ pháp luật đất đai/lao động tại Việt Nam.

### Bước 4: Phối hợp với Nhà nhập khẩu EU nộp báo cáo / Tuyên bố thẩm định (DDS)
  - Gửi bộ dữ liệu CBAM cho nhà nhập khẩu EU hàng quý (và chuẩn bị kiểm toán bên thứ 3 cho giai đoạn thu phí từ 2026).
  - Cung cấp mã tham chiếu Due Diligence Statement (DDS) và số liệu truy xuất cho đối tác EU trước khi thông quan tại cảng EU.

### Bước 5: Lưu trữ hồ sơ kiểm toán và cải tiến chuỗi cung ứng xanh
  - Lưu trữ toàn bộ hồ sơ năng lượng, hóa đơn điện, tọa độ vùng trồng và kết quả thẩm định tối thiểu 5 năm.
  - Xây dựng lộ trình giảm phát thải tại nhà máy và số hóa vùng trồng để duy trì lợi thế cạnh tranh tại thị trường EU.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Mốc thời gian cắt giảm phá rừng (Cut-off date) của EUDR là ngày 31/12/2020: Mọi sản phẩm từ đất bị phá rừng sau ngày này đều bị cấm nhập vào EU.
- Công thức CBAM: Cường độ phát thải riêng (SEE) = Tổng phát thải gắn kết (Scope 1 + Scope 2 + Tiền chất) / Tổng sản lượng sản xuất.
- Nếu không cung cấp được dữ liệu thực tế cho CBAM, nhà nhập khẩu EU sẽ bị áp giá trị mặc định (Default Values) ở mức rất cao, làm mất sức cạnh tranh của hàng Việt Nam.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Thu mua nguyên liệu (gỗ, cà phê, cao su) trôi nổi qua nhiều thương lái mà không ghi nhận tọa độ vùng trồng, dẫn đến không thể xuất khẩu vào EU.
- [!] Nhầm lẫn giữa kiểm kê khí nhà kính cấp độ toàn công ty (ISO 14064) với tính phát thải gắn kết trên từng tấn sản phẩm (Embedded Emissions) theo yêu cầu của CBAM.
- [!] Chờ đến khi hàng cập cảng EU mới thu thập dữ liệu khiến hàng bị giữ tại cửa khẩu.

### Checklist đầu ra bắt buộc
- [ ] Bảng sàng lọc mã HS thuộc phạm vi điều chỉnh của CBAM / EUDR.
- [ ] Checklist dữ liệu năng lượng, nguyên liệu tiền chất cần thu thập cho báo cáo CBAM.
- [ ] Checklist hồ sơ truy xuất nguồn gốc tọa độ địa lý (Geolocation) và tính hợp pháp đất đai theo EUDR.
- [ ] Kế hoạch làm việc với nhà cung cấp đầu vào và đơn vị thẩm định độc lập.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/xnk-eu-cbam-eudr-compliance.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\xnk-eu-cbam-eudr-compliance` (Windows) hoặc `~/.gemini/config/plugins/xnk-eu-cbam-eudr-compliance` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/xnk-eu-cbam-eudr-compliance/` vào `.agents/skills/xnk-eu-cbam-eudr-compliance` hoặc `.claude/skills/xnk-eu-cbam-eudr-compliance`.

### Cấu trúc tệp trong Repository
```text
xnk-eu-cbam-eudr-compliance/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/xnk-eu-cbam-eudr-compliance/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
