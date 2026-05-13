# Broadening the RISC-V Code Base: Conway's Game of Life

## Overview
This repository contains my submission for the "Broadening the RISC-V High Precision Code Base and Reach" coding challenge. I chose to implement **Conway's Game of Life** to demonstrate cellular automaton rules and programmatic iteration.

The program is written entirely in **Perl** and executes a terminal-based ASCII animation of a "Glider" pattern moving across a 15x30 grid.

## Core Concepts Demonstrated
As requested by the prompt, the code contains detailed comments highlighting the core computer science concepts:
* **Iteration:** The main game loop (`for my $gen (1 .. 40)`) demonstrates standard iteration, driving the simulation forward frame-by-frame.
* **Nested Iteration:** A nested loop structure is used to iterate through the 2D grid matrix and calculate the neighbor states for every individual cell simultaneously.

## How to Run
This program relies on standard Perl, which is pre-installed on most Unix/Linux systems. 

To execute the simulation, open a terminal, navigate to the directory containing the file, and run:
```bash
perl life.pl
