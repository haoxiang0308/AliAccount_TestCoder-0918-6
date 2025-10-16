#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV != 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 初始化错误计数器
my %error_count = ();
my $total_errors = 0;

# 读取并解析日志文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误的行（例如包含"ERROR", "error", "Error", "FATAL"等关键词）
    if ($line =~ /(?:ERROR|error|Error|FATAL|Fatal|CRITICAL|Critical)/i) {
        $total_errors++;
        
        # 提取错误类型（假设错误类型在关键词后）
        if ($line =~ /(?:ERROR|error|Error|FATAL|Fatal|CRITICAL|Critical)[:\s-]*([A-Z][A-Za-z_0-9]*)/) {
            my $error_type = $1;
            $error_count{$error_type}++;
        } else {
            # 如果没有明确的错误类型，则使用通用错误类型
            $error_count{"GeneralError"}++;
        }
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "错误类型统计:\n";
print "-" x 30 . "\n";

for my $error_type (sort keys %error_count) {
    printf "%-20s: %d\n", $error_type, $error_count{$error_type};
}

# 如果有详细错误信息，也可以输出
if ($total_errors > 0) {
    print "\n详细错误信息:\n";
    print "-" x 50 . "\n";
    
    open(my $fh2, '<', $log_file) or die "无法重新打开文件 '$log_file': $!";
    my $line_num = 0;
    
    while (my $line = <$fh2>) {
        $line_num++;
        chomp $line;
        
        if ($line =~ /(?:ERROR|error|Error|FATAL|Fatal|CRITICAL|Critical)/i) {
            print "第 $line_num 行: $line\n";
        }
    }
    
    close($fh2);
} else {
    print "\n未找到错误信息。\n";
}