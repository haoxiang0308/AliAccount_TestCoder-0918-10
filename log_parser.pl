#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Generate a random filename for the output
my $random_name = "log_stats_" . int(rand(10000)) . ".pl";
my $output_file = $random_name;

# Check if command line argument is provided for log file
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open the log file for reading
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;
my @error_lines = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of log entries
    if ($line =~ /error|ERROR|Error/i) {
        $error_count++;
        push @error_lines, $line;
    } elsif ($line =~ /warning|WARNING|Warning/i) {
        $warning_count++;
    } elsif ($line =~ /info|INFO|Info/i) {
        $info_count++;
    }
}

close($fh);

# Prepare the content to be saved
my $content = "#!/usr/bin/perl\n";
$content .= "# Generated log statistics file\n";
$content .= "# Created from log file: $log_file\n";
$content .= "# Analysis performed on: " . localtime() . "\n\n";
$content .= "# Log Statistics:\n";
$content .= "\$error_count = $error_count;\n";
$content .= "\$warning_count = $warning_count;\n";
$content .= "\$info_count = $info_count;\n\n";
$content .= "print \"Log Analysis Results:\\n\";\n";
$content .= "print \"Total Errors: \$error_count\\n\";\n";
$content .= "print \"Total Warnings: \$warning_count\\n\";\n";
$content .= "print \"Total Info: \$info_count\\n\";\n\n";
$content .= "# Sample error lines:\n";

# Add sample error lines if any were found
if (@error_lines) {
    $content .= "# First few error lines:\n";
    my $sample_count = @error_lines > 5 ? 5 : @error_lines;
    for my $i (0..$sample_count-1) {
        $content .= "# " . substr($error_lines[$i], 0, 100) . (($i < $sample_count-1) ? "\\n" : "");
        $content .= "...\n" if length($error_lines[$i]) > 100;
    }
} else {
    $content .= "# No errors found in the log file.\n";
}

# Add a simple function to show all errors if needed
$content .= "# Function to print all errors (uncomment to use):\n";
$content .= "# sub print_all_errors {\n";
$content .= "#     my \\\@all_errors = (\n";

# Add error lines to the array (limiting to prevent huge files)
for my $error_line (@error_lines) {
    # Escape quotes and backslashes for Perl string
    my $escaped_line = $error_line;
    $escaped_line =~ s/\\/\\\\/g;
    $escaped_line =~ s/"/\\"/g;
    $content .= "#     \"$escaped_line\",\n";
}

$content .= "# );\n#     for my \$error (\\@all_errors) {\n#         print \"\$error\\n\";\n#     }\n# }\n";

# Write the content to the output file
open(my $out_fh, '>', $output_file) or die "Could not create output file '$output_file': $!";
print $out_fh $content;
close($out_fh);

print "Log analysis complete!\n";
print "Statistics saved to: $output_file\n";
print "Errors found: $error_count\n";
print "Warnings found: $warning_count\n";
print "Info entries found: $info_count\n";

# Create a sample log file for demonstration if needed
if ($log_file eq "sample.log") {
    create_sample_log();
    print "\nA sample log file was created for demonstration.\n";
}

sub create_sample_log {
    open(my $sample_fh, '>', 'sample.log') or die "Could not create sample log file: $!";
    print $sample_fh "2023-01-01 10:00:01 INFO Application started\n";
    print $sample_fh "2023-01-01 10:01:22 ERROR Database connection failed\n";
    print $sample_fh "2023-01-01 10:02:15 WARNING Low memory warning\n";
    print $sample_fh "2023-01-01 10:03:30 INFO User login successful\n";
    print $sample_fh "2023-01-01 10:04:45 ERROR Invalid user credentials\n";
    print $sample_fh "2023-01-01 10:05:10 ERROR File not found\n";
    print $sample_fh "2023-01-01 10:06:22 INFO Backup completed\n";
    close($sample_fh);
}