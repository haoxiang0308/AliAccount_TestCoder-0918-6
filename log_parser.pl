#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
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
    print "日志错误统计脚本\n";
    print "请输入日志文件路径（直接回车使用示例日志）: ";
    chomp(my $log_file = <STDIN>);
    
    # 如果用户没有输入文件路径，则创建一个示例日志文件
    if ($log_file eq '') {
        $log_file = 'sample.log';
        open(my $fh, '>', $log_file) or die "无法创建示例日志文件: $!";
        print $fh "2023-01-01 10:00:00 INFO Application started\n";
        print $fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
        print $fh "2023-01-01 10:02:00 INFO User login\n";
        print $fh "2023-01-01 10:03:00 ERROR Invalid credentials\n";
        print $fh "2023-01-01 10:04:00 ERROR Database connection failed\n";
        print $fh "2023-01-01 10:05:00 INFO User logout\n";
        print $fh "2023-01-01 10:06:00 ERROR File not found\n";
        print $fh "2023-01-01 10:07:00 ERROR Database connection failed\n";
        close($fh);
        print "已创建示例日志文件: $log_file\n";
    }
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        die "错误: 日志文件 '$log_file' 不存在!\n";
    }
    
    # 统计错误
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /\b(ERROR|error|Error)\b/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    print "总共发现 $error_count 个错误\n";
    
    # 生成随机文件名来保存结果
    my $output_file = generate_random_filename();
    
    # 将统计结果写入随机命名的Perl文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    print $out_fh "# 日志错误统计结果\n";
    print $out_fh "# 从日志文件: $log_file\n\n";
    print $out_fh "my \$total_errors = $error_count;\n";
    print $out_fh "my \@error_messages = (\n";
    
    foreach my $error (@error_lines) {
        print $out_fh "    \"" . escape_string($error) . "\",\n";
    }
    
    print $out_fh ");\n\n";
    print $out_fh "print \"日志文件: $log_file\\n\";\n";
    print $out_fh "print \"错误总数: \$total_errors\\n\";\n";
    print $out_fh "print \"错误详情:\\n\";\n";
    print $out_fh "foreach my \$error_msg (\@error_messages) {\n";
    print $out_fh "    print \"  \$error_msg\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "统计结果已保存到: $output_file\n";
    
    # 显示保存的文件内容
    print "\n生成的文件内容如下:\n";
    print "-" x 50 . "\n";
    open(my $display_fh, '<', $output_file) or die "无法打开输出文件以显示: $!";
    while (my $line = <$display_fh>) {
        print $line;
    }
    close($display_fh);
    print "-" x 50 . "\n";
}

# 转义字符串中的特殊字符
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # 转义反斜杠
    $str =~ s/"/\\"/g;    # 转义双引号
    return $str;
}

# 运行主函数
main();
