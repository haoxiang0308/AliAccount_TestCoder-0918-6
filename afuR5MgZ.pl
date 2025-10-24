#!/usr/bin/perl
use strict;
use warnings;

# 日志错误统计结果
# 从日志文件: sample.log

my $total_errors = 5;
my @error_messages = (
    "2023-01-01 10:01:00 ERROR Database connection failed",
    "2023-01-01 10:03:00 ERROR Invalid credentials",
    "2023-01-01 10:04:00 ERROR Database connection failed",
    "2023-01-01 10:06:00 ERROR File not found",
    "2023-01-01 10:07:00 ERROR Database connection failed",
);

print "日志文件: sample.log\n";
print "错误总数: $total_errors\n";
print "错误详情:\n";
foreach my $error_msg (@error_messages) {
    print "  $error_msg\n";
}
