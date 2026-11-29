%% Final Project - Section 3.2 - Sam Bailey

%% a)
% Read in the barcode
image = imread('HP110v3.png');

% Get the middle row value by finding median and rounding if even number
middleRow = round(size(image,1)/2);

% Fill xn with just the middle row values
xn = double(image(middleRow,:));
N = length(xn);

%% b)
% First difference FIR filter

% Initialize empty filter output
y = zeros(1,N);

% Run the filter
for n = 2:N
    y(n) = xn(n) - xn(n-1);
end

% x and y stem plots with subplot
figure;
subplot(2,1,1);
stem(xn);
title('x(n)')
xlabel('n'); 
ylabel('x(n)');
legend('x(n)');


subplot(2,1,2);
stem(y);
title('y(n)')
xlabel('n');
ylabel('y(n)');
legend('y(n)');
% As you can see the non-zero y values occur where the x 
% changes, which is like when the barcode changes.

%% c)
% Set a threshhold variable to mess with and compare to the magnitude of y
thresh = 0.3;
% I can play around with the thresh value, but ultimately went with a value that let
% the code compile.
threshhold = thresh*max(abs(y));

% Empty array for filling with 1s and 0s
d = zeros(1,N);
for n = 1:N
    if abs(y(n)) > threshhold
        % If the magintude of y exceeds the threshhold, fill a 1
        d(n) = 1;
    end
end

% Find gets the locations of detected edges where the 1s are
l = find(d);

% Plotting the stem plot of edge locations
figure;
stem(l);
title('Detected edge locations');
xlabel('n'); 
ylabel('l(n)');


%% d) 
% Calculated successive differences between edge locations
delta_n = zeros(1,length(l)-1);
for n = 1:length(l)-1
    delta_n(n) = l(n+1) - l(n);
end

% Plotting the stem plots of edge locations and differences between edge
% locations
figure;
subplot(2,1,1);
stem(l);
title('Detected edge locations');
xlabel('n'); 
ylabel('l(n)');

subplot(2,1,2);
stem(delta_n);
title('Differences between edge locations');
xlabel('n'); 
ylabel('\Delta(n)');

% As you can see in the plot of delta_n, there are approximately 4
% different heights that represent the differences between edge locations.
% 
% Each distinct height represents a different barcode width because it's the
% distance (difference) between each edge location. Therefore, there are 4
% different barcode widths in this barcode.

%% e) 

% Okay, so the UPC barcode (12-digit barcode) is delimited by
% black-white-black unit width at the front and end of the barcode, so we
% have 6 basic width there.
% 
% It also has a black-white-black-white-black unit width in the middle
% between the 6th and 7th digits of the barcode, so we have an additional 5
% basic width there.
%
% Each digit in the barcode adds to 7 unit width and we have 12 digits, so
% we have 84 basic width for all of the digits themselves.
%
% Adding all of the basic widths together we get 6 + 5 + 84 = 95 basic
% width for every UPC/12-digit barcode.

%% f) 

% Hold a variable for the valid decode available
correct_decode = zeros(1,12);

% Try every window of 59 consecutive distances 
for startIndex = 1:length(delta_n)-58
    distances = delta_n(startIndex:startIndex+58);

% Sum the total distances across the barcode
    totalDistance = 0;
    for j = 1:59
        totalDistance = totalDistance + distances(j);
    end
% Find the basic width by dividing by 95 using part e logic.
    theta1 = totalDistance / 95;

%% g)
% Calculate the width of each barcode using the total distance of each
% width and the basic width and rounding. 
    widths = zeros(1,59);
    for j = 1:59
        widths(j) = round(distances(j) / theta1);
    end

%% h) 
% Decode into digits using the given decodeUPC function as instructed. 
%
% I'm using evalc to prevent ssbeg from the decodeUPC function from being
% printed to console because it was clogging up my html file pretty
% heavily.
evalc('decoded = decodeUPC(widths);');

    validDecode = 1;
    for k = 1:12;
        % If there isn't a valid decode for a digit, decodeUPC throws a -1
        % in, so we can check if the decode is valid by checking if any of
        % the 12 digits have a -1.
        if decoded(k) == -1;
            validDecode = 0;
        end
    end
    
% If the decode is valid, assign the valid decode to a new variable to show
    if validDecode == 1;
        correct_decode = decoded;
    end
end
    
%% i)
% Show the valid decode
    correct_decode
% The image has the number 8 82780 45016 5, so we should be good.

% Show the basic width after the for-loop
    theta1

%% j)
% So for this one we just need to follow the exact same procedure, but
% we've got a different image to decode. So we can reuse a lot of the same
% code from the previous parts, but skip the graphs. I'll simply append
% most variables with '_j' for diffrentiation. 

% Read in the barcode
image_j = imread('OFFv3.png');

% Get the middle row value by finding median and rounding if even number
middleRow_j = round(size(image_j,1)/2);

% Fill xn with just the middle row values
xn_j = double(image_j(middleRow_j,:));
N_j = length(xn_j);

% Initialize empty filter output
y_j = zeros(1,N_j);

% Run the filter
for n = 2:N_j
    y_j(n) = xn_j(n) - xn_j(n-1);
end


% Set a threshhold variable to mess with and compare to the magnitude of y
thresh_j = 0.3;
threshhold_j = thresh_j*max(abs(y_j));

% Empty array for filling with 1s and 0s
d_j = zeros(1,N_j);
for n = 1:N_j
    if abs(y_j(n)) > threshhold_j
        % If the magintude of y exceeds the threshhold, fill a 1
        d_j(n) = 1;
    end
end

% Find gets the locations of detected edges where the 1s are
l_j = find(d_j);

% Calculated successive differences between edge locations
delta_n_j = zeros(1,length(l_j)-1);
for n = 1:length(l_j)-1
    delta_n_j(n) = l_j(n+1) - l_j(n);
end

% Hold a variable for the valid decode available
correct_decode_j = zeros(1,12);

% Try every window of 59 consecutive distances 
for startIndex = 1:length(delta_n_j)-58
    distances_j = delta_n_j(startIndex:startIndex+58);

    % Sum the total distances across the barcode
    totalDistance_j = 0;
    for j = 1:59
        totalDistance_j = totalDistance_j + distances_j(j);
    end
    % Find the basic width by dividing by 95 using part e logic.
    theta1_j = totalDistance_j / 95;


    % Calculate the width of each barcode using the total distance of each
    % width and the basic width and rounding. 
    widths_j = zeros(1,59);
    for j = 1:59
        widths_j(j) = round(distances_j(j) / theta1_j);
    end

% Decode into digits using the given decodeUPC function as instructed. 
%
% I'm using evalc to prevent ssbeg from the decodeUPC function from being
% printed to console because it was clogging up my html file pretty
% heavily.
evalc('decoded_j = decodeUPC(widths_j);');

    validDecode_j = 1;
    for k = 1:12
        % If there isn't a valid decode for a digit, decodeUPC throws a -1
        % in, so we can check if the decode is valid by checking if any of
        % the 12 digits have a -1.
        if decoded_j(k) == -1
            validDecode_j = 0;
        end
    end

    % If the decode is valid, assign the valid decode to a new variable to show
    if validDecode_j == 1
        correct_decode_j = decoded_j;
    end

end

% Show the valid decode
correct_decode_j

% Show the basic width after the for-loop
theta1_j
