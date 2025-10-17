#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Generate a random filename for the output script
my $random_name = "log_parser_" . int(rand(10000)) . ".pl";

# Open the output file
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";

# Write the Perl script that will parse log files and count errors
print $fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    die "Log file '$log_file' does not exist!\n" unless -e $log_file;
    
    # Open the log file for reading
    open(my $fh, '<', $log_file) or die "Could not open log file '$log_file' $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # Read the file line by line
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for error patterns (case-insensitive)
        if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|critical|Critical|CRITICAL|fail|Fail|FAIL/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    # Close the file handle
    close($fh);
    
    # Print results
    print "Log file: $log_file\n";
    print "Total errors found: $error_count\n";
    
    if (@error_lines) {
        print "\nError lines:\n";
        for my $i (0..$#error_lines) {
            print (($i+1) . ": " . $error_lines[$i] . "\n");
        }
    }
    
    return $error_count;
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/application.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $count = parse_log_file($log_file);

print "\nParsing completed. Found $count errors in the log file.\n";
EOF

close($fh);

print "Created Perl script: $random_name\n";
print "The script will parse log files and count errors.\n";
print "To use it, run: perl $random_name /path/to/your/logfile.log\n";