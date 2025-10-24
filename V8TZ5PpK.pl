#!/usr/bin/perl
# 从日志文件 'sample.log' 解析得到的错误统计结果
# 生成时间: Fri Oct 24 06:22:56 2025
# 错误模式: ERROR
# 错误总数: 3

# 错误详情:
# 1: 2023-01-01 10:01:00 ERROR Database connection failed
# 2: 2023-01-01 10:03:00 ERROR File not found: config.txt
# 3: 2023-01-01 10:06:00 ERROR Failed to process request

# 可以通过以下方式使用此脚本中的数据:
# my $error_count = 3;
# my @errors = (
  "2023-01-01 10:01:00 ERROR Database connection failed",
  "2023-01-01 10:03:00 ERROR File not found: config.txt",
  "2023-01-01 10:06:00 ERROR Failed to process request",
);
