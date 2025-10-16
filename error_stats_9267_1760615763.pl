#!/usr/bin/perl
# 错误统计结果
# 日志文件: /workspace/test.log
# 错误模式: FATAL|CRITICAL
# 统计时间: Thu Oct 16 11:56:03 2025

# 总错误数: 0

# 错误详情:

# 错误统计哈希
my %error_stats = (
    log_file => '/workspace/test.log',
    error_pattern => 'FATAL|CRITICAL',
    error_count => 0,
    timestamp => 'Thu Oct 16 11:56:03 2025',
);

# 导出函数
sub get_error_count {
    return $error_stats{error_count};
}

sub get_error_stats {
    return %error_stats;
}

1; # Perl模块返回值
