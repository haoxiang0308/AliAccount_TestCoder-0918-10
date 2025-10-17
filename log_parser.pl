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

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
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
my %error_count;
my $total_errors = 0;

while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误关键词的行（可以根据需要修改关键词）
    if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL/i) {
        $total_errors++;
        
        # 提取错误类型（这里简单地使用整行或特定错误信息）
        my $error_type = $line;
        if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL/i) {
            # 提取错误关键词附近的上下文作为错误类型
            if ($line =~ /(.*?)(error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL)/i) {
                $error_type = $1 . $2;
            } else {
                $error_type = $line;
            }
        }
        
        # 去除多余的空格
        $error_type =~ s/^\s+|\s+$//g;
        
        # 统计错误类型
        $error_count{$error_type}++;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "总错误数: $total_errors\n";
print "\n错误类型统计:\n";
print "-" x 50 . "\n";

foreach my $error_type (sort { $error_count{$b} <=> $error_count{$a} } keys %error_count) {
    printf "%-40s : %d\n", substr($error_type, 0, 40), $error_count{$error_type};
}

# 生成随机命名的脚本文件
my $random_script_name = generate_random_filename();
my $output_path = dirname($log_file) . '/' . $random_script_name;

# 创建包含当前脚本内容的文件（实际上就是保存当前脚本的一个副本，但可以修改为只保存核心功能）
open(my $out_fh, '>', $output_path) or die "无法创建输出文件 '$output_path': $!";

# 写入一个简化版的脚本，用于处理日志文件
print $out_fh <<'SCRIPT_EOF';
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
SCRIPT_EOF

close($out_fh);

print "\n脚本已保存到: $output_path\n";
print "该脚本可用于分析其他日志文件。\n";