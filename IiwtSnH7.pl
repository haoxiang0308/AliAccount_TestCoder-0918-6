#!/usr/bin/perl
# Generated script with error statistics from log file: test.log
# Pattern searched: ERROR|FATAL|CRITICAL|Exception
# Total errors found: 6

use strict;
use warnings;

# Error statistics
my $log_file = 'test.log';
my $error_pattern = 'ERROR|FATAL|CRITICAL|Exception';
my $total_errors = 6;

# Array of error lines
my $errors = [
    {
        line_number => 3,
        content => q{2023-10-21 10:00:10 ERROR Database connection failed},
    },
    {
        line_number => 5,
        content => q{2023-10-21 10:00:20 ERROR Authentication failed},
    },
    {
        line_number => 7,
        content => q{2023-10-21 10:00:30 FATAL Server crashed},
    },
    {
        line_number => 9,
        content => q{2023-10-21 10:00:40 ERROR Timeout occurred},
    },
    {
        line_number => 11,
        content => q{2023-10-21 10:00:50 CRITICAL System overload},
    },
    {
        line_number => 13,
        content => q{2023-10-21 10:01:00 ERROR Exception in module: UserNotFoundException},
    },
];

# Print summary
print "Log file: $log_file\n";
print "Pattern searched: $error_pattern\n";
print "Total errors found: $total_errors\n";
print "Errors:\n";
foreach my $error (@$errors) {
    print "Line $error->{line_number}: $error->{content}\n";
}
