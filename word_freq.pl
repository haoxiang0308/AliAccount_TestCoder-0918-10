#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open file for reading
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

# Hash to store word frequencies
my %word_freq = ();

# Read file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    $line = lc($line);
    my @words = $line =~ /\b\w+\b/g;
    
    # Count each word
    foreach my $word (@words) {
        $word_freq{$word}++;
    }
}

close($fh);

# Sort words by frequency (descending)
my @sorted_words = sort { $word_freq{$b} <=> $word_freq{$a} } keys %word_freq;

# Print results
print "Word frequencies in '$filename':\n";
print "-------------------------------\n";
foreach my $word (@sorted_words) {
    printf "%-20s : %d\n", $word, $word_freq{$word};
}