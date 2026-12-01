#!/bin/bash
set -e
set -o pipefail

input_text=data/mobydick.txt
rows_file=results/rows.txt
output_file=results/post_processing_file.txt

count=0

# 清空输出文件
: > "$output_file"

# 按行号提取文本并保存
while IFS= read -r row; do
    sed -n "${row}p" "$input_text" | tee -a "$output_file"
    count=$((count + 1))
done < "$rows_file"

# 显示处理行数
echo "处理的行数：$count"
