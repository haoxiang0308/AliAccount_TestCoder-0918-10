#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Perl脚本：解析日志文件并统计错误次数

sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    if (!-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my %error_counts = ();
    my $total_lines = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 查找包含错误的行（常见的错误模式）
        if ($line =~ /(ERROR|error|Error|FATAL|fatal|CRITICAL|critical)/i) {
            # 提取错误类型
            my ($error_type) = $line =~ /(ERROR|error|Error|FATAL|fatal|CRITICAL|critical)/i;
            $error_counts{uc($error_type)}++;
        }
        
        # 查找包含特定错误关键词的行
        if ($line =~ /exception|failure|failed|warning|warn/i) {
            my ($error_type) = $line =~ /(exception|failure|failed|warning|warn)/i;
            $error_counts{uc($error_type)}++;
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_lines);
}

sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return $random_name . '.pl';
}

# 主程序
print "日志解析器 - 统计错误次数\n";
print "========================\n";

# 获取命令行参数（日志文件路径）
if (@ARGV < 1) {
    print "用法: $0 <log_file_path>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
print "正在解析日志文件: $log_file\n";

# 解析日志文件
my ($error_counts_ref, $total_lines) = parse_log_file($log_file);
my %error_counts = %$error_counts_ref;

# 显示统计结果
print "\n统计结果:\n";
print "---------\n";
print "总行数: $total_lines\n";
print "错误类型统计:\n";

if (keys %error_counts == 0) {
    print "  未发现错误\n";
} else {
    for my $error_type (sort keys %error_counts) {
        print "  $error_type: $error_counts{$error_type}\n";
    }
}

# 生成随机文件名并保存脚本
my $random_filename = generate_random_filename();
print "\n生成随机脚本文件名: $random_filename\n";

# 保存当前脚本到随机命名的文件
open(my $out_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";
print $out_fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Perl脚本：解析日志文件并统计错误次数

sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    if (!-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my %error_counts = ();
    my $total_lines = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 查找包含错误的行（常见的错误模式）
        if ($line =~ /(ERROR|error|Error|FATAL|fatal|CRITICAL|critical)/i) {
            # 提取错误类型
            my ($error_type) = $line =~ /(ERROR|error|Error|FATAL|fatal|CRITICAL|critical)/i;
            $error_counts{uc($error_type)}++;
        }
        
        # 查找包含特定错误关键词的行
        if ($line =~ /exception|failure|failed|warning|warn/i) {
            my ($error_type) = $line =~ /(exception|failure|failed|warning|warn)/i;
            $error_counts{uc($error_type)}++;
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_lines);
}

sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return $random_name . '.pl';
}

# 主程序
print "日志解析器 - 统计错误次数\n";
print "========================\n";

# 获取命令行参数（日志文件路径）
if (@ARGV < 1) {
    print "用法: $0 <log_file_path>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
print "正在解析日志文件: $log_file\n";

# 解析日志文件
my ($error_counts_ref, $total_lines) = parse_log_file($log_file);
my %error_counts = %$error_counts_ref;

# 显示统计结果
print "\n统计结果:\n";
print "---------\n";
print "总行数: $total_lines\n";
print "错误类型统计:\n";

if (keys %error_counts == 0) {
    print "  未发现错误\n";
} else {
    for my $error_type (sort keys %error_counts) {
        print "  $error_type: $error_counts{$error_type}\n";
    }
}

print "\n脚本已保存到随机命名的文件中: $0\n";
EOF

close($out_fh);
print "脚本已保存到: $random_filename\n";