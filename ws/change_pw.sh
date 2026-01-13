#!/bin/bash

MMCTL="../bin/mmctl"
MMCTL_FLAGS="--local"  # hoặc để trống nếu dùng server qua URL

# Load danh sách user
mapfile -t users < users.txt

for username in "${users[@]}"; do
  echo "=============================="
  echo "👤 Đang đổi mật khẩu cho user: $username"
  echo "👉 Bạn sẽ được yêu cầu nhập mật khẩu hiện tại và mật khẩu mới"
  echo "------------------------------"

  $MMCTL user change-password "$username" $MMCTL_FLAGS

  echo "=============================="
  echo
done

echo "✅ Hoàn tất vòng lặp đổi mật khẩu!"
