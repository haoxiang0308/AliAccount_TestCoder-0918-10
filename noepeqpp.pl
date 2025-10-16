#!/usr/bin/perl
# Error analysis results for log file: /workspace/sample.log
# Generated on: Thu Oct 16 11:53:06 2025

my $log_file = '/workspace/sample.log';
my $total_errors = 8;
my %error_counts = (
    'CRITICAL' => 1,
    'ERROR' => 3,
    'FAILURE' => 2,
    'FATAL' => 1,
    'WARNING' => 1,
);

# Print summary
print "Error analysis for log file: $log_file\n";
print "Total errors found: $total_errors\n";
print "Error breakdown:\n";
foreach my $type (sort keys %error_counts) {
    print "  $type: $error_counts{$type}\n";
}
