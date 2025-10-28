#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses in a string using regex
sub find_emails {
    my ($text) = @_;
    my @emails;
    
    # Regular expression to match email addresses
    # This pattern matches most common email formats
    my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;
    
    # Find all matches in the text
    while ($text =~ /$email_regex/g) {
        push @emails, $&;  # $& contains the matched string
    }
    
    return @emails;
}

# Example usage
my $sample_text = 'Contact us at info@example.com or support@company.org for more information. You can also reach john.doe+newsletter@domain.co.uk';

my @found_emails = find_emails($sample_text);

print "Found " . scalar(@found_emails) . " email addresses:\n";
foreach my $email (@found_emails) {
    print "- $email\n";
}

# If you want to search in a file instead, uncomment the following code:
=begin comment
if (@ARGV) {
    my $filename = $ARGV[0];
    open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
    my $content = do { local $/; <$fh> };
    close($fh);
    
    my @file_emails = find_emails($content);
    print "Emails found in file '$filename':\n";
    foreach my $email (@file_emails) {
        print "- $email\n";
    }
} else {
    print "Usage: $0 <filename> (to search for emails in a file)\n";
}
=end comment