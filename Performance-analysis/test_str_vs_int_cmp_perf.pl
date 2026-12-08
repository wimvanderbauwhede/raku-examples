#!/usr/bin/env perl
use v5.28;
use strict;
use warnings;
my $VER = $ARGV[0];
my $str = '*';
my $c=42;
my $count=0;
# int: 4.6 string: 5.3
if($VER==1) {
    for my $i (1..100_000_000) {
        if ($str eq '*') {
            $count+=$i;
        };
    }
} else {
    for my $i (1..100_000_000) {
        if ($c == 42) {
            $count+=$i;
        };
    }
}
say $count;
