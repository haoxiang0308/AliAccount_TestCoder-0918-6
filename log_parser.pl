#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    my $filename = '';
    for (1..10) {
        $filename .= substr($chars, rand(length($chars)), 1);
    }
    return $filename . '.pl';
}

# Main script
my $log_file = $ARGV[0];
if (!$log_file) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

# Check if the log file exists
if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    # Look for common error patterns (case insensitive)
    if ($line =~ /error|exception|critical|fatal|warning/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Generate random filename for the output script
my $output_filename = generate_random_filename();

# Create the output Perl script
open(my $out_fh, '>', $output_filename) or die "Could not create output file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Generated script with error statistics\n";
print $out_fh "# Source log file: $log_file\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error lines:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# $error_line\n";
}

print $out_fh "\n# Error count variable\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "print \"Total errors found in log: \$total_errors\\n\";\n";

close($out_fh);

print "Log parsing complete!\n";
print "Found $error_count error(s) in the log file.\n";
print "Generated output script: $output_filename\n";

# Make the generated script executable
chmod 0755, $output_filename;