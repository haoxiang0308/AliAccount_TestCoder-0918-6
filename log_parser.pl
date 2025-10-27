#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径> [输出文件路径(可选)]\n";
        exit 1;
    }

    my $log_file = $ARGV[0];
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        exit 1;
    }

    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

    # 统计错误数量
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    my @error_lines = ();

    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查错误模式
        if ($line =~ /error|ERROR|Error/i) {
            $error_count++;
            push @error_lines, $line;
        }
        
        # 同时统计警告和严重错误
        if ($line =~ /warning|WARNING|Warning/i) {
            $warning_count++;
        }
        
        if ($line =~ /critical|CRITICAL|Critical|fatal|FATAL|Fatal/i) {
            $critical_count++;
        }
    }

    close($fh);

    # 生成输出文件名
    my $output_file = $ARGV[1] || generate_random_filename();
    
    # 创建包含统计信息的Perl脚本
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志文件分析结果\n";
    print $out_fh "# 原始日志文件: $log_file\n\n";
    
    print $out_fh "# 统计结果\n";
    print $out_fh "my \$error_count = $error_count;\n";
    print $out_fh "my \$warning_count = $warning_count;\n";
    print $out_fh "my \$critical_count = $critical_count;\n\n";
    
    print $out_fh "# 错误详情\n";
    print $out_fh "my \@error_lines = (\n";
    foreach my $error_line (@error_lines) {
        # 转义特殊字符
        $error_line =~ s/\\/\\\\/g;
        $error_line =~ s/"/\\"/g;
        print $out_fh "    \"$error_line\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"日志分析结果:\\n\";\n";
    print $out_fh "print \"错误数量: \$error_count\\n\";\n";
    print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
    print $out_fh "print \"严重错误数量: \$critical_count\\n\";\n";
    print $out_fh "print \"发现的错误行数: \" . scalar(\@error_lines) . \"\\n\";\n";
    print $out_fh "print \"\\n错误详情:\\n\";\n";
    print $out_fh "foreach my \$line (\@error_lines) {\n";
    print $out_fh "    print \"  \$line\\n\";\n";
    print $out_fh "}\n";

    close($out_fh);

    print "日志分析完成！\n";
    print "错误数量: $error_count\n";
    print "警告数量: $warning_count\n";
    print "严重错误数量: $critical_count\n";
    print "结果已保存到: $output_file\n";
}

# 运行主程序
main();

__END__

=head1 NAME

log_parser.pl - 解析日志文件并统计错误

=head1 SYNOPSIS

log_parser.pl <日志文件路径> [输出文件路径(可选)]

=head1 DESCRIPTION

这个脚本分析日志文件中的错误、警告和严重错误，并生成一个包含统计结果的Perl脚本。
如果未指定输出文件，则会生成一个随机命名的.pl文件。

=cut