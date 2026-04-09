-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 05, 2025 lúc 09:24 PM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `website`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chatbox_messages`
--

CREATE TABLE `chatbox_messages` (
  `id` int(11) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `message` text NOT NULL,
  `response_text` longtext DEFAULT NULL,
  `status` enum('pending','responded','closed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `responded_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `discount_codes`
--

CREATE TABLE `discount_codes` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `discount_type` enum('percentage','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `min_order_value` decimal(10,2) DEFAULT 0.00,
  `max_discount` decimal(10,2) DEFAULT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `used_count` int(11) DEFAULT 0,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `discount_codes`
--

INSERT INTO `discount_codes` (`id`, `code`, `description`, `discount_type`, `discount_value`, `min_order_value`, `max_discount`, `start_date`, `end_date`, `usage_limit`, `used_count`, `status`, `created_at`) VALUES
(1, 'GIAMGIA2025', 'giamgia', 'percentage', 10.00, 0.00, 0.00, '2025-11-01 01:05:00', '2025-12-07 01:05:00', 100, 0, 1, '2025-11-10 18:10:56'),
(3, 'GIAMGIA', 'giamgia', 'percentage', 10.00, 0.00, 0.00, '2025-11-01 01:05:00', '2025-12-07 01:05:00', 100, 0, 1, '2025-11-10 18:11:47'),
(5, 'KHUYENMAI2025', 'giamgia', 'percentage', 10.00, 0.00, 0.00, '2025-11-01 01:05:00', '2025-12-07 01:05:00', 100, 0, 1, '2025-11-10 18:12:02'),
(7, 'GIAMGIACUCSAU', 'giamgia ok', 'percentage', 10.00, 0.00, 0.00, '2025-11-01 01:05:00', '2025-12-07 01:05:00', 100, 0, 1, '2025-11-10 18:12:23'),
(9, 'KHACH2025', 'KHACH2025', 'percentage', 10.00, 0.00, 0.00, '2025-11-01 01:05:00', '2025-12-07 01:05:00', 100, 0, 1, '2025-11-10 18:12:48'),
(11, 'KHACH202526', 'KHACH2025', 'percentage', 10.00, 0.00, 0.00, '2025-11-01 01:05:00', '2025-12-07 01:05:00', 100, 0, 1, '2025-11-10 18:14:03'),
(13, 'GIASIUUUU', 'ok', 'percentage', 20.00, 0.00, 99999999.99, '2025-11-01 01:16:00', '2025-12-13 01:16:00', 100, 0, 1, '2025-11-10 18:16:45'),
(15, 'SUMMER2025', 'ok', 'percentage', 10.00, 0.00, 0.00, '2025-11-01 01:19:00', '2025-12-28 01:19:00', 100, 0, 1, '2025-11-10 18:19:31');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `content` text NOT NULL,
  `status` enum('pending','completed') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ncc_sanpham`
--

CREATE TABLE `ncc_sanpham` (
  `id` int(11) NOT NULL,
  `ten_ncc` varchar(255) NOT NULL,
  `dia_chi` varchar(500) DEFAULT NULL,
  `dien_thoai` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `han_hop_dong` date DEFAULT NULL,
  `trang_thai` tinyint(1) DEFAULT 1,
  `ngay_tao` timestamp NOT NULL DEFAULT current_timestamp(),
  `ngay_cap_nhat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `ncc_sanpham`
--

INSERT INTO `ncc_sanpham` (`id`, `ten_ncc`, `dia_chi`, `dien_thoai`, `email`, `han_hop_dong`, `trang_thai`, `ngay_tao`, `ngay_cap_nhat`) VALUES
(1, 'Long Châu', '165 Cầu Giấy Hà nội', '123456789', 'xmeo2612x@gmail.com', '2025-12-28', 1, '2025-12-04 21:26:17', '2025-12-04 21:26:17');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `news`
--

INSERT INTO `news` (`id`, `title`, `content`, `image`, `created_at`) VALUES
(1, '\'Nhẹ nhàng mà sống\'', 'Từng là con nghiện để tìm lối thoát hiện thực, Yung Pueblo - tác giả cuốn \"Nhẹ nhàng mà sống\" - nhận ra yêu bản thân là cách để cứu chính mình.\r\n\r\nTác phẩm mở đầu bằng đêm hè năm 2011 khi Diego Perez (tên thật của tác giả) nằm trên sàn nhà, nước mắt tuôn trào vì sợ cơn nghiện sắp tước đi mạng sống. Ở tuổi 23, Perez chợt nhận ra đã phí hoài tuổi trẻ, tiềm năng và sự hy sinh của gia đình. Lần đầu anh hiểu thuốc phiện không giúp quên đi nỗi buồn, chỉ khiến con người tạm quên đau khổ như một cách trốn chạy thực tại. Từ giây phút ấy, Perez quyết tâm thay đổi cuộc đời.\r\n\r\nSau nhiều năm học cách yêu bản thân, Diego Perez bước ra khỏi vùng tối, biến trải nghiệm cá nhân thành câu chuyện truyền động lực. Năm 2022, anh xuất bản quyển Lighter (Nhẹ nhàng mà sống), kể lại hành trình vượt qua giai đoạn đầy tăm tối. Tác giả dùng bút danh Yung Pueblo với ý nghĩa \"những người trẻ tuổi\", cũng dùng nó khi viết nhiều tác phẩm khác.\r\nBản Việt mang tên \"Nhẹ nhàng mà sống\" do dịch giả Lâm Đặng Cam Thảo chuyển ngữ. Nhà xuất bản Dân Trí liên kết First News phát hành tháng 10. Ảnh: First News\r\n\r\nQua từng chương, sách giúp người đọc nhận ra những sai lầm trong việc yêu bản thân, hiểu đúng giá trị của việc chữa lành. Theo Yung Pueblo, những chuyến nghỉ mát hay quà tự mua cũng là hình thức yêu chính mình, nhưng tránh nhầm lẫn với chủ nghĩa vật chất. Thay vì tự huyễn hoặc bằng niềm vui sáo rỗng, tác giả cho rằng mỗi cá nhân cần nuôi dưỡng \"sự trung thực tuyệt đối, khả năng xây dựng thói quen tích cực và thái độ chấp nhận bản thân vô điều kiện\".\r\n\r\n\"Yêu bản thân là không còn nhìn nhận bản thân kém cỏi hơn người khác, đồng thời vẫn giữ được sự khiêm nhường để không thấy mình vượt trội hơn bất cứ ai. Lợi ích lớn nhất của việc yêu bản thân đến từ những tương tác tích cực giữa bạn với chính mình. Yêu bản thân không chỉ là một kiểu tư duy mà còn là một chuỗi hành động\", trích nhận định của tác giả.\r\n\r\nNhưng yêu chính mình vẫn chưa đủ, con người cần đối diện quá khứ để tìm ra gốc rễ khổ đau. Yung Pueblo cũng khuyên độc giả học cách buông bỏ gánh nặng hoặc thói quen không tốt, nhìn đời bằng đôi mắt của hiện tại. Trên con đường tìm kiếm sự bình yên, anh cho biết cuộc sống bước sang trang mới nhờ thiền định. Tuy nhiên, tác giả nhấn mạnh không có công thức chữa lành chung cho tất cả, mỗi người cần tìm một hướng đúng đắn cho riêng mình.\r\nCuối cùng, Yung Pueblo kết luận nếu càng có nhiều người được chữa lành, quyết định của con người càng trắc ẩn hơn. Nhờ đó, thế giới chan hòa tình yêu, mở ra một tương lai tươi sáng cho nhân loại. Trích lời giới thiệu của đơn vị xuất bản trong nước: \"Trong một thế giới cạnh tranh và áp lực như hiện nay, Nhẹ nhàng mà sống cho chúng ta thấy rằng, đôi khi sự nhẹ nhàng cũng là một loại sức mạnh\".\r\n\r\nSách lần lượt nhận 4,7/5 và 4/5 sao trên nền tảng Amazon và Goodreads. Nhiều độc giả quốc tế nhận xét văn phong hấp dẫn, gọi đây là tác phẩm giúp họ thay đổi cuộc đời. Một bạn đọc tại Mỹ bình luận: \"Yung Pueblo mang đến một thông điệp tích cực, đơn giản nhưng có sức chuyển hóa mạnh mẽ. Anh ấy viết bằng thứ ngôn ngữ giản dị nhưng truyền tải nhiều triết lý không thể chối cãi - ít nhất có một số điều trong đó khiến chúng ta suy ngẫm sâu sắc\".\r\n\r\nDiego Perez, 37 tuổi, là một thiền sư và tác giả người Mỹ gốc Ecuador. Theo Amazon, đến nay, anh bán hơn hai triệu quyển, với hơn 25 ngôn ngữ. Phần lớn tác phẩm tập trung vào sức mạnh chữa lành, xây dựng các mối quan hệ lành mạnh nhờ thấu hiểu bản thân. Quyển sách mới nhất của anh - How to Love Better - trở thành sách bán chạy trên bảng xếp hạng của New York Times, sau khi ra mắt ngày 11/3. Hiện tác giả sống cùng vợ tại bang Massachusetts, Mỹ.\r\n\r\nPhương Thảo', 'public/images/news/tải xuống.jpeg', '2025-11-06 18:34:14'),
(2, 'Gen Alpha và áp lực \'học cắm đầu cắm cổ\'', 'Jennifer B. Wallace gọi trẻ em là thế hệ \"học cắm đầu cắm cổ\", chịu nhiều kỳ vọng của người lớn, trong \"Gen Alpha và áp lực thành tích\".\r\n\r\nSách phát hành lần đầu năm 2023, tên gốc Never Enough, ra mắt độc giả Việt năm nay. Đây là kết quả nghiên cứu của tác giả Jennifer Breheny Wallace dựa vào cuộc phỏng vấn với các gia đình, nhà giáo dục và khảo sát gần 6.000 phụ huynh về căng thẳng học tập, rối loạn lo âu, trầm cảm của gen Alpha (thế hệ sinh từ năm 2010-2024).\r\nBìa \"Gen Alpha và áp lực thành tích\", sách do Lê Thanh Sơn dịch, 1980 medicals và NXB Công Thương liên kết ấn hành. Ảnh: 1980 medicals\r\n\r\nTrong sách, bà nhìn nhận lớp trẻ ngày nay là \"thế hệ học cắm đầu cắm cổ\", áp lực phải thể hiện bản thân, do xã hội ngày càng rộng lớn, thúc đẩy sự bất bình đẳng về thu nhập và thu hẹp cơ hội nghề nghiệp.\r\n\r\n\"Khi thế giới ngày càng trở nên cạnh tranh và chênh vênh hơn, các bậc phụ huynh tin rằng thành công thời thơ ấu - những điểm số, chiếc cúp, lý lịch - là con đường chắc chắn và an toàn nhất để có một cuộc sống trưởng thành hạnh phúc và ổn định\", sách nêu nhận định.\r\n\r\nHọc hành, thể thao và các hoạt động ngoại khóa ngày càng trở nên cạnh tranh, được người lớn dẫn dắt và mang tính đánh cược cao. Wallace chỉ ra \"những đứa trẻ này đang chạy theo một lộ trình đã được vạch sẵn mà không đủ thời gian nghỉ ngơi hay cơ hội để quyết định liệu đó có phải là cuộc đua mà chúng muốn tham gia hay không\". Kết quả, trẻ em tiếp nhận tư tưởng rằng giá trị của chúng phụ thuộc vào thành tích, điểm số GPA, số lượng người theo dõi trên mạng xã hội, thương hiệu trường đại học chứ không phải con người thật.\r\n\r\nNgoài ra, lớn lên trong một cộng đồng nhiều người thành công về mặt vật chất có thể làm tăng áp lực lên trẻ, khiến chúng cảm thấy cần phải có trách nhiệm duy trì vị thế của gia đình.\r\n\r\nSự căng thẳng trong học tập, cạnh tranh không lành mạnh dễ khiến trẻ mắc chứng rối loạn lo âu và trầm cảm. Sách đưa số liệu từ các cuộc khảo sát quốc gia tại Mỹ về thanh thiếu niên, cho thấy sự gia tăng về tỷ lệ mắc một số vấn đề sức khỏe tinh thần. Năm 2019, một phần ba số học sinh trung học và một nửa số nữ sinh được ghi nhận có cảm xúc buồn bã hoặc tuyệt vọng kéo dài. Tác phẩm nêu: \"Một học sinh ở New York nhớ lại đã bật khóc trong lớp 3 vì cô bé nghĩ rằng việc nhận điểm C trong bài kiểm tra toán làm hỏng cơ hội vào Harvard và sống một cuộc sống tốt đẹp\".\r\n\r\nVới câu hỏi làm sao để nuôi dưỡng sự xuất sắc mà không hủy hoại tinh thần con trẻ, tác giả gợi ý các giải pháp thực tiễn cho phụ huynh. Theo đó, cha mẹ cần chăm sóc sức khỏe thể chất và tinh thần của chính mình trước để trở thành nguồn lực cho con, \"không cần thiết phải trở thành hình mẫu hoàn hảo, con trẻ cần một người đủ tốt, yêu thương và dạy chúng yêu bản thân vô điều kiện, chấp nhận khuyết điểm của mình\".\r\n\r\nKhi trẻ đạt điểm kém, phụ huynh nên \"đặt điểm số xấu vào đúng góc nhìn\" bằng cách giải thích bản chất của chúng như một thước đo kiến thức của con ngày hôm đó. Điểm số xấu không quyết định con sẽ thể hiện tốt thế nào trong tương lai, giáo viên thích con nhiều hay ít hoặc cha mẹ coi trọng con như thế nào. Ngoài ra, cần cho trẻ làm việc nhà để có trách nhiệm hơn, dạy con cách nói cảm ơn không chỉ với người thân mà còn học được lòng tốt, sự đồng cảm với người lạ.\r\n\r\nSách đề xuất các giải pháp cho cơ sở giáo dục, giáo viên để giảm thiểu áp lực thành tích độc hại trong trường học. Đó là tổ chức hội thảo về sức khỏe, tinh thần và gắn kết giảng viên, nhân viên với học sinh để trẻ có \"ít nhất một người lớn ở trường mà các em cảm thấy mình có ý nghĩa với họ\", tìm cách khơi dậy tài năng tiềm ẩn từ những học sinh nhút nhát nhất.\r\n\r\nTác phẩm cung cấp nhiều dẫn chứng và giải pháp gần gũi với phụ huynh, giáo viên. Ned Johnson, tác giả cuốn The Self-Driven Child nhận xét: \"Tác giả mang đến một góc nhìn mới mẻ và dễ chịu, nhiều lời khuyên thực tế giúp các bậc cha mẹ nuôi dạy con cái, giúp con đạt được những điều quan trọng\". Amazon bình chọn Gen Alpha và áp lực thành tích là sách hay nhất năm, nằm trong danh sách bán chạy của New York Times.\r\nTác giả Jennifer Breheny Wallace. Ảnh: CNBC\r\n\r\nJennifer Breheny Wallace 53 tuổi, là tác giả, nhà báo, cộng tác tại The Wall Street Journal và The Washington Post. Bà tốt nghiệp đại học Harvard, đồng sáng lập phong trào Mattering về văn hóa coi trọng tại trường học, đồng thời là nghiên cứu viên tại Trung tâm Giao tiếp Phụ huynh và Thanh thiếu niên, bệnh viện Nhi Philadelphia.', 'public/images/news/690d078e65596.jpeg', '2025-11-06 20:39:42');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_code` varchar(50) NOT NULL,
  `total_amount` decimal(15,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `user_email` varchar(100) DEFAULT NULL,
  `receiver` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `trangthai` enum('chờ xét duyệt','đang giao hàng','đã thanh toán','đã hủy') DEFAULT 'chờ xét duyệt',
  `payment_method` varchar(50) DEFAULT 'Chưa thanh toán',
  `discount_code` varchar(50) DEFAULT NULL,
  `discount_amount` decimal(15,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_code`, `total_amount`, `created_at`, `user_email`, `receiver`, `phone`, `address`, `trangthai`, `payment_method`, `discount_code`, `discount_amount`) VALUES
