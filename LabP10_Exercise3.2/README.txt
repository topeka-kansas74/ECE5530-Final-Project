DSP Final Project - Lab P-10, Section 3.2
Bar Code Detection and Decoding

This section locates barcode edges, estimates the widths of bars and
spaces, and uses the supplied decoder to process two barcode images.

FILES
- main.m: MATLAB script for the barcode experiments.
- HP110v3.png and OFFv3.png: input barcode images.
- decodeUPC.p: supplied decoder used by the script.
- main.html and associated PNG images: published code and plots.

HOW TO RUN
1. Open MATLAB and set the Current Folder to LabP10_Exercise3.2.
2. Confirm that main.m, decodeUPC.p, HP110v3.png, and OFFv3.png are in
   that folder or accessible on the MATLAB path.
3. Open main.m and click Run. The script displays figures and decoded
   digits and prints estimated width values in the Command Window.
4. Open main.html in a web browser to view the published results. Keep
   the generated plot PNG files next to the HTML file.

The decoder is supplied as a MATLAB p-code file for this lab. The input
barcode images and the decoder must be included so the script can run.
