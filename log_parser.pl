#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式] [-v]\n";
    print "例如: $0 /path/to/logfile.log\n";
    print "如果未指定错误模式，默认搜索包含 'ERROR' 或 'error' 的行\n";
    print "-v 参数用于显示详细错误信息\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = 'ERROR|error|Error|CRITICAL|Critical|critical|FATAL|Fatal|fatal'; # 默认模式
my $verbose = 0;

# 检查是否有错误模式和详细输出标志
if (@ARGV >= 2) {
    if ($ARGV[1] eq '-v') {
        $verbose = 1;
    } else {
        $error_pattern = $ARGV[1];
        $verbose = 2 <= @ARGV && $ARGV[2] eq '-v' ? 1 : 0;
    }
}

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 读取并统计错误
while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

print "日志文件: $log_file\n";
print "匹配模式: $error_pattern\n";
print "错误总数: $error_count\n";

# 生成随机文件名
my $output_file = generate_random_name();

# 写入结果到随机命名的.pl文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 统计结果 - 生成于 " . localtime() . "\n";
print $out_fh "# 日志文件: $log_file\n";
print $out_fh "# 错误模式: $error_pattern\n";
print $out_fh "# 错误总数: $error_count\n\n";

print $out_fh "# 错误详情:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# $error_line\n";
}

print $out_fh "\n# 统计脚本结束\n";

close($out_fh);

print "统计结果已保存到: $output_file\n";

# 如果设置了详细模式，则输出错误详情
if ($verbose) {
    print "\n错误详情:\n";
    foreach my $error_line (@error_lines) {
        print "$error_line\n";
    }
}