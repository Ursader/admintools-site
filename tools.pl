# Prints the tool list as HTML. Usage: perl tools.pl path/to/crates/app/src/catalog.rs
use strict; use warnings; use utf8; use open qw(:std :utf8);
my %name=(NET=>'Network',WEB=>'Internet and email',AD=>'Active Directory',PC=>'Computers',AZ=>'Azure and Entra',UTIL=>'Utilities',CL=>'Client');
my %kind=(computer=>'PC',domain=>'AD',cloud=>'AZ'); my %all;
sub h { my $t=shift; $t=~s/&/&amp;/g; $t=~s/</&lt;/g; $t=~s/"/&quot;/g; $t }
my $s=qr/"((?:[^"\\]|\\.)*)"/;
while(<>){
  next unless /^\s+(?:Tool \{.*?\.\.)?(tool|ask|computer|domain|cloud)\("[\w-]+", $s, (?:(\w+), )?'[^']+', $s, (.*)/;
  my($f,$t,$c,$a,$rest)=($1,$2,$3,$4,$5); $c//=$kind{$f};
  my @more=$rest=~/$s/g; my $also=$f eq 'ask'?$more[1]:$more[0];
  push @{$all{$c}},[$t,$a,$also//''];
}
my $n=0;
for my $c (qw(NET WEB AD PC AZ UTIL CL)){
  my @t=@{$all{$c}}; $n+=@t;
  print qq(<section class="group" data-name="$name{$c}"><h3>$name{$c} <span>).@t.qq(</span></h3><ul>\n);
  print qq(<li data-also=").h($_->[2]).qq("><b>).h($_->[0]).qq(</b> ).h($_->[1]).qq(</li>\n) for @t;
  print "</ul></section>\n";
}
print STDERR "$n tools\n";
