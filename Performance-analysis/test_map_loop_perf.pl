#!/usr/bin/env perl
use v5.28;
use strict;
use warnings;
use Data::Dumper;

if (!@ARGV) {
    die "$0 0 .. 7
    0: postfix for
    4: C-style for, assign
    5: foreach, assign
    6: map
    7: foreach, push
    ";
}
    my $n = $ARGV[0];
    my $b1=$n>>2;
    my $b2=$n>>1 & 0x1;
    my $b3 = $n & 0x1;
    #    die "$n: $b1 $b2 $b3\n";
if ($b1) {
    if ($b2) {
        if ($b3) {
            # 2.6 s/1.5s 
            print "for/push\n";
            my @res=();
            my @src=();

            for my $elt  (1..10_000_000) {
                push @src, $elt;
            }

            for my $elt  (@src) {
                push @res, 2*$elt+1;
            }

        } else {
            # 3.3s/2.0s 
            print "map\n";
            my @src = map {$_} (1 .. 10_000_000);
            my @res = map {2*$_+1} @src;

        }
    } else {
        if ($b3) {
            # 3.8s/2.1s
            print "for/assign\n";
            my @res=();
            my @src=();

            for my $idx  (0..10_000_000-1) {
                my $elt=$idx+1;
                $src[$idx] = $elt;
            }

            for my $idx  (0..10_000_000-1) {
                my $elt=$src[$idx];
                $res[$idx] = 2*$elt+1;
            }
        } else {
            # 4.4s/2.5
            print "C-for/assign\n";
            my @res=();
            my @src=();
            #my $idx=0;
            for (my $idx=0;$idx<10_000_000;++$idx) {
                my $elt=$idx+1;
                $src[$idx] = $elt;
            }
            #   $idx=0;
            for (my $idx=0;$idx<10_000_000;++$idx) {
                my $elt=$src[$idx];
                $res[$idx] = 2*$elt+1;
            }
        }
    }
} else {
    # 2.5s/1.46s 
    print "postfix for/push\n";
    my @src = ();
    my @res=();
    push @src, $_ for 1 .. 10_000_000;
    push @res, 2*$_+1 for @src;

}
