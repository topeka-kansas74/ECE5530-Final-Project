%% DSP Final Project - Section 3.1
% Deconvolution Experiment for 1-D Filters
% Requires firfilt.m and labdat.mat on the MATLAB path or in the current folder.

%% 3.1(a) - Filter the input signal
% The filter subtracts 90% of the previous input sample from the current
% sample. At a rising edge w[n] = 256; while the input stays at 256,
% w[n] = 256 - 0.9(256) = 25.6. At a falling edge, w[n] = -230.4.
n = 0:100;
xx = 256*(rem(n,50) < 10);
bb = [1, -0.9];
ww = firfilt(bb,xx);
nw = 0:length(ww)-1;

figure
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

%% 3.1(b) - Output length
% The output length is 101 + 2 - 1 = 102 samples. It is one sample
% longer because the filter includes a one-sample delay.
input_length = length(xx);
filter_length = length(bb);
output_length = length(ww);
fprintf('Input length: %d samples\n',input_length)
fprintf('Filter length: %d coefficients\n',filter_length)
fprintf('Output length: %d samples\n',output_length)

%% 3.1.1(a) - Apply the restoration filter
% Filter 2 uses r = 0.9 and M = 22.
r = 0.9;
M = 22;
b2 = r.^(0:M);
yy = firfilt(b2,ww);
ny = 0:length(yy)-1;

%% 3.1.1(b) - Plot w[n] and y[n]
% The restoration filter brings back the rectangular pulses, but a
% small negative delayed pulse remains, so restoration is not perfect.
figure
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

%% 3.1.1(c) - Restoration error
% Over 0 <= n < 50, the error is approximately zero except from
% n = 23 to n = 32, where it is approximately -22.69.
n_error = 0:49;
error_signal = yy(1:50) - xx(1:50);
figure
stem(n_error,error_signal,'filled')
title('Restoration Error y[n] - x[n]')
xlabel('Time Index n')
ylabel('Error Amplitude')
grid on

%% 3.1.2(a) - Worst-case error
% Use the absolute value to find the largest error in either direction.
worst_error = max(abs(error_signal));
fprintf('Worst-case error: %.2f\n',worst_error)

%% 3.1.2(b) - Interpretation
% The largest error magnitude is approximately 22.69. The original
% pulses are recovered, but a small delayed negative pulse remains.
% Whether the error is visible depends on the plot's scale, size, and
% resolution. An error of a few units or less would be harder to see on
% a plot with an amplitude scale around 256.

%% 3.1.3(a) - Echo parameters
fs = 8000;           % Sampling frequency in samples/second
delay_time = 0.2;    % Echo delay in seconds
r = 0.9;             % Echo strength
P = delay_time*fs;   % Delay in samples
fprintf('Echo strength r = %.1f\n',r)
fprintf('Echo delay P = %d samples\n',P)

%% 3.1.3(b) - Echo filter coefficients
% The first coefficient is 1 and the last is 0.9; the 1599 in between
% are zero. The delayed copy is 1600 samples later and 90% as strong.
b_echo = [1, zeros(1,P-1), r];
fprintf('Filter length = %d coefficients\n',length(b_echo))

%% 3.1.3(c) - Filter and play speech
% The output is the original speech plus a delayed, scaled copy.
load('labdat.mat','x2')
speech_echo = firfilt(b_echo,x2);
disp('Playing original speech...')
soundsc(x2,fs)
pause(length(x2)/fs + 1)
disp('Playing speech with echo...')
soundsc(speech_echo,fs)

%% Save audio clips for the presentation
% Use the same scaling for both clips to prevent clipping.
peak = max([abs(x2(:)); abs(speech_echo(:))]);
if peak > 0
    original_audio = 0.95 * x2(:) / peak;
    echo_audio = 0.95 * speech_echo(:) / peak;
else
    original_audio = x2(:);
    echo_audio = speech_echo(:);
end
audiowrite('original_speech.wav',original_audio,fs)
audiowrite('speech_with_echo.wav',echo_audio,fs)
disp('Audio clips saved in the current folder.')
