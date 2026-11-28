%% DSP Final Project - Section 3.1.2
% Worst-Case Error

%% Recreate the original and restored signals

% Original input signal
n = 0:100;
xx = 256*(rem(n,50) < 10);

% Filter 1: w[n] = x[n] - 0.9x[n-1]
b1 = [1, -0.9];
ww = firfilt(b1,xx);

% Filter 2: restoration filter
r = 0.9;
M = 22;
b2 = r.^(0:M);
yy = firfilt(b2,ww);

%% a

% Compare the signals over 0 <= n < 50
error_signal = yy(1:50) - xx(1:50);

% Find the largest magnitude of the error
worst_error = max(abs(error_signal));

fprintf('Worst-case error: %.2f\n',worst_error)

%% b

% The worst-case error is approximately 22.69.
% The restoration filter recovers the original pulses, but a small
% delayed negative pulse remains. Therefore, the restoration is
% approximate rather than perfect.
%
% Whether an error can be seen depends on the plot's scale, size, and
% resolution. An error of a few units or less would be harder to see
% on a plot with an amplitude scale around 256.