# Webest AI Live Chat & Order Bot (`webest.asia`)

Giải pháp **Live Chat AI bán hàng & CSKH tự động** cài đặt độc lập trên VPS riêng của doanh nghiệp (**Self-Hosted 100%** — dữ liệu thuộc về bạn, chi phí AI tối ưu theo mô hình BYOK).

## Tính Năng Nổi Bật
- **Tự động học dữ liệu từ Website:** Crawl Sitemap/URL, chính sách bảo hành, FAQ và danh mục sản phẩm chuẩn giá.
- **Tư vấn & Chốt đơn ngay trong khung chat:** Hiển thị thẻ sản phẩm, form đặt hàng nhanh, tự động lưu đơn tại PostgreSQL và đồng bộ sang Website chính (WooCommerce / Webhook).
- **Đọc hình ảnh (Multimodal Vision):** Khách chụp ảnh sản phẩm, tem bảo hành hoặc hóa đơn — AI tự nhận diện và phản hồi tức thì.
- **Live Inbox (Human Handover):** Nhân viên tiếp nhận hội thoại trực tiếp bất kỳ lúc nào tại `/admin`.
- **Siêu nhẹ & An toàn:** Chat Widget `< 15KB` gzipped (Shadow DOM), không ảnh hưởng tốc độ tải trang (LCP).

---

## Cài Đặt Nhanh Trong 3 Phút (Docker)

### 1. Clone bộ cài đặt về VPS
```bash
git clone https://github.com/Webest-group/webest-ai-livechat-deploy.git webest-livechat
cd webest-livechat
```

### 2. Cấu hình `.env`
```bash
cp .env.example .env
# Tạo APP_SECRET ngẫu nhiên:
openssl rand -hex 32
```
Mở `.env` và điền `CHAT_DOMAIN`, `LICENSE_KEY`, `APP_SECRET`, `POSTGRES_PASSWORD`.

### 3. Khởi chạy hệ thống
```bash
docker compose up -d
```
Truy cập `https://<CHAT_DOMAIN>/admin/` để chạy **Setup Wizard 4 bước** (Tạo Admin → Thương hiệu → AI API Key → Crawl Website) và nhúng 1 dòng script vào website của bạn:
```html
<script src="https://<CHAT_DOMAIN>/widget.js" defer></script>
```

---

## Liên Hệ Mua License Key Kích Hoạt

Để nhận **License Key** kích hoạt bản quyền sử dụng trên tên miền & VPS riêng của bạn, vui lòng liên hệ:
- **Website:** [https://webest.asia](https://webest.asia)
- **Email hỗ trợ & cấp key:** `contact@webest.asia`
