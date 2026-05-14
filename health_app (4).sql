-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th5 02, 2026 lúc 09:24 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `health_app`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diagnosis_history`
--

CREATE TABLE `diagnosis_history` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `symptoms` text DEFAULT NULL,
  `disease_name` varchar(255) DEFAULT NULL,
  `advice` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `session_id` varchar(50) DEFAULT NULL,
  `is_pinned` tinyint(1) DEFAULT 0,
  `severity` varchar(50) DEFAULT NULL,
  `medication` text DEFAULT NULL,
  `image_data` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `diagnosis_history`
--

INSERT INTO `diagnosis_history` (`id`, `user_id`, `symptoms`, `disease_name`, `advice`, `created_at`, `session_id`, `is_pinned`, `severity`, `medication`, `image_data`) VALUES
(7, 3, 'đau đầu và chóng mặt', 'Migraine (Đau nửa đầu)', 'Nếu bạn gặp phải triệu chứng đau đầu và chóng mặt kéo dài, hãy tìm đến bác sĩ để được khám và chẩn đoán chính xác. Uống đủ nước, nghỉ ngơi trong môi trường yên tĩnh và tránh các yếu tố gây kích thích như ánh sáng chói hoặc tiếng ồn. Có thể cần sử dụng thuốc giảm đau hoặc thuốc đặc trị khác theo chỉ định của bác sĩ.', '2026-04-24 14:31:41', 'sess_old_7', 0, NULL, NULL, NULL),
(8, 3, 'nên uống thuốc gì', 'Lỗi hệ thống', 'Thử lại sau giây lát', '2026-04-24 14:31:57', 'sess_old_8', 0, NULL, NULL, NULL),
(9, 3, 'sốt và nôn', 'Cúm (Influenza)', 'Nếu bạn có triệu chứng sốt và nôn, hãy nghỉ ngơi, uống đủ nước và theo dõi triệu chứng. Nếu tình trạng không cải thiện hoặc có triệu chứng nghiêm trọng hơn, hãy đến cơ sở y tế để được khám và điều trị kịp thời.', '2026-04-24 14:35:01', 'sess_old_9', 0, NULL, NULL, NULL),
(10, 3, 'mắc ói và chảy máu mũi', 'Viêm dạ dày - ruột cấp', 'Bạn nên đến bác sĩ để được khám và điều trị kịp thời. Nếu triệu chứng nặng hoặc kéo dài, cần được kiểm tra để loại trừ những nguyên nhân nghiêm trọng khác. Uống đủ nước và tránh các thực phẩm khó tiêu trong thời gian này.', '2026-04-24 14:35:15', 'sess_old_10', 0, NULL, NULL, NULL),
(11, 3, 'ói và chảy máu mũi', 'Viêm niêm mạc dạ dày và chảy máu mũi', 'Nên đi khám bác sĩ ngay để xác định nguyên nhân cụ thể và điều trị phù hợp. Không tự ý dùng thuốc hoặc trì hoãn việc điều trị.', '2026-04-24 14:36:44', 'sess_old_11', 0, NULL, NULL, NULL),
(12, 3, 'vậy còn đau đầu và sốt', 'Cảm cúm', 'Nên uống nhiều nước, nghỉ ngơi và có thể dùng thuốc hạ sốt để giảm triệu chứng. Nếu triệu chứng nghiêm trọng hoặc kéo dài, nên đi khám bác sĩ.', '2026-04-24 14:36:57', 'sess_old_12', 0, NULL, NULL, NULL),
(13, 3, 'đau họng thì bị gì', 'Viêm họng', 'Nếu bạn bị đau họng kèm theo sốt cao, khó nuốt, hoặc kéo dài quá 3 ngày, nên đi khám bác sĩ để được chẩn đoán và điều trị kịp thời. Uống đủ nước và có thể sử dụng thuốc giảm đau để giảm triệu chứng.', '2026-04-24 17:13:26', 'sess_old_13', 0, NULL, NULL, NULL),
(14, 3, 'nhức đầu và chóng mặt nữa', 'Migraine (đau nửa đầu)', 'Nếu bạn gặp phải triệu chứng này, hãy tìm kiếm sự chăm sóc y tế ngay để được chẩn đoán và điều trị thích hợp. Bạn cũng nên nghỉ ngơi, uống đủ nước và tránh căng thẳng. Nếu triệu chứng kéo dài hoặc diễn biến xấu, hãy đến bệnh viện.', '2026-04-24 17:13:41', 'sess_old_14', 0, NULL, NULL, NULL),
(20, 3, 'đau đầu và ho', 'Cảm cúm', 'Nên nghỉ ngơi đầy đủ, uống nhiều nước, ăn thực phẩm giàu dinh dưỡng. Nếu triệu chứng nặng hoặc kéo dài, nên tìm đến bác sĩ để được khám và điều trị kịp thời.', '2026-04-24 17:28:36', 'sess_old_20', 0, NULL, NULL, NULL),
(21, 3, 'chóng ;ặmt', 'Chóng mặt do nhiều nguyên nhân', 'Nếu triệu chứng chóng mặt kéo dài hoặc đi kèm với đau đầu nghiêm trọng, buồn nôn, hay mất ý thức, hãy đến gặp bác sĩ để được chẩn đoán và điều trị kịp thời. Trong trường hợp chóng mặt nhẹ, hãy nghỉ ngơi, uống đủ nước và tránh đứng dậy quá nhanh.', '2026-04-24 17:28:43', 'sess_old_21', 0, NULL, NULL, NULL),
(25, 3, 'Tôi bị đau đầu', 'Đau đầu căng thẳng', 'Hãy nghỉ ngơi trong môi trường thoáng mát, yên tĩnh. Uống đủ nước, có thể dùng thuốc giảm đau nhẹ như paracetamol nếu cần. Nếu triệu chứng kéo dài hoặc trở nên nặng hơn, bạn nên đến gặp bác sĩ để được chẩn đoán và điều trị thích hợp.', '2026-04-24 19:24:07', 'sess_1777058647216', 1, NULL, NULL, NULL),
(26, 3, 'mắc ói nữa', 'Ngộ độc thực phẩm', 'Cần nghỉ ngơi và uống nhiều nước để bù đắp lượng nước mất đi do ói và tiêu chảy. Nếu triệu chứng không cải thiện hoặc nặng hơn, nên đến bệnh viện để được thăm khám và điều trị kịp thời.', '2026-04-24 19:24:18', 'sess_1777058647216', 1, NULL, NULL, NULL),
(27, 3, 'ho ra máu', 'Viêm phổi hoặc lao phổi', 'Nếu bạn gặp triệu chứng ho ra máu, hãy đến cơ sở y tế ngay lập tức để được khám và chẩn đoán chính xác. Đừng tự ý điều trị hoặc chần chừ, vì đây là một triệu chứng có thể chỉ ra tình trạng sức khỏe nghiêm trọng.', '2026-04-24 19:24:26', 'sess_1777058647216', 1, NULL, NULL, NULL),
(28, 3, 'liệt dây thần kinh số7', 'Liệt dây thần kinh số 7 (Liệt mặt)', 'Nếu bạn hoặc người thân có triệu chứng liệt dây thần kinh số 7, nên đến ngay cơ sở y tế để được thăm khám và chẩn đoán. Điều trị thường bao gồm phục hồi chức năng, thuốc chống viêm hoặc thuốc corticosteroid. Hãy chú ý nghỉ ngơi, giữ tinh thần lạc quan và thực hiện các bài tập phục hồi theo hướng dẫn của bác sĩ.', '2026-04-24 19:24:37', 'sess_1777058647216', 1, NULL, NULL, NULL),
(29, 3, 'đau đầu và chóng mặt thì nên uống thuốc gì', 'Cơn đau đầu và chóng mặt', 'Nên uống nhiều nước, nghỉ ngơi, có thể sử dụng thuốc giảm đau như paracetamol nếu cần. Nếu triệu chứng kéo dài hoặc nghiêm trọng, hãy đến bác sĩ để được chẩn đoán và điều trị kịp thời.', '2026-04-25 13:04:30', 'sess_1777122270855', 0, NULL, NULL, NULL),
(30, 3, 'ho ra máu', 'Viêm phổi', 'Nếu bạn gặp triệu chứng ho ra máu, hãy đến cơ sở y tế gần nhất để được chẩn đoán và điều trị kịp thời. Không nên tự ý dùng thuốc hoặc chờ đợi khi có triệu chứng nặng hơn.', '2026-04-25 13:07:50', 'sess_1777122270855', 0, NULL, NULL, NULL),
(31, 3, 'chảy máu mũi', 'Chảy máu mũi (epistaxis)', 'Nếu chảy máu mũi xảy ra thường xuyên hoặc không thể ngừng được, hãy đến gặp bác sĩ để kiểm tra nguyên nhân. Trong trường hợp chảy máu, hãy ngồi thẳng, cúi đầu về phía trước và bóp nhẹ hai bên mũi để kiểm soát máu.', '2026-04-25 13:08:42', 'sess_1777122270855', 0, NULL, NULL, NULL),
(32, 3, 'ho', 'Cảm cúm', 'Uống nhiều nước để giữ ẩm cho cơ thể, nghỉ ngơi đầy đủ, và có thể sử dụng thuốc giảm ho hoặc thuốc giảm đau khi cần thiết. Nếu triệu chứng kéo dài hoặc nặng hơn, hãy đến gặp bác sĩ để được khám và điều trị thích hợp.', '2026-04-25 13:09:26', 'sess_1777122270855', 0, NULL, NULL, NULL),
(33, 3, 'ho', 'Cảm cúm', 'Nghỉ ngơi đầy đủ, uống nhiều nước, có thể sử dụng thuốc giảm ho hoặc thuốc hạ sốt khi cần. Nếu triệu chứng kéo dài hoặc nặng thêm, nên tới gặp bác sĩ để được tư vấn và điều trị kịp thời.', '2026-04-25 13:09:39', 'sess_1777122270855', 0, NULL, NULL, NULL),
(34, 3, 'ho nữa', 'Viêm phế quản', 'Nếu bạn bị ho kéo dài, hãy đến gặp bác sĩ để được khám và điều trị. Nên uống nhiều nước, giữ ấm cơ thể, và tránh các chất kích thích như khói thuốc. Nếu có triệu chứng nặng hơn như sốt cao hoặc khó thở, hãy tìm kiếm sự chăm sóc y tế ngay lập tức.', '2026-04-25 13:13:15', 'sess_1777058647216', 0, NULL, NULL, NULL),
(35, 4, 'ho', 'Cảm lạnh thông thường', 'Nghỉ ngơi đủ, uống nhiều nước ấm, có thể sử dụng thuốc ho không kê đơn để làm giảm triệu chứng. Nếu ho kéo dài hơn một tuần hoặc kèm theo sốt cao, bạn nên đến gặp bác sĩ.', '2026-04-25 13:41:57', 'sess_1777124517021', 0, NULL, NULL, NULL),
(36, 4, 'đau đầu', 'Đau đầu căng cơ', 'Nên nghỉ ngơi, thư giãn, và thực hiện các bài tập giãn cơ. Uống đủ nước, tránh cafein và rượu. Nếu đau đầu kéo dài hoặc nghiêm trọng, hãy tham khảo bác sĩ.', '2026-04-25 13:42:04', 'sess_1777124517021', 0, NULL, NULL, NULL),
(37, 4, 'chảy máu mũi', 'Chảy máu mũi (Epistaxis)', 'Khi chảy máu mũi, hãy ngồi thẳng người, nghiêng đầu về phía trước để tránh nuốt máu. Dùng ngón tay ấn nhẹ vào vùng mũi mà bạn bị chảy máu trong khoảng 5-10 phút. Nếu máu không ngừng chảy sau 20 phút hoặc nếu chảy máu nặng, hãy đi gặp bác sĩ để kiểm tra.', '2026-04-25 13:42:13', 'sess_1777124517021', 0, NULL, NULL, NULL),
(38, 4, 'chóng mặt', 'Chóng mặt do nguyên nhân vô căn', 'Nếu bạn thường xuyên bị chóng mặt, hãy nghỉ ngơi, uống đủ nước và tránh đứng dậy quá nhanh. Nếu triệu chứng kéo dài hoặc kèm theo các dấu hiệu nghiêm trọng như đau đầu mạnh, nhìn mờ, hoặc buồn nôn, hãy đến gặp bác sĩ để được chẩn đoán và điều trị kịp thời.', '2026-04-25 13:42:21', 'sess_1777124517021', 0, NULL, NULL, NULL),
(39, 4, 'đau bụng nhiều', 'Viêm ruột thừa', 'Nếu bạn trải qua cơn đau bụng dữ dội và có thể cảm thấy buồn nôn, nôn mửa, sốt, hoặc chướng bụng, hãy tìm kiếm sự chăm sóc y tế ngay lập tức. Đừng tự ý dùng thuốc giảm đau trước khi đi khám, vì điều này có thể làm ảnh hưởng đến quá trình chẩn đoán.', '2026-04-25 13:45:36', 'sess_1777124736376', 0, NULL, NULL, NULL),
(40, 4, 'ho khan', 'Viêm họng cấp', 'Uống nhiều nước, sử dụng nước muối sinh lý để súc miệng, có thể dùng thuốc chống viêm không steroid như paracetamol để giảm đau và hạ sốt nếu có. Nếu triệu chứng kéo dài hoặc nặng thêm, bạn nên đi khám bác sĩ để được chẩn đoán và điều trị kịp thời.', '2026-04-25 13:45:47', 'sess_1777124736376', 0, NULL, NULL, NULL),
(41, 4, 'sốt cao 44 độ', 'Sốt cao không rõ nguyên nhân', 'Cần đưa bệnh nhân đến cơ sở y tế ngay lập tức để được kiểm tra và điều trị kịp thời. Không tự ý sử dụng thuốc hạ sốt mà không có chỉ định của bác sĩ.', '2026-04-25 13:45:59', 'sess_1777124736376', 0, NULL, NULL, NULL),
(42, 4, 'chóng mặt', 'Chóng mặt do huyết áp thấp', 'Nếu bạn thường xuyên bị chóng mặt, hãy ngồi hoặc nằm xuống cho đến khi cảm giác này qua đi. Uống nhiều nước và bổ sung thực phẩm giàu dinh dưỡng. Nếu triệu chứng kéo dài hoặc trở nặng, bạn nên đến gặp bác sĩ để được khám và điều trị kịp thời.', '2026-04-25 13:46:08', 'sess_1777124736376', 0, NULL, NULL, NULL),
(43, 4, 'ho', 'Viêm phế quản', 'Nên uống nhiều nước để giữ ẩm cho cổ họng, sử dụng thuốc giảm ho theo chỉ định của bác sĩ, và nghỉ ngơi đầy đủ. Nếu triệu chứng kéo dài hơn một tuần hoặc có dấu hiệu khó thở nghiêm trọng, nên đi khám bác sĩ ngay.', '2026-04-25 13:49:13', 'sess_1777124953545', 0, NULL, NULL, NULL),
(44, 4, 'đau đầu', 'Đau đầu nguyên phát', 'Nếu bạn thường xuyên bị đau đầu, hãy ghi chú lại tần suất và cường độ đau, điều này sẽ giúp bác sĩ chẩn đoán chính xác hơn. Uống đủ nước, nghỉ ngơi hợp lý, tránh căng thẳng và có chế độ ăn uống lành mạnh. Nếu cơn đau kéo dài hoặc nghiêm trọng, hãy đến gặp bác sĩ để được thăm khám.', '2026-04-25 13:49:18', 'sess_1777124953545', 0, NULL, NULL, NULL),
(45, 4, 'sốt', 'Sốt do nhiễm trùng', 'Nếu bạn bị sốt, hãy theo dõi nhiệt độ cơ thể và nghỉ ngơi nhiều hơn. Uống đủ nước để tránh mất nước. Nếu sốt kéo dài hơn 3 ngày, hoặc đi kèm với các triệu chứng nghiêm trọng như khó thở, đau ngực, hoặc phát ban, hãy đến bệnh viện để được kiểm tra và điều trị kịp thời.', '2026-04-25 13:49:26', 'sess_1777124953545', 0, NULL, NULL, NULL),
(46, 4, 'mắc ói', 'Buồn nôn', 'Nếu bạn bị buồn nôn, hãy uống nhiều nước để tránh mất nước. Nên ăn những thực phẩm nhẹ nhàng và dễ tiêu hóa như bánh quy giòn, chuối hoặc cơm. Tránh ăn các thức ăn béo, cay hoặc có mùi mạnh. Nếu triệu chứng không giảm hoặc xấu đi, hãy đến gặp bác sĩ ngay.', '2026-04-25 13:49:38', 'sess_1777124953545', 0, NULL, NULL, NULL),
(47, 3, 'ho và đau đầu', 'Cảm cúm', 'Nghỉ ngơi, uống nhiều nước và theo dõi triệu chứng. Nếu triệu chứng nặng hơn hoặc kéo dài, nên gặp bác sĩ.', '2026-04-26 01:44:51', 'sess_1777167891295', 0, 'Trung bình', 'Paracetamol để giảm đau và hạ sốt', NULL),
(48, 3, 'ho và đau đầu', 'Cảm cúm', 'Nghỉ ngơi, uống nhiều nước, và theo dõi triệu chứng. Nếu triệu chứng nặng hơn, hãy đi khám bác sĩ.', '2026-04-26 01:45:45', 'sess_1777167891295', 0, 'Trung bình', 'Paracetamol để giảm đau và hạ sốt', NULL),
(51, 4, 'này là bị gì', 'Chảy máu mũi', 'Giữ đầu ở vị trí cao, chườm lạnh và không nghiêng đầu ra sau.', '2026-04-26 03:09:10', 'sess_1777172950927', 0, 'Thấp', 'Không cần thuốc, nhưng có thể sử dụng kem giữ ẩm cho mũi nếu chảy máu thường xuyên.', 'data:image/jpeg;base64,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'),
(52, 6, 'bạn tôi bị điên', 'Rối loạn tâm thần', 'Khuyên bạn nên đưa người bệnh đến gặp bác sĩ tâm thần để được chẩn đoán và điều trị kịp thời.', '2026-04-26 18:30:26', 'sess_1777228226004', 0, 'Cao', 'Antidepressants hoặc antipsychotics tùy thuộc vào tình trạng cụ thể.', NULL),
(53, 4, 'tìm bệnh viện gần tôi', '', 'Bạn có thể cho tôi biết vị trí của bạn để tôi có thể giúp bạn tìm bệnh viện gần nhất?', '2026-04-30 02:56:32', 'sess_1777517792602', 0, '', '', NULL),
(54, 4, 'có', '', 'Bạn có thể cung cấp thêm thông tin về vị trí của bạn không?', '2026-04-30 02:57:16', 'sess_1777517792602', 0, '', '', NULL),
(55, 4, 'bệnh viện gần tôi nhất là ở đâu', '', 'Xin vui lòng cho tôi biết bạn đang ở thành phố hoặc khu vực nào để tôi có thể giúp bạn tìm bệnh viện gần nhất.', '2026-04-30 03:09:00', 'sess_1777517792602', 0, '', '', NULL),
(56, 4, 'đau đầu', 'Đau đầu căng cơ', 'Nghỉ ngơi, uống đủ nước và có thể sử dụng thuốc giảm đau như paracetamol. Nếu triệu chứng kéo dài hoặc nặng hơn, hãy đến bệnh viện hoặc cơ sở y tế gần nhất.', '2026-04-30 03:30:17', 'sess_1777517792602', 0, 'Trung bình', 'Paracetamol', NULL),
(57, 4, 'tôi bị đau đầu và chóng mặt', '', 'Bạn có thể mô tả rõ hơn về cường độ và tần suất đau đầu, cũng như có kèm theo triệu chứng nào khác không?', '2026-04-30 03:35:13', 'sess_1777520113320', 0, '', '', NULL),
(58, 4, 'đau đầu rất nhiều', 'Đau nửa đầu (Migraine) hoặc Đau đầu căng thẳng', 'Bạn có bị buồn nôn, nhạy cảm với ánh sáng hoặc âm thanh không? Có ai trong gia đình bạn bị đau nửa đầu không?', '2026-04-30 03:35:30', 'sess_1777520113320', 0, 'Cao', 'Paracetamol hoặc Ibuprofen', NULL),
(59, 4, 'và còn chóng mặt nữa', 'Chóng mặt do mê sảng hoặc rối loạn tiền đình', 'Bạn có cảm thấy ù tai, buồn nôn hoặc có triệu chứng nào khác không? Tình trạng này có xảy ra thường xuyên không?', '2026-04-30 03:35:43', 'sess_1777520113320', 0, 'Cao', 'Meclizine hoặc Betahistine', NULL),
(60, 4, 'có', 'Chóng mặt do mê sảng hoặc rối loạn tiền đình', 'Bạn nên đến gặp bác sĩ để kiểm tra kỹ lưỡng hơn về tình trạng của mình, vì triệu chứng có thể do nhiều nguyên nhân khác nhau.', '2026-04-30 03:36:11', 'sess_1777520113320', 0, 'Cao', 'Meclizine hoặc Betahistine', NULL),
(61, 4, 'tôi bị mất ngủ', '', 'Bạn có thể cho biết thêm về tần suất và thời gian bạn mất ngủ không? Có nguyên nhân nào gây ra tình trạng này không?', '2026-04-30 14:30:30', 'sess_1777559430987', 0, '', '', NULL),
(62, 4, 'thường mất ngủ và giấc ngủ chập chờn tới sáng', 'Rối loạn giấc ngủ', 'Bạn đã thử các biện pháp thay đổi thói quen giấc ngủ nào chưa? Có căng thẳng hay lo âu nào đang ảnh hưởng đến giấc ngủ của bạn không?', '2026-04-30 14:30:58', 'sess_1777559430987', 0, 'Trung bình', 'Melatonin hoặc thuốc hỗ trợ giấc ngủ không kê đơn', NULL),
(63, 4, 'trạng thái bình thường nhưng không ngủ dc', 'Rối loạn giấc ngủ', 'Bạn có thường xuyên cảm thấy mệt mỏi trong suốt cả ngày không? Có thói quen nào trước khi đi ngủ mà bạn nghĩ có thể ảnh hưởng đến giấc ngủ của bạn không?', '2026-04-30 14:31:17', 'sess_1777559430987', 0, 'Trung bình', 'Melatonin hoặc thuốc hỗ trợ giấc ngủ không kê đơn', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diagnosis_logic`
--

