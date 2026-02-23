clc; clear all; 
img = imread('/MATLAB Drive/ImagePixelCounter/uCT image 2 mit.tif');  

% Handle multi-plane grayscale or RGB
if ndims(img) == 3
    if size(img, 3) == 3
    elseif size(img, 3) > 3
        img = img(:, :, 1);
    else
        img = img(:, :, 1);
    end
end

imshow(img); hold on;
title('Select START and END points for the horizontal line');

 % User input (click two points)
    [x, y] = ginput(2);

    % Round to nearest pixel coordinates
    x1 = round(x(1));
    x2 = round(x(2));
    y_fixed = round((y(1) + y(2)) / 2); % fixed y for horizontal line
    y1 = y_fixed;
    y2 = y_fixed;

    % Ensure x1 < x2
    if x1 > x2
        [x1, x2] = deal(x2, x1);
    end

    % Calculate number of pixels (horizontal only)
    num_pixels = x2 - x1 + 1;

    % Calculate length in cm
    pixel_size_cm = 0.01;
    length_cm = num_pixels * pixel_size_cm;

    % Calculate real size of the object (for uCT parameters specified)
    SDD=52.1; % in cm
    SSD=15; % in cm
    true_size = (length_cm/SDD)*SSD;

    % Visual feedback
    plot(x, y, 'bo', 'MarkerSize', 8, 'LineWidth', 1.5); 
    plot([x1 x2], [y1 y2], 'r-', 'LineWidth', 2); 

    % Display output
    fprintf('Number of horizontal pixels: %d\n', num_pixels);
    fprintf('Length in cm: %.3f cm\n', true_size);

