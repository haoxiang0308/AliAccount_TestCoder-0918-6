#!/usr/bin/perl
use strict;
use warnings;

# Generated script with error statistics
# Source log file: /workspace/sample.log
# Total errors found: 5

# Error lines:
# 2023-01-01 10:00:03 ERROR Database connection failed
# 2023-01-01 10:00:05 ERROR Connection timeout
# 2023-01-01 10:00:06 WARNING Low memory
# 2023-01-01 10:00:08 CRITICAL System failure
# 2023-01-01 10:00:10 ERROR Invalid input

# Error count variable
my $total_errors = 5;
print "Total errors found in log: $total_errors\n";
