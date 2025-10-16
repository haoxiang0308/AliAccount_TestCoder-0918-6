#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "示例: $0 /var/log/app.log\n";
    print "示例: $0 /var/log/app.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|failed|Failed|FAILED';  # 默认错误模式

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 检查日志文件是否可读
if (!-r $log_file) {
    print "错误: 日志文件 '$log_file' 不可读\n";
    exit 1;
}

# 统计错误次数
my $error_count = 0;
my @error_lines = ();

open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 生成随机文件名
my $random_name = "error_stats_" . int(rand(10000)) . "_" . time() . ".pl";

# 将结果写入随机命名的.pl文件
open(my $out_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 错误统计结果\n";
print $out_fh "# 日志文件: $log_file\n";
print $out_fh "# 错误模式: $error_pattern\n";
print $out_fh "# 统计时间: " . localtime() . "\n";
print $out_fh "\n";
print $out_fh "# 总错误数: $error_count\n";
print $out_fh "\n";
print $out_fh "# 错误详情:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# " . substr($error_line, 0, 100) . (($error_line =~ /.{100}/) ? "..." : "") . "\n";
}
print $out_fh "\n";
print $out_fh "# 错误统计哈希\n";
print $out_fh "my \%error_stats = (\n";
print $out_fh "    log_file => '$log_file',\n";
print $out_fh "    error_pattern => '$error_pattern',\n";
print $out_fh "    error_count => $error_count,\n";
print $out_fh "    timestamp => '" . localtime() . "',\n";
print $out_fh ");\n";
print $out_fh "\n";
print $out_fh "# 导出函数\n";
print $out_fh "sub get_error_count {\n";
print $out_fh "    return \$error_stats{error_count};\n";
print $out_fh "}\n";
print $out_fh "\n";
print $out_fh "sub get_error_stats {\n";
print $out_fh "    return \%error_stats;\n";
print $out_fh "}\n";
print $out_fh "\n";
print $out_fh "1; # Perl模块返回值\n";

close($out_fh);

print "日志分析完成！\n";
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "发现错误数: $error_count\n";
print "结果已保存到: $random_name\n";

# 如果需要，也可以显示前几行错误
if (@error_lines > 0) {
    print "\n前5个错误示例:\n";
    my $limit = @error_lines < 5 ? @error_lines : 5;
    for (my $i = 0; $i < $limit; $i++) {
        print "  " . substr($error_lines[$i], 0, 150) . (($error_lines[$i] =~ /.{150}/) ? "..." : "") . "\n";
    }
}