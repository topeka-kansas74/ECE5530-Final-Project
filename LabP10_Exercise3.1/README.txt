DSP Final Project - Lab P-10, Section 3.1
Finding Edges with a First-Difference Filter

This section applies a first-difference FIR filter to a generated signal,
uses a threshold to detect transitions, and finds the edge locations.

FILES
- main.m: MATLAB script that creates the signal and performs the
  filtering and edge detection.
- main.html: published code, explanations, and output.
- main_01.png and main_02.png: published plots.

HOW TO RUN
1. Open MATLAB and set the Current Folder to LabP10_Exercise3.1.
2. Open main.m and click Run. The script creates
   the signal, filters it, displays lengths, and produces edge plots.
3. Open main.html in a web browser to view the published
   results. Keep the PNG files alongside the HTML file.

The published code creates its input signal directly and uses MATLAB's
conv function for convolution. No external data file is used in that code.
