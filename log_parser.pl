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
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    my %error_counts = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns in the log line
        if ($line =~ /(?:ERROR|Error|error|CRITICAL|Critical|critical|FATAL|Fatal|fatal|WARNING|Warning|warning)/i) {
            # Extract the specific error type
            if ($line =~ /(ERROR|Error|error|CRITICAL|Critical|critical|FATAL|Fatal|fatal|WARNING|Warning|warning)/) {
                my $error_type = uc($1);  # Convert to uppercase for consistency
                $error_counts{$error_type}++;
                $total_errors++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors);
}

# Main script execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [output_directory]\n";
    print "Example: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_dir = $ARGV[1] || '.';

# Generate a random filename for the output script
my $random_filename = generate_random_filename();
my $output_path = "$output_dir/$random_filename";

# Parse the log file
my ($error_counts_ref, $total_errors) = parse_log_file($log_file);
my %error_counts = %$error_counts_ref;

# Create the output script
open(my $out_fh, '>', $output_path) or die "Cannot create output file '$output_path': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Generated script containing error statistics from log file: $log_file\n";
print $out_fh "# Total errors found: $total_errors\n\n";

print $out_fh "# Error breakdown:\n";
for my $error_type (sort keys %error_counts) {
    print $out_fh "# $error_type: $error_counts{$error_type}\n";
}

print $out_fh "\n# Data structure with error counts\n";
print $out_fh "my \%error_stats = (\n";
for my $error_type (sort keys %error_counts) {
    print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
}
print $out_fh ");\n\n";

print $out_fh "# Print the statistics\n";
print $out_fh "print \"Error Statistics from $log_file:\\n\";\n";
print $out_fh "for my \$error_type (sort keys \%error_stats) {\n";
print $out_fh "    print \"\$error_type: \$error_stats{\$error_type}\\n\";\n";
print $out_fh "}\n";
print $out_fh "print \"Total errors: $total_errors\\n\";\n";

close($out_fh);

print "Log parsing completed!\n";
print "Error statistics extracted from '$log_file'\n";
print "Generated Perl script saved as: $output_path\n";
print "Total errors found: $total_errors\n";

if (%error_counts) {
    print "Error breakdown:\n";
    for my $error_type (sort keys %error_counts) {
        print "  $error_type: $error_counts{$error_type}\n";
    }
} else {
    print "No errors found in the log file.\n";
}