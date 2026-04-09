<?php
/**
 * LOCAL CONFIG - VNPAY Testing
 * Thay đổi các giá trị dưới đây cho từng lần chạy ngrok
 */

// ⚠️ Cập nhật URL ngrok của bạn ở đây (không được có /Home/ ở cuối)
define("NGROK_URL", "https://tobi-presecular-nonevasively.ngrok-free.dev/duytu/khoaluan");

// ⚠️ VNPAY Merchant Account
// Lấy từ https://sandbox.vnpayment.vn
define("VNPAY_TMN_CODE", "YA4HMYJ9");
define("VNPAY_HASH_SECRET", "2O46TLKH208AAPKAWSG6TMANHRJFP5V7");

// Return URLs sẽ dùng khoaluan Controller thay vì file tĩnh
// Format: /index.php?url=VnpayReturnController/index
define("VNPAY_RETURN_URL", NGROK_URL . "/index.php?url=VnpayReturnController");
define("VNPAY_NOTIFY_URL", NGROK_URL . "/vnpay_php/vnpay_ipn.php");