CREATE TABLE `diagnosis_logic` (
  `symptom_id` int(11) DEFAULT NULL,
  `disease_id` int(11) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `diagnosis_logic`
--

INSERT INTO `diagnosis_logic` (`symptom_id`, `disease_id`, `weight`) VALUES
(1, 1, 5),
(2, 1, 5),
(5, 1, 3),
(1, 2, 7),
(2, 2, 7),
(4, 2, 10),
(7, 3, 10),
(8, 3, 8),
(6, 4, 10);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diseases`
--

CREATE TABLE `diseases` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `advice` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `diseases`
--

INSERT INTO `diseases` (`id`, `name`, `description`, `advice`) VALUES
(1, 'Cảm cúm', 'Bệnh do virus đường hô hấp', 'Nghỉ ngơi và uống nhiều nước'),
(2, 'COVID-19', 'Viêm đường hô hấp cấp', 'Cách ly và liên hệ y tế'),
(3, 'Ngộ độc thực phẩm', 'Rối loạn tiêu hóa', 'Uống bù nước Oresol, ăn cháo loãng'),
(4, 'Dị ứng', 'Phản ứng cơ thể với dị nguyên', 'Uống thuốc kháng Histamine');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `health_logs`
--

CREATE TABLE `health_logs` (
  `id` int(11) NOT NULL,
  `log_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `temperature` float DEFAULT NULL,
  `blood_pressure` varchar(20) DEFAULT NULL,
  `note` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `medical_profiles`
--

CREATE TABLE `medical_profiles` (
  `user_id` int(11) NOT NULL,
  `blood_type` varchar(10) DEFAULT NULL,
  `height` float DEFAULT NULL,
  `weight` float DEFAULT NULL,
  `allergies` text DEFAULT NULL,
  `medical_history` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `medical_profiles`
--

INSERT INTO `medical_profiles` (`user_id`, `blood_type`, `height`, `weight`, `allergies`, `medical_history`) VALUES
(4, 'A', 179, 65, '', 'đau bao tử, viêm mũi'),
(7, 'AB', 180, 64, 'paracetamol', 'huyết áp cao, đau nhức cột sống\n');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `issue_type` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `support_tickets`
--

INSERT INTO `support_tickets` (`id`, `email`, `issue_type`, `description`, `status`, `created_at`) VALUES
(1, 'tuan221019@student.nctu.edu.vn', 'locked', 'bị khóa', 'resolved', '2026-05-03 01:17:29'),
(2, 'tuan221019@student.nctu.edu.vn', 'locked', 'bị khóa', 'resolved', '2026-05-03 01:24:02');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `symptoms`
--

CREATE TABLE `symptoms` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `symptoms`
--

INSERT INTO `symptoms` (`id`, `name`) VALUES
(1, 'Sốt'),
(2, 'Ho'),
(3, 'Đau họng'),
(4, 'Mất vị giác'),
(5, 'Đau đầu'),
(6, 'Phát ban'),
(7, 'Đau bụng'),
(8, 'Buồn nôn'),
(9, 'Chóng mặt');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `tier` varchar(20) DEFAULT 'Free',
  `image_count_today` int(11) DEFAULT 0,
  `last_upload_date` date DEFAULT NULL,
  `status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `full_name`, `created_at`, `tier`, `image_count_today`, `last_upload_date`, `status`) VALUES
(3, 'thanhtuan100804@gmail.com', 'thanhtuan100804@gmail.com', 'social_login', 'Tuấn Nguyễn', '2026-04-24 10:26:55', 'Premium', 0, NULL, 'active'),
(4, 'nthanhtuan765@gmail.com', 'nthanhtuan765@gmail.com', 'social_login', 'Thanh Tuấn', '2026-04-24 18:57:48', 'Pro', 1, '2026-04-26', 'active'),
(6, 'tuan221019@student.nctu.edu.vn', 'tuan221019@student.nctu.edu.vn', 'social_login', 'Tuấn Nguyễn Thanh', '2026-04-26 18:27:24', 'Premium', 0, NULL, 'active'),
(7, 'nguyentuan108.nasani@gmail.com', 'nguyentuan108.nasani@gmail.com', 'social_login', 'Tuấn Nguyễn', '2026-04-28 11:36:36', 'Pro', 0, NULL, 'active');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `diagnosis_history`
--
ALTER TABLE `diagnosis_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `diagnosis_logic`
--
ALTER TABLE `diagnosis_logic`
  ADD KEY `symptom_id` (`symptom_id`),
  ADD KEY `disease_id` (`disease_id`);

--
-- Chỉ mục cho bảng `diseases`
--
ALTER TABLE `diseases`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `health_logs`
--
ALTER TABLE `health_logs`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `medical_profiles`
--
ALTER TABLE `medical_profiles`
  ADD PRIMARY KEY (`user_id`);

--
-- Chỉ mục cho bảng `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `symptoms`
--
ALTER TABLE `symptoms`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `diagnosis_history`
--
ALTER TABLE `diagnosis_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT cho bảng `diseases`
--
ALTER TABLE `diseases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `health_logs`
--
ALTER TABLE `health_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `symptoms`
--
ALTER TABLE `symptoms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `diagnosis_history`
--
ALTER TABLE `diagnosis_history`
  ADD CONSTRAINT `diagnosis_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `diagnosis_logic`
--
ALTER TABLE `diagnosis_logic`
  ADD CONSTRAINT `diagnosis_logic_ibfk_1` FOREIGN KEY (`symptom_id`) REFERENCES `symptoms` (`id`),
  ADD CONSTRAINT `diagnosis_logic_ibfk_2` FOREIGN KEY (`disease_id`) REFERENCES `diseases` (`id`);

--
-- Các ràng buộc cho bảng `medical_profiles`
--
ALTER TABLE `medical_profiles`
  ADD CONSTRAINT `medical_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
