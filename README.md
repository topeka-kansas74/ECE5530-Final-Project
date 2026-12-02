# FIR Filters and Their Applications

**ECE 5530 Final Project | Group 4**  
University of Utah, Department of Electrical and Computer Engineering

## Team members

- Sam Bailey
- Maxwell DeHart
- Nana Ogawa
- Nene Ogawa

## Project overview

This project explores finite impulse response (FIR) filters and convolution using MATLAB. We investigate how filters can distort and restore signals and images, create an audio echo, detect edges, and help decode a UPC barcode.

## Project sections and published results

| Lab and section | Topic | Team member | Published results |
| --- | --- | --- | --- |
| P-09, 3.1 | Deconvolution experiment for 1-D filters and echo | Maxwell DeHart | [View results](LabP9_Exercise3.1/html/main.html) |
| P-09, 3.2 | Cascading two systems and image restoration | Nana Ogawa | [View results](LabP9_Exercise3.2/html/main.html) |
| P-10, 3.1 | Finding edges with a first-difference filter | Nene Ogawa | [View results](LabP10_Exercise3.1/main.html) |
| P-10, 3.2 | Barcode detection and decoding | Sam Bailey | [View results](LabP10_Exercise3.2/main.html) |

The links above are intended to display the published MATLAB HTML on the project website. Each HTML file uses PNG images in its own folder; keep those images alongside it.

## Running the code

1. Download or clone the repository and open MATLAB.
2. Set MATLAB's Current Folder to the exercise folder you want to run.
3. Open that folder's `main.m` and run the entire script.
4. Review the figures and Command Window output. For section P-09 3.1, enable audio to hear the original and echo clips.

Each exercise folder has a `README.txt` with its specific files and run instructions. Keep each script's input files and any provided functions in the same folder or on the MATLAB path. Dependencies include `firfilt.m` and `labdat.mat` for P-09 3.1, `echart.mat` for P-09 3.2, and the barcode images and supplied `decodeUPC.p` for P-10 3.2.

## Main results

- The 1-D restoration filter approximately recovered the original rectangular signal; the largest error magnitude over the tested interval was about 22.69, or 8.9% of the original pulse amplitude.
- A delayed copy of speech was added to create an echo with a 0.2-second delay and a relative amplitude of 0.9.
- Cascaded filters were used to distort and restore an image, and different restoration filter lengths were compared.
- A first-difference filter located edges in a signal, and detected transitions were used to estimate barcode widths for UPC decoding.

## Project materials

The exercise folders contain the MATLAB scripts, input data, published HTML, and figures used in this project. The project poster presents the methods and results visually.

The `firfilt.m` function and the lab data and decoder are associated with the DSP First lab materials. The relevant labs are P-09, *Sampling, Convolution, and FIR Filtering*, and P-10, *Edge Detection in Images: UPC Decoding*.