(31, 0, 'HD1759311460', 27000000.00, '2025-10-01 16:37:40', 'vanntphpmailer@gmail.com', 'nguyenvan', '0985639084', 'hà nội', 'chờ xét duyệt', 'Chưa thanh toán', NULL, 0.00),
(32, 0, 'HD1759326771', 27000000.00, '2025-10-01 20:52:51', 'vanntphpmailer@gmail.com', 'nguyenvan', '0985639084', 'hà nội', 'đã thanh toán', 'Chưa thanh toán', NULL, 0.00),
;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `order_id` varchar(20) NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `sale_price` decimal(15,2) NOT NULL,
  `total` decimal(15,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `product_type` varchar(100) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `order_status` varchar(50) DEFAULT 'Chờ xử lý'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `quantity`, `price`, `sale_price`, `total`, `image`, `product_type`, `product_name`, `order_status`) VALUES
(35, '32', 'Iphone16', 1, 30000000.00, 27000000.00, 27000000.00, 'iphone17_1.png', '', 'Iphone 16 ', 'Chờ xử lý'),
(36, '33', '003', 1, 0.00, 0.00, 0.00, '4', '', 'đt', 'Chờ xử lý'),
(37, '34', 'Iphone15', 1, 25000000.00, 23750000.00, 23750000.00, 'iphone14.png', '', 'Iphone 15 Promax', 'Chờ xử lý'),
(38, '35', 'Iphone16', 1, 30000000.00, 27000000.00, 27000000.00, 'iphone17_1.png', '', 'Iphone 16 ', 'Chờ xử lý'),
(39, '35', 'Iphone17', 1, 30000000.00, 27000000.00, 27000000.00, 'onway.png', '', 'Iphone 17', 'Chờ xử lý'),
(40, '36', 'Iphone15', 1, 25000000.00, 23750000.00, 23750000.00, 'iphone14.png', '', 'Iphone 15 Promax', 'Chờ xử lý'),
(41, '36', 'Iphone16', 1, 30000000.00, 27000000.00, 27000000.00, 'iphone17_1.png', '', 'Iphone 16 ', 'Chờ xử lý'),
(42, '37', 'Iphone16', 1, 30000000.00, 27000000.00, 27000000.00, 'iphone17_1.png', '', 'Iphone 16 ', 'Chờ xử lý'),
(43, '38', 'Iphone15', 1, 25000000.00, 23750000.00, 23750000.00, 'iphone14.png', '', 'Iphone 15 Promax', 'Chờ xử lý'),
(44, '39', 'Iphone15', 2, 25000000.00, 23750000.00, 47500000.00, 'iphone14.png', '', 'Iphone 15 Promax', 'Chờ xử lý'),
(45, '39', 'Iphone16', 1, 30000000.00, 27000000.00, 27000000.00, 'iphone17_1.png', '', 'Iphone 16 ', 'Chờ xử lý'),
(46, '40', '1', 1, 100000.00, 100000.00, 100000.00, 'Screenshot 2025-11-02 000451.png', '', 'ngu', 'Chờ xử lý'),
(47, '41', '1', 1, 100000.00, 100000.00, 100000.00, 'Screenshot 2025-11-02 000451.png', '', 'ngu', 'Chờ xử lý'),
(48, '42', '1', 1, 100000.00, 100000.00, 100000.00, 'Screenshot 2025-11-02 000451.png', '', 'ngu', 'Chờ xử lý'),
(49, '43', '1', 1, 100000.00, 100000.00, 100000.00, 'Screenshot 2025-11-02 000451.png', '', 'ngu', 'Chờ xử lý');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `resource` varchar(50) NOT NULL,
  `action` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_promotions`
--

CREATE TABLE `product_promotions` (
  `id` int(11) NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `promotion_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_promotions`
--

INSERT INTO `product_promotions` (`id`, `product_id`, `promotion_id`) VALUES
(1, '7', 2),
(2, '7', 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `promotions`
--

CREATE TABLE `promotions` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `discount_percent` decimal(5,2) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `promotions`
--

INSERT INTO `promotions` (`id`, `name`, `description`, `discount_percent`, `start_date`, `end_date`, `status`, `created_at`) VALUES
(2, 'GIAMGIA2025', 'giamgia', 10.00, '2025-11-07 01:04:00', '2025-11-30 01:04:00', 1, '2025-11-10 18:04:42');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tbladmin`
--

