#!/usr/bin/perl

use strict;
use warnings;
use Carp qw(croak);

my($expression)=$ARGV[0];
my($file)=$ARGV[1];

open(my $fh,"<",$file) || croak("unable to open file [$file]");
my($line);
while($line=<$fh>) {
	if($line=~/(?-x:$expression)/x) {
		print($line);
	}
}
close($fh) || croak("unable to close file [$file]");
