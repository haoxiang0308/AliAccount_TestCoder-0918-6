#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return $random_name . '.pl';
}

# 主函数
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径> [错误模式]\n";
        print "示例: $0 /path/to/logfile.txt [ERROR|FATAL|WARN]\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    my $error_pattern = $ARGV[1] || 'ERROR';  # 默认查找ERROR
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        exit 1;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 逐行读取并统计错误
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /$error_pattern/i) {  # 使用不区分大小写的匹配
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    print "在文件 '$log_file' 中找到 $error_count 个包含 '$error_pattern' 的行\n";
    
    # 生成随机文件名
    my $output_file = generate_random_filename();
    
    # 将结果写入随机命名的.pl文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 从日志文件 '$log_file' 解析得到的错误统计结果\n";
    print $out_fh "# 生成时间: " . localtime() . "\n";
    print $out_fh "# 错误模式: $error_pattern\n";
    print $out_fh "# 错误总数: $error_count\n\n";
    
    print $out_fh "# 错误详情:\n";
    for my $i (0..$#error_lines) {
        print $out_fh "# " . ($i+1) . ": $error_lines[$i]\n";
    }
    
    print $out_fh "\n# 可以通过以下方式使用此脚本中的数据:\n";
    print $out_fh "# my \$error_count = $error_count;\n";
    print $out_fh "# my \@errors = (\n";
    foreach my $error_line (@error_lines) {
        # 转义引号和反斜杠
        my $escaped_line = $error_line;
        $escaped_line =~ s/\\/\\\\/g;
        $escaped_line =~ s/"/\\"/g;
        print $out_fh "  \"$escaped_line\",\n";
    }
    print $out_fh ");\n";
    
    close($out_fh);
    
    print "结果已保存到: $output_file\n";
}

# 创建一个示例日志文件用于测试
sub create_sample_log {
    open(my $fh, '>', 'sample.log') or die "无法创建示例日志文件: $!";
    print $fh "2023-01-01 10:00:00 INFO Application started\n";
    print $fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:02:00 WARN Low memory warning\n";
    print $fh "2023-01-01 10:03:00 ERROR File not found: config.txt\n";
    print $fh "2023-01-01 10:04:00 INFO User login successful\n";
    print $fh "2023-01-01 10:05:00 FATAL System crash\n";
    print $fh "2023-01-01 10:06:00 ERROR Failed to process request\n";
    close($fh);
    print "已创建示例日志文件: sample.log\n";
}

# 检查是否有参数，如果没有则创建示例文件
if (@ARGV == 0) {
    print "没有提供日志文件，创建示例日志文件进行演示...\n";
    create_sample_log();
    # 设置参数并运行主函数
    @ARGV = ('sample.log', 'ERROR');
}

# 运行主函数
main();