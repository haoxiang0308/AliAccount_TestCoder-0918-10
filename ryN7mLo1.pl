#!/usr/bin/perl
use strict;
use warnings;

sub parse_log_file {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }

    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

    my %error_count;
    my $total_errors = 0;

    while (my $line = <$fh>) {
        chomp $line;
        
        if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL/i) {
            $total_errors++;
            
            my $error_type = $line;
            if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL/i) {
                if ($line =~ /(.*?)(error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL)/i) {
                    $error_type = $1 . $2;
                } else {
                    $error_type = $line;
                }
            }
            
            $error_type =~ s/^\s+|\s+$//g;
            $error_count{$error_type}++;
        }
    }

    close($fh);

    print "日志文件: $log_file\n";
    print "总错误数: $total_errors\n";
    print "\n错误类型统计:\n";
    print "-" x 50 . "\n";

    foreach my $error_type (sort { $error_count{$b} <=> $error_count{$a} } keys %error_count) {
        printf "%-40s : %d\n", substr($error_type, 0, 40), $error_count{$error_type};
    }
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

parse_log_file($ARGV[0]);
