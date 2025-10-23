#!/usr/bin/perl
use strict;
use warnings;

# Generated script containing error statistics from log file: /workspace/sample.log
# Total errors found: 8

# Error breakdown:
# CRITICAL: 1
# ERROR: 4
# FATAL: 1
# WARNING: 2

# Data structure with error counts
my %error_stats = (
    'CRITICAL' => 1,
    'ERROR' => 4,
    'FATAL' => 1,
    'WARNING' => 2,
);

# Print the statistics
print "Error Statistics from /workspace/sample.log:\n";
for my $error_type (sort keys %error_stats) {
    print "$error_type: $error_stats{$error_type}\n";
}
print "Total errors: 8\n";
