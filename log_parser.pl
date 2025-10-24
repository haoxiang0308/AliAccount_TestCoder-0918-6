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

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist!\n";
        return;
    }
    
    # Count errors
    my $error_count = 0;
    my @error_lines = ();
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for common error patterns (case insensitive)
        if ($line =~ /error|exception|fatal|critical|warning/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # Print results
    print "Total errors found: $error_count\n";
    
    # Generate random filename for output
    my $output_file = generate_random_filename();
    
    # Write results to the randomly named file
    open(my $out_fh, '>', $output_file) or die "Could not open output file '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Log analysis results\n";
    print $out_fh "# Source log file: $log_file\n";
    print $out_fh "# Generated on: " . localtime() . "\n\n";
    
    print $out_fh "# Total errors found: $error_count\n";
    print $out_fh "# Error details:\n";
    
    for my $error_line (@error_lines) {
        print $out_fh "# $error_line\n";
    }
    
    close($out_fh);
    
    print "Results saved to: $output_file\n";
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);