CREATE TABLE `tbladmin` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `fullname` varchar(150) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tbladmin`
--

INSERT INTO `tbladmin` (`id`, `username`, `password`, `email`, `fullname`, `created_at`) VALUES
(1, 'admin', '$2y$10$EBInMmfBuPlS91vDHi8wwuWOOYruFdhHMZCTpR6JqNDH9VfJ/nHyO', 'zerohn889@gmail.com', 'Đoàn Đức Phúc', '2025-10-18 09:10:04'),
(2, 'admin1', '$2y$10$JPUJtWVPvqTuKsd4D7sqAei2uZahhhTpodFc.xbnq9WcxYRNDB5se', 'zerohn889@gmail.com', 'admin1', '2025-10-18 09:10:57'),
(3, 'admin2', '$2y$10$wlMk0fKrc25nYYjpR4cFbuNGjBzEOTDYUsqui0x7buzQWFhO.6psW', 'zerohn889@gmail.com', 'Đoàn Đức Phúcdsadasd', '2025-10-18 10:55:25');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblloaisp`
--

CREATE TABLE `tblloaisp` (
  `maLoaiSP` varchar(20) NOT NULL,
  `tenLoaiSP` varchar(50) NOT NULL,
  `moTaLoaiSP` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tblloaisp`
--

INSERT INTO `tblloaisp` (`maLoaiSP`, `tenLoaiSP`, `moTaLoaiSP`) VALUES
('1', 'Khẩu trang', 'khẩu trang y tế, khẩu trang vải'),
('2', 'Canxi', 'siro canxi, viên uống canxi....'),
('3', 'Omega 3', 'dầu omega 3, viên uống omega 3....'),
('4', 'văn học', 'văn học'),
('5', 'tài chính', 'kinh tế');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblreview`
--

CREATE TABLE `tblreview` (
  `id` int(11) NOT NULL,
  `masp` varchar(20) NOT NULL,
  `ten` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `noidung` text NOT NULL,
  `sosao` tinyint(4) DEFAULT NULL CHECK (`sosao` between 1 and 5),
  `trangthai` enum('chờ duyệt','đã duyệt','ẩn') DEFAULT 'chờ duyệt',
  `ngaygui` datetime DEFAULT current_timestamp(),
  `order_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tblreview`
--

INSERT INTO `tblreview` (`id`, `masp`, `ten`, `email`, `noidung`, `sosao`, `trangthai`, `ngaygui`, `order_id`) VALUES
(1, '7', 'Đoàn Đức Phúc', 'zerohn889@gmail.com', 'ok', 4, 'đã duyệt', '2025-11-09 00:37:36', 92),
(2, '8', 'Đoàn Đức Phúc', 'zerohn889@gmail.com', 'ok', 4, 'đã duyệt', '2025-12-04 23:20:54', 117);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tblsanpham`
--

CREATE TABLE `tblsanpham` (
  `maLoaiSP` varchar(20) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `masp` varchar(20) NOT NULL,
  `tensp` varchar(20) NOT NULL,
  `hinhanh` varchar(50) NOT NULL,
  `soluong` int(11) NOT NULL,
  `giaNhap` int(11) NOT NULL,
  `giaXuat` int(11) NOT NULL,
  `khuyenmai` int(11) NOT NULL,
  `mota` varchar(200) NOT NULL,
  `createDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tblsanpham`
--

INSERT INTO `tblsanpham` (`maLoaiSP`, `supplier_id`, `masp`, `tensp`, `hinhanh`, `soluong`, `giaNhap`, `giaXuat`, `khuyenmai`, `mota`, `createDate`) VALUES
('3', NULL, '200', '123', '1743619892666090_vi_20250412224745.png', 112, 100000, 300000, 0, 'ok', '2025-11-01'),
('1', NULL, '7', 'Làm Ra Làm, Chơi Ra ', 'Screenshot 2025-11-07 025655.png', 71, 90000, 100000, 0, 'Đã bao giờ bạn ngồi xuống để làm việc và sau đó, không hề nhận ra mình lại kết thúc bằng việc dành một (vài) tiếng đồng hồ lướt Youtube, Facemedical, tin tức? Tất cả chúng ta đều đã từng làm vậy. Có vẻ n', '2025-11-01'),
('1', NULL, '8', 'Sách Người Hùng Ý Tư', 'anh-sach-15574716905351357655289.jpg', 89, 150000, 200000, 10, 'Người Hùng Ý Tưởng\r\n\r\n“Cuộc thập tự chinh nào mà để nhắm đến nó ta lại chẳng cần đến tinh thần lạc quan và tham vọng?” – Paul Allen\r\n\r\nCuốn sách là bức chân dung tự họa đa màu về một doanh nhân đa tài', '2025-11-01');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tbluser`
--

CREATE TABLE `tbluser` (
  `user_id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `verification_token` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tbluser`
--

INSERT INTO `tbluser` (`user_id`, `fullname`, `email`, `password`, `is_verified`, `verification_token`, `created_at`, `phone`, `address`) VALUES
(13, 'nguyenvan', 'vanntphpmailer@gmail.com', '$2y$10$n2LdkhoSJQzxLKVCkTtete.Y77CWfJqCiKbCnljbQDnsS8ckZaPXa', 0, 42, '2025-10-01 20:52:47', NULL, NULL),
(14, 'Đoàn Đức Phúc', 'zerohn889@gmail.com', '$2y$10$TRwtrDo2pYfxBrRVKZebDu1xt2gcU36V2X1F5k1uOuYp7E1Qf/nb.', 0, 0, '2025-10-18 07:41:07', NULL, NULL),
(16, 'Đoàn Đức Phúcccc', 'zerohn168@gmail.com', '$2y$10$mtC3cPEd2dyj7IufkI6BV.N2tGS3ppfxW6FJYoYGM31jFAT9YOoXa', 0, 256, '2025-10-18 11:56:18', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int(11) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `masp` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `chatbox_messages`
--
ALTER TABLE `chatbox_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email` (`user_email`),
  ADD KEY `idx_status` (`status`);

--
-- Chỉ mục cho bảng `discount_codes`
--
ALTER TABLE `discount_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Chỉ mục cho bảng `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ncc_sanpham`
--
ALTER TABLE `ncc_sanpham`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ten_ncc` (`ten_ncc`),
  ADD KEY `idx_ten_ncc` (`ten_ncc`),
  ADD KEY `idx_trang_thai` (`trang_thai`);

--
-- Chỉ mục cho bảng `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_code` (`order_code`);

--
-- Chỉ mục cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `product_promotions`
--
ALTER TABLE `product_promotions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `promotion_id` (`promotion_id`);

--
-- Chỉ mục cho bảng `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Chỉ mục cho bảng `tblloaisp`
--
ALTER TABLE `tblloaisp`
  ADD PRIMARY KEY (`maLoaiSP`);

--
-- Chỉ mục cho bảng `tblreview`
--
ALTER TABLE `tblreview`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tblreview_tblsanpham` (`masp`),
  ADD KEY `fk_review_order` (`order_id`);

--
-- Chỉ mục cho bảng `tblsanpham`
--
ALTER TABLE `tblsanpham`
  ADD PRIMARY KEY (`masp`),
  ADD KEY `fk_product_supplier` (`supplier_id`);

--
-- Chỉ mục cho bảng `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_product` (`user_email`,`masp`),
  ADD KEY `idx_user_email` (`user_email`),
  ADD KEY `idx_masp` (`masp`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `chatbox_messages`
--
ALTER TABLE `chatbox_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `discount_codes`
--
ALTER TABLE `discount_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `ncc_sanpham`
--
ALTER TABLE `ncc_sanpham`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;

--
-- AUTO_INCREMENT cho bảng `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=134;

--
-- AUTO_INCREMENT cho bảng `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `product_promotions`
--
ALTER TABLE `product_promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `promotions`
--
ALTER TABLE `promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `tblreview`
--
ALTER TABLE `tblreview`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT cho bảng `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `product_promotions`
--
ALTER TABLE `product_promotions`
  ADD CONSTRAINT `product_promotions_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `tblsanpham` (`masp`),
  ADD CONSTRAINT `product_promotions_ibfk_2` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`);

--
-- Các ràng buộc cho bảng `tblreview`
--
ALTER TABLE `tblreview`
  ADD CONSTRAINT `fk_review_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `fk_tblreview_tblsanpham` FOREIGN KEY (`masp`) REFERENCES `tblsanpham` (`masp`);

--
-- Các ràng buộc cho bảng `tblsanpham`
--
ALTER TABLE `tblsanpham`
  ADD CONSTRAINT `fk_product_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `ncc_sanpham` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
