#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 统计错误次数的脚本
sub count_errors_in_log {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    if (!-e $log_file) {
        die "错误: 日志文件 '$log_file' 不存在!\n";
    }
    
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # 检查是否包含错误关键词（可自定义）
        if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# 生成随机文件名
sub generate_random_filename {
    my $prefix = shift || "random_script";
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..8) {
        $random_string .= $chars[rand @chars];
    }
    return "${prefix}_${random_string}.pl";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <log_file_path>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my ($error_count, $error_lines) = count_errors_in_log($log_file);

print "日志文件: $log_file\n";
print "发现错误数量: $error_count\n";

# 生成随机命名的脚本文件
my $random_filename = generate_random_filename("error_stats");
print "生成随机脚本文件: $random_filename\n";

# 创建包含统计信息的随机命名脚本
open(my $out_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 错误统计结果\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \@error_lines = (\n";

foreach my $error_line (@$error_lines) {
    # 转义单引号
    $error_line =~ s/'/\\'/g;
    print $out_fh "    '$error_line',\n";
}
print $out_fh ");\n\n";

print $out_fh "print \"日志文件: \$log_file\\n\";\n";
print $out_fh "print \"错误总数: \$error_count\\n\";\n";
print $out_fh "print \"\\n错误详情:\\n\";\n";
print $out_fh "foreach my \$line (\@error_lines) {\n";
print $out_fh "    print \"\$line\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "脚本已保存到: $random_filename\n";
print "\n要运行生成的脚本，请执行: perl $random_filename\n";