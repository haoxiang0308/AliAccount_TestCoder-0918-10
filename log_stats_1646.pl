#!/usr/bin/perl
# Generated log statistics file
# Created from log file: /workspace/sample.log
# Analysis performed on: Sat Oct 18 13:12:32 2025

# Log Statistics:
$error_count = 4;
$warning_count = 2;
$info_count = 4;

print "Log Analysis Results:\n";
print "Total Errors: $error_count\n";
print "Total Warnings: $warning_count\n";
print "Total Info: $info_count\n";

# Sample error lines:
# First few error lines:
# 2023-01-01 10:01:22 ERROR Database connection failed\n# 2023-01-01 10:04:45 ERROR Invalid user credentials\n# 2023-01-01 10:05:10 ERROR File not found\n# 2023-01-01 10:07:33 ERROR Connection timeout# Function to print all errors (uncomment to use):
# sub print_all_errors {
#     my \@all_errors = (
#     "2023-01-01 10:01:22 ERROR Database connection failed",
#     "2023-01-01 10:04:45 ERROR Invalid user credentials",
#     "2023-01-01 10:05:10 ERROR File not found",
#     "2023-01-01 10:07:33 ERROR Connection timeout",
# );
#     for my $error (@all_errors) {
#         print "$error\n";
#     }
# }
