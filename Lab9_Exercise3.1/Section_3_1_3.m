%% DSP Final Project - Section 3.1.3
% An Echo Filter

%% a

fs = 8000;           % Sampling frequency in samples/second
delay_time = 0.2;    % Echo delay in seconds
r = 0.9;             % Echo strength

P = delay_time*fs;   % Delay in samples

fprintf('Echo strength r = %.1f\n',r)
fprintf('Echo delay P = %d samples\n',P)

%% b

% First coefficient is 1; last coefficient is 0.9.
b_echo = [1, zeros(1,P-1), r];

fprintf('Filter length = %d coefficients\n',length(b_echo))

% The filter adds a delayed copy of the original signal.
% The copy is delayed by 1600 samples, or 0.2 seconds.
% Its amplitude is 90 percent of the original signal.

%% c

% Load the provided speech signal x2
load('labdat.mat','x2')

% Apply the echo filter
speech_echo = firfilt(b_echo,x2);

% Play the original speech
disp('Playing original speech...')
soundsc(x2,fs)

% Wait for the original speech to finish
pause(length(x2)/fs + 1)

% Play the speech with the echo
disp('Playing speech with echo...')
soundsc(speech_echo,fs)

% The filtered signal contains the original speech plus a delayed copy.
% The delayed copy starts 0.2 seconds later and has 90% of the
% original signal's amplitude.

%% Save audio clips for the presentation

% Use the same scaling for both clips to prevent clipping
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