# Giải quyết sự cố chất lượng và tìm nguyên nhân gốc bằng quy trình CAPA 8D

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Kho độc lập:** `vbc-official/mfg-capa-8d-root-cause-analysis` | **Giấy phép:** MIT

Áp dụng phương pháp 8 bước (8D - Eight Disciplines) kết hợp công cụ 5-Why, biểu đồ xương cá Ishikawa để khoanh vùng sự cố, tìm nguyên nhân gốc rễ và triển khai hành động khắc phục phòng ngừa (CAPA) triệt để.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Giải quyết sự cố chất lượng và tìm nguyên nhân gốc bằng quy trình CAPA 8D** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Phát sinh khiếu nại nghiêm trọng từ khách hàng, trả hàng lô lớn hoặc lỗi lặp đi lặp lại tại xưởng dù đã sửa nhiều lần.
- Đội ngũ kỹ thuật và chất lượng cần một báo cáo giải trình chuyên nghiệp, logic (8D Report) gửi khách hàng hoặc đánh giá viên ISO.
- Cần phân biệt rõ giữa sửa lỗi tạm thời (Correction) và hành động khắc phục nguyên nhân gốc (Corrective Action) để lỗi không tái diễn.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mfg-capa-8d-root-cause-analysis` để thực hiện: Giải quyết sự cố chất lượng và tìm nguyên nhân gốc bằng quy trình CAPA 8D."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Giải quyết sự cố chất lượng và tìm nguyên nhân gốc bằng quy trình CAPA 8D."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Giải quyết sự cố chất lượng và tìm nguyên nhân gốc bằng quy trình CAPA 8D."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Phương pháp luận 8D (Eight Disciplines Problem Solving) chuẩn công nghiệp ô tô IATF 16949 và điện tử.
- Tiêu chuẩn ISO 9001:2015 điều khoản 10.2 (Sự không phù hợp và hành động khắc phục) và 6.1 (Hành động giải quyết rủi ro).
- Các công cụ chất lượng cốt lõi: 5W2H, Biểu đồ xương cá (Fishbone/Ishikawa - 5M1E), Phân tích 5-Why và Poka-Yoke (chống sai lỗi).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin sự cố và mẫu lỗi** | Mô tả chi tiết lỗi theo 5W2H (Ai, Cái gì, Ở đâu, Khi nào, Bao nhiêu), hình ảnh/mẫu vật thực tế và số lô bị ảnh hưởng. |
| **Dữ liệu lịch sử sản xuất lô lỗi** | Nhật ký máy, thông số vận hành, lô nguyên vật liệu đầu vào, ca làm việc và người thao tác liên quan đến lô lỗi. |
| **Tài liệu quy trình hiện hành** | SOP hướng dẫn công việc, kế hoạch kiểm soát (Control Plan) và FMEA của công đoạn xảy ra sự cố. |
| **Thành phần nhóm xử lý sự cố** | Danh sách nhân sự liên phòng ban (QC, Sản xuất, Kỹ thuật, Bảo trì, Mua hàng) tham gia giải quyết. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin sự cố và mẫu lỗi": "<Mô tả chi tiết lỗi theo 5W2H (Ai, Cái gì, Ở đâu,>",
  "Dữ liệu lịch sử sản xuất lô lỗi": "<Nhật ký máy, thông số vận hành, lô nguyên vật li>",
  "Tài liệu quy trình hiện hành": "<SOP hướng dẫn công việc, kế hoạch kiểm soát (Con>",
  "Thành phần nhóm xử lý sự cố": "<Danh sách nhân sự liên phòng ban (QC, Sản xuất, >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: D1 & D2: Thành lập nhóm đa chức năng và mô tả chính xác vấn đề
  - Chỉ định trưởng nhóm (Champion/Leader) và thành viên từ các bộ phận liên quan có chuyên môn trực tiếp về công đoạn lỗi.
  - Mô tả vấn đề bằng dữ liệu định lượng theo 5W2H và kỹ thuật Is / Is Not (Lỗi xảy ra ở mã nào, máy nào, ca nào và KHÔNG xảy ra ở đâu).

### Bước 2: D3: Triển khai hành động ngăn chặn tạm thời (Containment Action)
  - Khoanh vùng và sàng lọc 100% hàng tồn kho thành phẩm, hàng dở dang trên chuyền, hàng đang vận chuyển và nguyên vật liệu liên quan để bảo vệ khách hàng ngay lập tức.
  - Kiểm tra xác nhận hiệu quả của biện pháp ngăn chặn (Verify Containment) và ghi rõ số lượng hàng đạt/lỗi đã lọc ra.

### Bước 3: D4: Phân tích và xác minh nguyên nhân gốc rễ (Root Cause Analysis)
  - Dùng biểu đồ xương cá (5M1E: Man, Machine, Material, Method, Measurement, Environment) liệt kê mọi nguyên nhân tiềm ẩn.
  - Thực hiện 5-Why trên hai nhánh: Tại sao lỗi xảy ra (Occurrence) và Tại sao hệ thống kiểm tra không phát hiện ra (Escape), sau đó tái hiện hoặc kiểm chứng thực tế để khẳng định nguyên nhân gốc.

### Bước 4: D5 & D6: Lựa chọn, triển khai và kiểm chứng hành động khắc phục (PCA)
  - Đề xuất hành động khắc phục vĩnh viễn nhắm thẳng vào nguyên nhân gốc (ưu tiên giải pháp kỹ thuật chống sai lỗi Poka-Yoke thay vì chỉ nhắc nhở nhân viên).
  - Triển khai thực tế, theo dõi số liệu chất lượng sau cải tiến qua ít nhất 3 lô sản xuất liên tiếp để xác nhận lỗi không còn xuất hiện và gỡ bỏ biện pháp sàng lọc D3.

### Bước 5: D7 & D8: Phòng ngừa tái diễn hệ thống và ghi nhận đóng hồ sơ
  - Cập nhật SOP, Control Plan, FMEA và nhân rộng giải pháp sang các máy/chuyền/sản phẩm tương tự khác (Horizontal Deployment).
  - Tổng kết bài học kinh nghiệm, khen thưởng nhóm thực hiện và chính thức đóng hồ sơ 8D.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 3 câu hỏi 5-Why: Phải đi qua đủ 2 luồng (1) Nguyên nhân tạo ra lỗi và (2) Nguyên nhân để lọt lỗi qua khâu QC.
- Thang ưu tiên giải pháp CAPA: Loại bỏ hoàn toàn quy trình gây lỗi > Chống sai lỗi tự động (Poka-Yoke) > Cảnh báo/cảm biến > Sửa đổi SOP & Đào tạo lại (yếu nhất).
- Mốc thời gian chuẩn phản hồi 8D cho khách hàng: D1-D3 trong vòng 24-48 giờ; D4-D5 trong 7 ngày; D6-D8 đóng hoàn chỉnh trong 14-30 ngày.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Kết luận nguyên nhân gốc là 'do công nhân bất cẩn' và chỉ đưa ra giải pháp 'nhắc nhở, đào tạo lại', khiến lỗi chắc chắn lặp lại.
- [!] Nhầm lẫn hành động ngăn chặn tạm thời (lọc hàng, sửa hàng) là hành động khắc phục gốc rễ.
- [!] Không kiểm tra lại xem hành động khắc phục mới có tạo ra rủi ro phụ nào khác cho công đoạn kế tiếp hay không.

### Checklist đầu ra bắt buộc
- [ ] Báo cáo CAPA 8D hoàn chỉnh từ D1 đến D8 có chữ ký phê duyệt của các trưởng bộ phận liên quan.
- [ ] Biểu đồ Xương cá (5M1E) và chuỗi phân tích 5-Why cho cả nguyên nhân phát sinh (Occurrence) và nguyên nhân lọt lỗi (Escape).
- [ ] Bằng chứng sàng lọc hàng tồn (D3) và dữ liệu xác minh hiệu quả sau cải tiến (D6).
- [ ] Danh mục tài liệu đã cập nhật (SOP, FMEA, Control Plan) và kế hoạch nhân rộng sang chuyền khác (D7).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mfg-capa-8d-root-cause-analysis.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mfg-capa-8d-root-cause-analysis` (Windows) hoặc `~/.gemini/config/plugins/mfg-capa-8d-root-cause-analysis` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mfg-capa-8d-root-cause-analysis/` vào `.agents/skills/mfg-capa-8d-root-cause-analysis` hoặc `.claude/skills/mfg-capa-8d-root-cause-analysis`.

### Cấu trúc tệp trong Repository
```text
mfg-capa-8d-root-cause-analysis/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mfg-capa-8d-root-cause-analysis/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
