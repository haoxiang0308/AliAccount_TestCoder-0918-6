#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given string using regular expressions
# and prints them out.

# Regular expression to match email addresses
# This is a simplified regex for demonstration purposes
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Example text to search for emails
my $text = 'Contact us at support@example.com or sales@company.org for more info. Invalid: @invalid.com or test@.com';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# To read from a file instead, uncomment the following lines and comment out the above example:
# my $filename = $ARGV[0] or die "Usage: $0 <filename>\n";
# open my $fh, '<', $filename or die "Cannot open file '$filename': $!\n";
# my $content = do { local $/; <$fh> };
# close $fh;
# my @file_emails = $content =~ /($email_regex)/g;
# print "Emails found in file:\n";
# foreach my $email (@file_emails) {
#     print "$email\n";
# }