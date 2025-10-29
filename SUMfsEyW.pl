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
