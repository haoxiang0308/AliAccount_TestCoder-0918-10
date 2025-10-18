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

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Check if a log file is provided as an argument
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

# Count errors in the log file
my ($error_count, $error_lines_ref) = count_errors($log_file);

print "Log file: $log_file\n";
print "Total errors found: $error_count\n";

if ($error_count > 0) {
    print "\nError details:\n";
    for my $line (@$error_lines_ref) {
        print "  $line\n";
    }
} else {
    print "No errors found in the log file.\n";
}

# Generate a random filename for the script
my $random_filename = generate_random_filename();

# Save this script to a randomly named .pl file
open(my $out_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";
print $out_fh <<'EOF';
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

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Check if a log file is provided as an argument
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

# Count errors in the log file
my ($error_count, $error_lines_ref) = count_errors($log_file);

print "Log file: $log_file\n";
print "Total errors found: $error_count\n";

if ($error_count > 0) {
    print "\nError details:\n";
    for my $line (@$error_lines_ref) {
        print "  $line\n";
    }
} else {
    print "No errors found in the log file.\n";
}

print "\nThis script has been saved to: $0\n";
EOF

close($out_fh);

print "\nThis script has been saved to: $random_filename\n";
print "You can run it again with: perl $random_filename <log_file_path>\n";