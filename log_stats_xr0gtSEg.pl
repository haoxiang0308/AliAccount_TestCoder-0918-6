#!/usr/bin/perl
# Log error statistics
# Generated from log file: /workspace/sample.log

my $total_errors = 4;
my @error_messages = (
    "2023-01-01 10:00:02 ERROR Database connection failed",
    "2023-01-01 10:00:04 ERROR Database timeout",
    "2023-01-01 10:00:06 ERROR Invalid credentials",
    "2023-01-01 10:00:08 ERROR Disk space low",
);

print "Total errors: $total_errors\n";
print "Error messages:\n";
foreach my $msg (@error_messages) {
    print "  $msg\n";
}
