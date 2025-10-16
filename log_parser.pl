#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $random_string = '';
    for (1..8) {
        $random_string .= chr(int(rand(26)) + ord('a'));
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Initialize error counter
my %error_counts;
my $total_errors = 0;

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Look for common error patterns (case-insensitive)
    if ($line =~ /error|exception|critical|fatal|warning|fail/i) {
        # Count different types of errors
        if ($line =~ /error/i) {
            $error_counts{'ERROR'}++;
            $total_errors++;
        }
        if ($line =~ /exception/i) {
            $error_counts{'EXCEPTION'}++;
            $total_errors++;
        }
        if ($line =~ /critical/i) {
            $error_counts{'CRITICAL'}++;
            $total_errors++;
        }
        if ($line =~ /fatal/i) {
            $error_counts{'FATAL'}++;
            $total_errors++;
        }
        if ($line =~ /warning/i) {
            $error_counts{'WARNING'}++;
            $total_errors++;
        }
        if ($line =~ /fail/i && $line !~ /success|pass/) {
            $error_counts{'FAILURE'}++;
            $total_errors++;
        }
    }
}

close($fh);

# Generate random filename
my $random_filename = generate_random_filename();

# Write results to the randomly named Perl file
open(my $output_fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";

print $output_fh "#!/usr/bin/perl\n";
print $output_fh "# Error analysis results for log file: $log_file\n";
print $output_fh "# Generated on: " . localtime() . "\n\n";
print $output_fh "my \$log_file = '$log_file';\n";
print $output_fh "my \$total_errors = $total_errors;\n";
print $output_fh "my \%error_counts = (\n";

foreach my $error_type (sort keys %error_counts) {
    print $output_fh "    '$error_type' => $error_counts{$error_type},\n";
}

print $output_fh ");\n\n";
print $output_fh "# Print summary\n";
print $output_fh "print \"Error analysis for log file: \$log_file\\n\";\n";
print $output_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $output_fh "print \"Error breakdown:\\n\";\n";
print $output_fh "foreach my \$type (sort keys \%error_counts) {\n";
print $output_fh "    print \"  \$type: \$error_counts{\$type}\\n\";\n";
print $output_fh "}\n";

close($output_fh);

print "Log parsing completed!\n";
print "Found $total_errors error(s) in total.\n";
print "Results saved to: $random_filename\n";

if ($total_errors > 0) {
    print "Error breakdown:\n";
    foreach my $error_type (sort keys %error_counts) {
        print "  $error_type: $error_counts{$error_type}\n";
    }
} else {
    print "No errors found in the log file.\n";
}