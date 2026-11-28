%% DSP Final Project - Section 3.1.1
% Restoration Filter

%% Recreate the input signal and Filter 1

% Original input signal
n = 0:100;
xx = 256*(rem(n,50) < 10);

% Filter 1: w[n] = x[n] - 0.9x[n-1]
b1 = [1, -0.9];

% Apply Filter 1
ww = firfilt(b1,xx);
nw = 0:length(ww)-1;

%% a

% Define Filter 2 using r = 0.9 and M = 22
r = 0.9;
M = 22;
b2 = r.^(0:M);

% Apply Filter 2 to w[n]
yy = firfilt(b2,ww);
ny = 0:length(yy)-1;

%% b

figure(1)

subplot(2,1,1)
stem(nw,ww,'filled')
xlim([0 75])
title('Filtered Signal w[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(2,1,2)
stem(ny,yy,'filled')
xlim([0 75])
title('Restored Signal y[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

% The restoration filter brings back the original rectangular pulses.
% A small negative pulse remains after each original pulse, so the
% restoration is close but not perfect.

%% c

% Calculate the error over 0 <= n < 50
n_error = 0:49;
error_signal = yy(1:50) - xx(1:50);

figure(2)
stem(n_error,error_signal,'filled')
title('Restoration Error y[n] - x[n]')
xlabel('Time Index n')
ylabel('Error Amplitude')
grid on

% The error is approximately zero except from n = 23 to n = 32,
% where it is approximately -22.69.