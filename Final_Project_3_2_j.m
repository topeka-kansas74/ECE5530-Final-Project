%% Final Project - Section 3.1 part j - Sam Bailey

%% j)
% So for this one we just need to follow the exact same procedure, but
% we've got a different image to decode. So we can reuse a lot of the same
% code from the previous parts, but skip the graphs.

% Read in the barcode
image = imread('OFFv3.png');

% Get the middle row value by finding median and rounding if even number
middleRow = round(size(image,1)/2);

% Fill xn with just the middle row values
xn = double(image(middleRow,:));
N = length(xn);

% Initialize empty filter output
y = zeros(1,N);

% Run the filter
for n = 2:N
    y(n) = xn(n) - xn(n-1);
end


% Set a threshhold variable to mess with and compare to the magnitude of y
thresh = 0.3;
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

% Calculated successive differences between edge locations
delta_n = zeros(1,length(l)-1);
for n = 1:length(l)-1
    delta_n(n) = l(n+1) - l(n);
end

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


% Calculate the width of each barcode using the total distance of each
% width and the basic width and rounding. 
    widths = zeros(1,59);
    for j = 1:59
        widths(j) = round(distances(j) / theta1);
    end

% Decode into digits using the decodeUPC builit in function as instructed. 
    decoded = decodeUPC(widths);

    validDecode = 1;
    for k = 1:12
        % If there isn't a valid decode for a digit, decodeUPC throws a -1
        % in, so we can check if the decode is valid by checking if any of
        % the 12 digits have a -1.
        if decoded(k) == -1
            validDecode = 0;
        end
    end
    
% If the decode is valid, assign the valid decode to a new variable to show
    if validDecode == 1
        correct_decode = decoded;
    end

end

% Show the valid decode
    correct_decode

% Show the basic width after the for-loop
    theta1
