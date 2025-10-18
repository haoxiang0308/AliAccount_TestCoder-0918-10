#!/usr/bin/perl
# Error count results from log file: test.log
# Generated on: Sat Oct 18 12:53:04 2025

my %error_counts = (
    'CRITICAL' => 2,
    'ERROR' => 5,
    'FATAL' => 1,
);

# Total errors found: 8

# Print error summary
print "Error Summary:\n";
print "============\n";
for my $error (sort keys %error_counts) {
    print "$error: $error_counts{$error}\n";
}
print "Total errors: 8\n";
