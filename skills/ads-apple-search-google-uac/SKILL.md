---
name: ads-apple-search-google-uac
description: >-
  Kích hoạt khi: Doanh nghiệp phát hành ứng dụng di động (Fintech, Edtech, E-commerce App, Game, Tiện ích) cần tăng trưởng người dùng mới chất lượng trên iOS và Android. Hướng dẫn thiết lập và tối ưu chiến dịch quảng cáo ứng dụng di động trên Apple Search Ads (ASA) và Google App Campaigns (UAC/AC) theo phễu từ lượt cài đặt (CPI) đến sự kiện trong ứng dụng (CPA/ROAS). Đầu ra: Sơ đồ cấu trúc 4 chiến dịch Apple Search Ads (Brand, Category, Competitor, Discovery + Negative List).
---

# Tối ưu Apple Search Ads và Google App Campaigns tăng cài đặt

> **Nhóm chuyên môn:** Quảng cáo Trả phí Đa kênh (Paid Ads & Growth) | **Repository:** `vbc-official/ads-apple-search-google-uac`

## 1. Khi nào kích hoạt
- Doanh nghiệp phát hành ứng dụng di động (Fintech, Edtech, E-commerce App, Game, Tiện ích) cần tăng trưởng người dùng mới chất lượng trên iOS và Android.
- Chi phí mỗi lượt cài đặt (CPI) rẻ nhưng tỷ lệ người dùng đăng ký tài khoản hoặc nạp tiền/mua hàng (In-App Event) rất thấp.
- Cần xử lý vấn đề đo lường phân mảnh trên iOS do chính sách ATT (App Tracking Transparency) và SKAdNetwork.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Cấu trúc Apple Search Ads (ASA) Advanced: Brand, Category, Competitor và Discovery Campaigns (kèm Search Match).
- Cơ chế Google App Campaigns (AC for Installs vs AC for Engagement): tối ưu hóa tự động dựa trên Firebase SDK / MMP (AppsFlyer, Adjust, Singular).
- Khung đo lường quyền riêng tư Apple SKAdNetwork (SKAN 4.0) và Conversion Value Schema cho iOS.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin App & Nền tảng** | App Store ID (iOS), Google Play Package Name (Android) và danh mục ứng dụng. |
| **Hệ thống đo lường (MMP / SDK)** | Firebase, AppsFlyer hoặc Adjust; danh sách sự kiện chuẩn (install, sign_up, tutorial_complete, purchase). |
| **Ngân sách & Mục tiêu CPI/CPA** | Ngân sách tháng cho iOS và Android; mức CPI tối đa và Cost per First Purchase / Day-7 ROAS mục tiêu. |
| **Tài sản Store & Creative** | App Store Screenshots, Custom Product Pages (CPP), video dọc/ngang và ảnh HTML5 cho Google UAC. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Kiểm tra tích hợp SDK/MMP và SKAdNetwork trước khi chạy Ads
  - Đảm bảo sự kiện `first_open` và các In-App Events (đăng ký, mua hàng) từ Firebase/MMP đã đồng bộ hai chiều với Google Ads và Apple Search Ads.
  - Thiết lập SKAdNetwork Conversion Values trên iOS để ghi nhận đúng hành vi tạo doanh thu trong 24-72 giờ đầu sau cài đặt.

### Bước 2: Cấu trúc Apple Search Ads (ASA) theo 4 nhóm chiến dịch chuẩn
  - Brand Campaign (Exact Match tên App): bảo vệ từ khóa thương hiệu. Category Campaign (Exact Match từ khóa tính năng chính): ăn nhu cầu trực tiếp.
  - Competitor Campaign (Exact Match tên đối thủ) và Discovery Campaign (Broad Match + Search Match ON, nhớ thêm Exact Match từ 3 nhóm trên vào Negative Keywords của Discovery).

### Bước 3: Thiết lập Google App Campaigns (UAC) tối ưu theo In-App Actions
  - Giai đoạn đầu (0-2 tuần): chạy chiến dịch App Installs (tCPI) để thu thập đủ dữ liệu; khi đã có >= 10 sự kiện chuyển đổi/ngày, chuyển sang chiến dịch tối ưu In-App Actions (tCPA) hoặc tROAS.
  - Nạp tối đa số lượng tài sản cho mỗi Ad Group (tối đa 5 Headlines, 5 Descriptions, 20 Images, 20 Videos đa tỷ lệ 16:9, 1:1, 9:16).

### Bước 4: Tối ưu Custom Product Pages (CPP) và ASO đồng bộ
  - Trên ASA, tạo Custom Product Pages trên App Store Connect khớp từng nhóm từ khóa (ví dụ nhóm từ khóa 'Vay tiêu dùng' hiện bộ ảnh màn hình về lãi suất, nhóm 'Thanh toán hóa đơn' hiện bộ ảnh tiện ích).
  - Theo dõi chỉ số Tap-Through Rate (TTR) và Conversion Rate (CR) trên trang Store để cải thiện icon và 3 ảnh screenshot đầu tiên.

### Bước 5: Đánh giá Cohort Retention và Payback theo kênh
  - Kiểm tra chất lượng user từ ASA vs Google UAC qua chỉ số Day-1 / Day-7 Retention Rate và tỷ lệ gỡ cài đặt (Uninstall Rate).
  - Cắt các nhóm từ khóa ASA hoặc Ad Group Google UAC có CPI rẻ nhưng Day-7 Retention < 5% và không phát sinh doanh thu.

## 5. Công thức & Quy tắc kiểm soát
- eCPI (Effective Cost Per Install) = Tổng chi phí Ads / Tổng lượt cài đặt (bao gồm Organic Lift nếu đo Blended).
- Quy tắc cấu trúc ASA bắt buộc: Phủ định toàn bộ Exact Keywords của Brand/Category/Competitor bên trong chiến dịch Discovery để tránh tự cạnh tranh.
- Ngân sách tối thiểu Google UAC tCPA: >= 10x-15x Target CPA/ngày để máy học hội tụ ổn định.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Chạy Google UAC chỉ tối ưu Install (tCPI) mà không chuyển sang tối ưu In-App Action, mang về toàn user cài xong xóa hoặc từ tệp click rác.
- [!] Bật Search Match trên ASA nhưng không thêm Negative Keywords, khiến quảng cáo hiển thị sang các từ khóa không liên quan và ngốn ngân sách.
- [!] Bỏ qua Custom Product Pages (CPP) trên App Store dù đây là đòn bẩy mạnh nhất tăng Conversion Rate của Apple Search Ads.

### Checklist đầu ra bắt buộc
- [ ] Sơ đồ cấu trúc 4 chiến dịch Apple Search Ads (Brand, Category, Competitor, Discovery + Negative List).
- [ ] Kế hoạch triển khai Google App Campaigns (tCPI -> tCPA/tROAS) kèm bộ Asset Pack đa định dạng.
- [ ] Bảng ánh xạ sự kiện MMP/Firebase và SKAdNetwork Conversion Value.
- [ ] Báo cáo theo dõi phễu App: Impressions -> TTR -> CR -> CPI -> Cost/Registration -> Cost/Purchase -> D7 Retention.
