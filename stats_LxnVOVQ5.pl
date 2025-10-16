#!/usr/bin/perl
use strict;
use warnings;

# 错误统计结果
# 从日志文件: test.log 生成
# 总行数: 12

# 错误统计哈希
my %error_stats = (
    'CRITICAL' => 1,
    'ERROR' => 4,
    'FATAL' => 1,
);

# 打印统计结果
print "错误统计结果:\n";
print "-" x 20 . "\n";
for my $error_type (sort keys %error_stats) {
    print "$error_type: $error_stats{$error_type}\n";
}

# 总行数
my $total_lines = 12;
print "\n总行数: $total_lines\n";
