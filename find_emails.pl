#!/usr/bin/perl
use strict;
use warnings;

# Function to find emails in a string using regex
sub find_emails {
    my ($text) = @_;
    my @emails;
    
    # Regular expression to match email addresses
    while ($text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g) {
        push @emails, $1;
    }
    
    return @emails;
}

# Example usage
my $sample_text = 'Contact us at info@example.com or support@domain.org for more information. You can also reach john.doe+newsletter@company.co.uk';

my @found_emails = find_emails($sample_text);

# Generate a random filename
my $random_name = "email_output_" . int(rand(10000)) . ".txt";

# Save found emails to file with random name
open(my $output_fh, '>', $random_name) or die "Could not open output file: $!";
foreach my $email (@found_emails) {
    print $output_fh "$email\n";
}
close($output_fh);

print "Found emails saved to: $random_name\n";
print "Emails found:\n";
foreach my $email (@found_emails) {
    print "$email\n";
}