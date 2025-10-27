#!/usr/bin/perl
use strict;
use warnings;

# Sample text with emails
my $text = "Contact us at support\@example.com or sales\@test.org for more information.";
print "Text: $text\n";

# Regular expression to match email addresses
my @emails = $text =~ /[\w\.\-]+\@[\w\.\-]+\.\w+/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print " - $email\n";
}