#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename();

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误
my %error_counts;
my $total_errors = 0;

while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误关键词的行
    if ($line =~ /error|ERROR|Error|exception|EXCEPTION|Exception|failed|FAILED|Failed/i) {
        # 提取错误类型（关键词周围的文本）
        if ($line =~ /(error|ERROR|Error|exception|EXCEPTION|Exception|failed|FAILED|Failed)/i) {
            my $error_type = lc($1);
            $error_counts{$error_type}++;
            $total_errors++;
        }
    }
}

close($fh);

# 创建输出文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

# 写入统计结果
print $out_fh "日志文件错误统计报告\n";
print $out_fh "=" x 30 . "\n";
print $out_fh "源日志文件: $log_file\n";
print $out_fh "分析时间: " . localtime() . "\n";
print $out_fh "总错误数: $total_errors\n";
print $out_fh "\n错误类型统计:\n";

# 按错误计数排序输出
for my $error_type (sort { $error_counts{$b} <=> $error_counts{$a} } keys %error_counts) {
    print $out_fh sprintf("%-15s: %d\n", $error_type, $error_counts{$error_type});
}

close($out_fh);

print "统计完成！结果已保存到: $output_file\n";

# 生成随机文件名的子程序
sub generate_random_filename {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..8) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}