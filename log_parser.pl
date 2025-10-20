#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [search_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "Default pattern for errors: ERROR|FATAL|CRITICAL|Exception\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $pattern = $ARGV[1] || 'ERROR|FATAL|CRITICAL|Exception';

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist!\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $line_number = 0;
my $error_count = 0;
my @error_lines = ();

print "Parsing log file: $log_file\n";
print "Looking for pattern: $pattern\n\n";

while (my $line = <$fh>) {
    $line_number++;
    chomp($line);
    
    # Check if the line matches the error pattern (case insensitive)
    if ($line =~ /$pattern/i) {
        $error_count++;
        push @error_lines, {
            number => $line_number,
            content => $line
        };
        
        # Print the matching line with line number
        print "Line $line_number: $line\n";
    }
}

close($fh);

print "\nSummary:\n";
print "Total errors found: $error_count\n";

# Generate a random filename for the output script
my $output_filename = generate_random_filename();

# Write the statistics to a new Perl script with random name
open(my $out_fh, '>', $output_filename) or die "Could not create output file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated script with error statistics from log file: $log_file\n";
print $out_fh "# Pattern searched: $pattern\n";
print $out_fh "# Total errors found: $error_count\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# Error statistics\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_pattern = '$pattern';\n";
print $out_fh "my \$total_errors = $error_count;\n\n";
print $out_fh "# Array of error lines\n";
print $out_fh "my \$errors = [\n";

foreach my $error (@error_lines) {
    print $out_fh "    {\n";
    print $out_fh "        line_number => $error->{number},\n";
    print $out_fh "        content => q{$error->{content}},\n";
    print $out_fh "    },\n";
}

print $out_fh "];\n\n";
print $out_fh "# Print summary\n";
print $out_fh "print \"Log file: \$log_file\\n\";\n";
print $out_fh "print \"Pattern searched: \$error_pattern\\n\";\n";
print $out_fh "print \"Total errors found: \$total_errors\\n\";\n";
print $out_fh "print \"Errors:\\n\";\n";
print $out_fh "foreach my \$error (\@\$errors) {\n";
print $out_fh "    print \"Line \$error->{line_number}: \$error->{content}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\nStatistics saved to: $output_filename\n";
print "The generated script contains all the error details and can be executed separately.\n";