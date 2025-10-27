#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Sample text to search for emails
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information.';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# If you want to read from a file instead, uncomment the following code:
=begin comment
if (@ARGV) {
    my $filename = $ARGV[0];
    open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
    my $content = do { local $/; <$fh> };
    close($fh);
    
    my @file_emails = $content =~ /($email_regex)/g;
    print "Emails found in file '$filename':\n";
    foreach my $email (@file_emails) {
        print "$email\n";
    }
} else {
    print "Usage: $0 <filename>\n";
}
=end comment