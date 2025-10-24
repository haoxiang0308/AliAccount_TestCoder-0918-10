#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using regular expressions

my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid: @invalid.com, valid@domain.co.uk';

# Regular expression for matching email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}