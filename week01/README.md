# 第 1 周 · 命令行与 Git

截止：2026-12-09 23:59（北京时间）

## 要交什么

一个 shell 脚本：统计某个文件夹里有多少个 `.txt` 文件。

- 脚本文件放在这里，比如 `count_txt.sh`
- 在下面写清楚怎么运行、运行结果是什么

## 我的说明

#### **做了什么：**

在/home/zonemu目录下创建一个count_txt.sh文件，写入以下内容

~~~bash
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
~~~

#### **怎么运行：**

给文件添加执行权限

~~~
chmod +x test.sh
~~~



![image-20261204173455499](https://zonemu-test.oss-cn-beijing.aliyuncs.com/img/image-20261204173455499.png)

使用./执行文件

```
./test.sh ~
```

#### 运行结果：

**直接运行时（无参）查看当下目录中txt文件个数**

![image-20261204180239992](https://zonemu-test.oss-cn-beijing.aliyuncs.com/img/image-20261204180239992.png)

**带上参数后将第一个参数视为目标目录**

当输入的目录不存在时

![image-20261204173920403](https://zonemu-test.oss-cn-beijing.aliyuncs.com/img/image-20261204173920403.png)

当输入的参数非目录时

![image-20261204173947024](https://zonemu-test.oss-cn-beijing.aliyuncs.com/img/image-20261204173947024.png)

当正常运行时

![image-20261204174030632](https://zonemu-test.oss-cn-beijing.aliyuncs.com/img/image-20261204174030632.png)
