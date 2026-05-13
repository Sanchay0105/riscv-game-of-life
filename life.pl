#!/usr/bin/perl
use strict;
use warnings;
use Time::HiRes qw(sleep); # needed this to make the sleep time less than 1 full second

# define board size
my $rows = 15;
my $cols = 30;
my @grid;

# fill initial grid with all dead cells (0)
for my $r (0 .. $rows-1) {
    for my $c (0 .. $cols-1) {
        $grid[$r][$c] = 0;
    }
}

# manually plotting a "glider" pattern to test if movement works
$grid[1][2] = 1;
$grid[2][3] = 1;
$grid[3][1] = 1;
$grid[3][2] = 1;
$grid[3][3] = 1;

# =========================================================
# DEMONSTRATING ITERATION: 
# This main loop drives the whole game forward frame by frame
# =========================================================
for my $gen (1 .. 40) {
    
    system("clear"); # wipe terminal to create animation effect
    print "Conway's Game of Life | Generation: $gen\n";

    # draw the current state of the board
    for my $r (0 .. $rows-1) {
        for my $c (0 .. $cols-1) {
            # use [] for alive and . for dead so it's easier to see
            print $grid[$r][$c] ? "[]" : ". ";
        }
        print "\n";
    }

    # create a blank grid for the next frame so we don't mess up current math
    my @next_grid;
    
    # iterate through every single x,y coordinate on the board
    for my $r (0 .. $rows-1) {
        for my $c (0 .. $cols-1) {
            
            my $alive_neighbors = 0;
            
            # look around the current cell in a 3x3 square
            for my $i (-1 .. 1) {
                for my $j (-1 .. 1) {
                    next if ($i == 0 && $j == 0); # skip counting the cell itself
                    
                    my $nr = $r + $i;
                    my $nc = $c + $j;
                    
                    # make sure we don't check outside the array bounds!
                    if ($nr >= 0 && $nr < $rows && $nc >= 0 && $nc < $cols) {
                        $alive_neighbors += $grid[$nr][$nc];
                    }
                }
            }

            # apply standard Conway rules
            if ($grid[$r][$c] == 1 && ($alive_neighbors < 2 || $alive_neighbors > 3)) {
                $next_grid[$r][$c] = 0; # dies
            } elsif ($grid[$r][$c] == 0 && $alive_neighbors == 3) {
                $next_grid[$r][$c] = 1; # is born
            } else {
                $next_grid[$r][$c] = $grid[$r][$c]; # stays exactly the same
            }
        }
    }
    
    # overwrite old board with the newly calculated one
    @grid = @next_grid; 
    
    sleep(0.15); # wait a bit before next loop
}
