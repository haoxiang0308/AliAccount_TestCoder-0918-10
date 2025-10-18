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

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for common error patterns in the log line
        if ($line =~ /(ERROR|FATAL|CRITICAL)/i) {
            # Extract the specific error type
            if ($line =~ /(ERROR|FATAL|CRITICAL)[\s:]*([^\n\r]*)/i) {
                my $error_type = uc($1);
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    return %error_counts;
}

# Main script
print "Log File Parser - Error Counter\n";
print "===============================\n";

# Check if log file was provided as argument
my $log_file = $ARGV[0];
if (!$log_file) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/application.log\n";
    exit 1;
}

# Verify log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

print "Parsing log file: $log_file\n";

# Parse the log file
my %errors = parse_log_file($log_file);

# Generate random filename for output
my $output_file = generate_random_filename();
print "Results will be saved to: $output_file\n";

# Create the output file with error counts
open(my $out_fh, '>', $output_file) or die "Could not create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error count results from log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "my \%error_counts = (\n";

my $total_errors = 0;
for my $error_type (sort keys %errors) {
    my $count = $errors{$error_type};
    print $out_fh "    '$error_type' => $count,\n";
    $total_errors += $count;
}

print $out_fh ");\n\n";
print $out_fh "# Total errors found: $total_errors\n";
print $out_fh "\n# Print error summary\n";
print $out_fh "print \"Error Summary:\\n\";\n";
print $out_fh "print \"============\\n\";\n";
print $out_fh "for my \$error (sort keys \%error_counts) {\n";
print $out_fh "    print \"\$error: \$error_counts{\$error}\\n\";\n";
print $out_fh "}\n";
print $out_fh "print \"Total errors: $total_errors\\n\";\n";

close($out_fh);

print "Successfully saved error counts to $output_file\n";
print "\nError Summary:\n";
print "=============\n";
for my $error_type (sort keys %errors) {
    print "$error_type: $errors{$error_type}\n";
}
print "Total errors: $total_errors\n";