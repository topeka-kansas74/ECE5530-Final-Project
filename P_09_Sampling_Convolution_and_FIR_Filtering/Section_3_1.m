%% DSP Final Project - Section 3.1
% Deconvolution Experiment for 1-D Filters

%% a

% Generate the input signal for n = 0 to 100
n = 0:100;
xx = 256*(rem(n,50) < 10);

% Define the filter coefficients
bb = [1, -0.9];

% Apply the FIR filter using firfilt
ww = firfilt(bb,xx);

% Create the time index for the output
nw = 0:length(ww)-1;

% Plot the input and filtered output
figure(1)

subplot(2,1,1)
stem(n,xx,'filled')
xlim([0 75])
title('Input Signal x[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(2,1,2)
stem(nw,ww,'filled')
xlim([0 75])
title('Filtered Signal w[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

%% b

input_length = length(xx);
filter_length = length(bb);
output_length = length(ww);

fprintf('Input length: %d samples\n', input_length)
fprintf('Filter length: %d coefficients\n', filter_length)
fprintf('Output length: %d samples\n', output_length)

% The input signal has 101 samples and the filter has 2 coefficients.
% The output length is 101 + 2 - 1 = 102 samples.
% The output is one sample longer because the filter includes a
% one-sample delay.

