#!/usr/bin/env bash
# 统计目录下的 .txt 文件数量
# 用法: ./count_txt.sh [目录]   不带参数时统计当前目录

dir="${1:-.}"

if [[ ! -e "$dir" ]]; then
    echo "错误：$dir 不存在"
    exit 1
fi

if [[ ! -d "$dir" ]]; then
    echo "错误：$dir 不是目录"
    exit 1
fi

count=0
for f in "$dir"/*.txt; do
    [[ -f "$f" ]] || continue
    ((count++))
done

echo "$dir 下共有 $count 个 .txt 文件"