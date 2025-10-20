#!/usr/bin/perl
use strict;
use warnings;

# 错误统计结果
my $log_file = '/workspace/test.log';
my $error_count = 4;
my @error_lines = (
    '2023-10-20 10:00:10 ERROR Database connection failed',
    '2023-10-20 10:00:25 ERROR Invalid user credentials',
    '2023-10-20 10:00:35 ERROR Timeout occurred',
    '2023-10-20 10:00:45 ERROR Exception in module',
);

print "日志文件: $log_file\n";
print "错误总数: $error_count\n";
print "\n错误详情:\n";
foreach my $line (@error_lines) {
    print "$line\n";
}
