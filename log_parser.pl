#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Function to generate a random filename
sub generate_random_filename {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $filename = 'log_stats_';
    
    for (1..8) {
        $filename .= $chars[rand @chars];
    }
    
    $filename .= '.pl';
    return $filename;
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

my ($error_count, $error_lines) = count_errors($log_file);

print "Total errors found: $error_count\n";

# Generate random filename for output
my $output_file = generate_random_filename();

# Write the results to the randomly named Perl file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log error statistics\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@error_messages = (\n";

foreach my $error (@$error_lines) {
    print $out_fh "    \"" . escape_string($error) . "\",\n";
}

print $out_fh ");\n\n";
print $out_fh "print \"Total errors: \$total_errors\\n\";\n";
print $out_fh "print \"Error messages:\\n\";\n";
print $out_fh "foreach my \$msg (\@error_messages) {\n";
print $out_fh "    print \"  \$msg\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Results saved to: $output_file\n";

# Function to escape quotes and backslashes for use in Perl string
sub escape_string {
    my ($str) = @_;
    $str =~ s/\\/\\\\/g;  # Escape backslashes
    $str =~ s/"/\\"/g;    # Escape quotes
    return $str;
}