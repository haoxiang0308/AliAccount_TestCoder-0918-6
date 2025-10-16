#!/usr/bin/perl
# 错误统计结果
# 日志文件: /workspace/test.log
# 错误模式: error|Error|ERROR|failed|Failed|FAILED
# 统计时间: Thu Oct 16 11:55:43 2025

# 总错误数: 4

# 错误详情:
# 2023-10-16 10:00:10 ERROR Database connection failed
# 2023-10-16 10:00:20 ERROR Authentication failed
# 2023-10-16 10:00:30 ERROR Failed to process request
# 2023-10-16 10:00:40 ERROR Connection timeout

# 错误统计哈希
my %error_stats = (
    log_file => '/workspace/test.log',
    error_pattern => 'error|Error|ERROR|failed|Failed|FAILED',
    error_count => 4,
    timestamp => 'Thu Oct 16 11:55:43 2025',
);

# 导出函数
sub get_error_count {
    return $error_stats{error_count};
}

sub get_error_stats {
    return %error_stats;
}

1; # Perl模块返回值
