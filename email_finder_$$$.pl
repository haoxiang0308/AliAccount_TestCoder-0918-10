#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text with email addresses
my $text = "Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information.";

print "Looking for email addresses in the text:\n";
print "$text\n\n";

# Find all email addresses using the regex
my @emails = $text =~ /($email_regex)/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# Example of reading from a file and finding emails
print "\nTo search in a file, you could use:\n";
print 'open(my $fh, "<", "input.txt") or die "Cannot open file: $!";' . "\n";
print 'my $content = do { local $/; <$fh> };' . "\n";
print 'close($fh);' . "\n";
print 'my @file_emails = $content =~ /($email_regex)/g;' . "\n";