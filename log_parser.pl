#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志解析脚本 - 统计错误次数
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    if (!-e $log_file) {
        die "错误: 日志文件 '$log_file' 不存在!\n";
    }
    
    # 打开日志文件进行读取
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!\n";
    
    my %error_count = ();
    my $total_lines = 0;
    
    # 逐行读取日志文件
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 查找包含错误关键字的行
        if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/i) {
            # 提取错误类型
            if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/) {
                my $error_type = uc($1);  # 转换为大写以便统计
                $error_count{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_count, $total_lines);
}

# 生成随机文件名
sub generate_random_filename {
    my $prefix = shift || "output";
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    
    for (1..8) {
        $random_string .= $chars[rand @chars];
    }
    
    return "${prefix}_${random_string}.pl";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件名前缀]\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $prefix = $ARGV[1] || "stats";

# 解析日志文件
my ($error_ref, $total_lines) = parse_log_file($log_file);
my %error_count = %$error_ref;

print "日志文件分析完成！\n";
print "总行数: $total_lines\n";
print "错误统计:\n";
print "-" x 30 . "\n";

# 打印错误统计
my $has_errors = 0;
for my $error_type (sort keys %error_count) {
    print sprintf("%-10s: %d\n", $error_type, $error_count{$error_type});
    $has_errors = 1;
}

if (!$has_errors) {
    print "未发现错误条目\n";
}

print "\n";

# 生成随机命名的输出文件
my $output_file = generate_random_filename($prefix);

# 创建包含统计信息的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!\n";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 错误统计结果\n";
print $out_fh "# 从日志文件: $log_file 生成\n";
print $out_fh "# 总行数: $total_lines\n\n";

print $out_fh "# 错误统计哈希\n";
print $out_fh "my \%error_stats = (\n";
for my $error_type (sort keys %error_count) {
    print $out_fh "    '$error_type' => $error_count{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"错误统计结果:\\n\";\n";
print $out_fh "print \"-\" x 20 . \"\\n\";\n";
print $out_fh "for my \$error_type (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$error_type: \$error_stats{\$error_type}\\n\";\n";
print $out_fh "}\n\n";

print $out_fh "# 总行数\n";
print $out_fh "my \$total_lines = $total_lines;\n";
print $out_fh "print \"\\n总行数: \$total_lines\\n\";\n";

close($out_fh);

print "统计结果已保存到: $output_file\n";
print "生成的脚本可以使用 'perl $output_file' 命令运行\n";