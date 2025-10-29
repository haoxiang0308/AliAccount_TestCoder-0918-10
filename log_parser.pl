#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Main script
sub main {
    print "日志文件错误统计脚本生成器\n";
    print "此脚本将创建一个用于解析日志文件并统计错误的Perl脚本\n\n";
    
    # 获取用户输入的日志文件路径
    print "请输入要解析的日志文件路径 (直接回车使用示例日志文件): ";
    chomp(my $log_file = <STDIN>);
    
    # 如果用户没有提供路径，创建一个示例日志文件
    if (!$log_file || $log_file eq "") {
        $log_file = "/workspace/sample.log";
        open(my $fh, '>', $log_file) or die "无法创建示例日志文件: $!";
        print $fh "2023-01-01 10:00:01 INFO Application started\n";
        print $fh "2023-01-01 10:05:22 ERROR Database connection failed\n";
        print $fh "2023-01-01 10:06:15 WARNING Memory usage high\n";
        print $fh "2023-01-01 10:07:33 ERROR Failed to process request\n";
        print $fh "2023-01-01 10:08:41 INFO User login successful\n";
        print $fh "2023-01-01 10:09:22 ERROR Authentication failed\n";
        print $fh "2023-01-01 10:10:15 INFO Processing completed\n";
        close($fh);
        print "已创建示例日志文件: $log_file\n";
    }
    
    # 生成随机命名的脚本文件
    my $random_script_name = generate_random_filename();
    my $script_path = "/workspace/$random_script_name";
    
    # 创建实际的日志解析脚本
    open(my $script_fh, '>', $script_path) or die "无法创建脚本文件: $!";
    
    print $script_fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# 日志文件路径作为命令行参数
my $log_file = $ARGV[0] || die "请提供日志文件路径作为参数: $0 <log_file>\n";

# 检查文件是否存在
die "日志文件不存在: $log_file\n" unless -e $log_file;

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件: $!";

# 统计错误数量
my $error_count = 0;
my @error_lines = ();

# 读取文件并统计错误
while (my $line = <$fh>) {
    chomp $line;
    # 检查是否包含错误标识
    if ($line =~ /\b(ERROR|FATAL|CRITICAL)\b/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "总错误数: $error_count\n";

if ($error_count > 0) {
    print "\n错误详情:\n";
    for my $error_line (@error_lines) {
        print "  $error_line\n";
    }
} else {
    print "未发现错误。\n";
}

# 生成报告文件
my $report_file = $log_file . ".report.txt";
open(my $report_fh, '>', $report_file) or die "无法创建报告文件: $!";
print $report_fh "日志文件: $log_file\n";
print $report_fh "总错误数: $error_count\n";
print $report_fh "分析时间: " . localtime() . "\n";
if ($error_count > 0) {
    print $report_fh "\n错误详情:\n";
    for my $error_line (@error_lines) {
        print $report_fh "  $error_line\n";
    }
}
close($report_fh);

print "\n详细报告已保存到: $report_file\n";
EOF

    close($script_fh);
    
    # 设置脚本执行权限
    chmod 0755, $script_path;
    
    print "\n成功创建日志解析脚本: $script_path\n";
    print "\n使用方法:\n";
    print "  perl $script_path $log_file\n";
    print "\n脚本功能:\n";
    print "- 统计日志文件中的错误数量\n";
    print "- 显示错误详情\n";
    print "- 生成包含统计结果的报告文件\n";
    
    # 询问是否立即运行脚本
    print "\n是否立即运行脚本? (y/n): ";
    chomp(my $run_now = <STDIN>);
    
    if ($run_now =~ /^[Yy]/) {
        system("perl", $script_path, $log_file);
    }
}

# 运行主程序
main();