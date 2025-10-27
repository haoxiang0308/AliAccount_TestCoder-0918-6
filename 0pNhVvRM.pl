#!/usr/bin/perl
use strict;
use warnings;

# 日志文件分析结果
# 原始日志文件: sample.log

# 统计结果
my $error_count = 4;
my $warning_count = 2;
my $critical_count = 1;

# 错误详情
my @error_lines = (
    "2023-10-28 10:00:02 ERROR Database connection failed",
    "2023-10-28 10:00:05 ERROR Invalid credentials",
    "2023-10-28 10:00:07 ERROR Failed to process request",
    "2023-10-28 10:00:10 ERROR Timeout occurred",
);

# 打印统计结果
print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "严重错误数量: $critical_count\n";
print "发现的错误行数: " . scalar(@error_lines) . "\n";
print "\n错误详情:\n";
foreach my $line (@error_lines) {
    print "  $line\n";
}
