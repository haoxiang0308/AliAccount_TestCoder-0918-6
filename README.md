# 日志错误统计脚本

这是一个Perl脚本，用于解析日志文件并统计错误次数，然后将结果保存到随机命名的.pl文件中。

## 主要功能

- 解析日志文件中的错误信息
- 统计错误出现的次数
- 支持自定义错误匹配模式
- 将统计结果保存到随机命名的.pl文件中
- 生成包含错误统计信息的Perl模块

## 使用方法

```bash
perl log_error_counter.pl <日志文件路径> [错误模式]
```

### 参数说明

- `<日志文件路径>`: 要分析的日志文件路径（必需）
- `[错误模式]`: 用于匹配错误的正则表达式模式（可选，默认为 'error|Error|ERROR|failed|Failed|FAILED'）

### 示例

```bash
# 使用默认错误模式
perl log_error_counter.pl /var/log/app.log

# 使用自定义错误模式
perl log_error_counter.pl /var/log/app.log "ERROR"

# 使用更复杂的正则表达式
perl log_error_counter.pl /var/log/app.log "ERROR|FATAL|CRITICAL"
```

## 输出文件

脚本会生成一个随机命名的.pl文件，包含以下内容：

- 统计信息（日志文件路径、错误模式、错误总数等）
- 错误详情摘要
- Perl模块格式的错误统计哈希
- 可供其他脚本调用的函数

## 生成的函数

- `get_error_count()`: 返回错误总数
- `get_error_stats()`: 返回包含所有统计信息的哈希

## 文件权限

脚本会自动给生成的.pl文件设置执行权限。