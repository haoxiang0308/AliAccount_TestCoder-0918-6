#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = 'Contact us at admin@example.com or support@domain.org for assistance. Invalid: @invalid.com or test@.com';

# Regular expression to match emails
my @emails = $text =~ /\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}