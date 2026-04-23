UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

-- Đề xuất 2 giải pháp:
-- 1. Hard Delete: Sử dụng lệnh DELETE FROM ORDERS WHERE Status = 'Canceled'; để xóa vĩnh viễn dữ liệu khỏi cơ sở dữ liệu.
-- 2. Soft Delete: Sử dụng lệnh UPDATE như trên để đổi giá trị cột IsDeleted thành 1 (đánh dấu là đã xóa) đối với các đơn hàng bị hủy.
--
-- Bảng so sánh ưu/nhược điểm:
-- | Tiêu chí                 | Giải pháp 1 (Hard Delete)           | Giải pháp 2 (Soft Delete)                   |
-- |--------------------------|-------------------------------------|---------------------------------------------|
-- | Giải phóng ổ cứng        | Tối ưu (Dữ liệu rác bị xóa sạch)    | Không giải phóng (Dữ liệu vẫn nằm trên đĩa) |
-- | Tốc độ truy vấn          | Nhanh hơn (Do kích thước bảng giảm) | Nhanh hơn (Lọc bỏ qua các dòng IsDeleted=1) |
-- | Tính toàn vẹn kiểm toán  | Rủi ro cao (Mất vĩnh viễn lịch sử)  | Đảm bảo tuyệt đối (Dữ liệu vẫn còn nguyên)  |
--
-- Chốt giải pháp triển khai: 
-- Với vai trò Kỹ sư trưởng, giải pháp bắt buộc phải chọn là Soft Delete (Giải pháp 2). 
-- Trong các hệ thống liên quan đến tài chính và đơn hàng, việc giữ lại lịch sử để phòng Kế toán đối soát cuối năm là ưu tiên tối thượng không thể vi phạm. Việc chạy câu lệnh UPDATE ở trên sẽ đánh dấu "ẩn" các đơn hàng này đi. Sau đó, các truy vấn thông thường của hệ thống bán hàng chỉ cần thêm điều kiện WHERE IsDeleted = 0 là sẽ không còn bị vướng các đơn hàng hủy nữa.