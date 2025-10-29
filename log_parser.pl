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

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /path/to/logfile.txt\n";
    print "      $0 /path/to/logfile.txt 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = defined $ARGV[1] ? $ARGV[1] : 'error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL';

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出统计结果到控制台
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";

if (@error_lines > 0) {
    print "\n错误详情:\n";
    for my $i (0..$#error_lines) {
        print (($i+1) . ": $error_lines[$i]\n");
    }
} else {
    print "\n未找到匹配的错误条目\n";
}

# 生成随机文件名
my $random_filename = generate_random_filename();
my $output_path = $random_filename;

# 如果文件已存在，继续生成直到找到唯一文件名
while (-e $output_path) {
    $random_filename = generate_random_filename();
    $output_path = $random_filename;
}

# 写入结果到随机命名的Perl脚本文件
open(my $out_fh, '>', $output_path) or die "无法创建输出文件 '$output_path': $!";

print $out_fh <<EOF;
#!/usr/bin/perl
# 日志错误统计结果
# 生成时间: 
EOF

# 添加当前时间
my $current_time = localtime();
print $out_fh "# 生成时间: $current_time\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "# 错误模式: $error_pattern\n";
print $out_fh "# 错误总数: $error_count\n\n";

if (@error_lines > 0) {
    print $out_fh "# 错误详情:\n";
    for my $i (0..$#error_lines) {
        print $out_fh "# " . ($i+1) . ": $error_lines[$i]\n";
    }
} else {
    print $out_fh "# 未找到匹配的错误条目\n";
}

close($out_fh);

print "\n结果已保存到: $output_path\n";
print "脚本包含错误统计信息，可以使用Perl运行或查看内容\n";