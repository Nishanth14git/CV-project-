% Speed Limit Sign Detection using MATLAB
% Core image-processing pipeline for the CV mini-project.
% Input: images/input/original-road-image.jpg

clear;
clc;
close all;

% 1. Locate the project root and load the input image
scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(scriptFolder);
imagePath = fullfile(projectRoot, 'images', 'input', 'original-road-image.jpg');

if ~isfile(imagePath)
    error(['Input image not found: ' imagePath newline ...
        'Place the road photograph at images/input/original-road-image.jpg.']);
end

I = imread(imagePath);
if size(I, 3) == 1
    I = repmat(I, 1, 1, 3);
end
I = im2double(I);

% 2. Extract and display RGB channels
R = I(:,:,1);
G = I(:,:,2);
B = I(:,:,3);

figure('Name', 'RGB Channel Exploration');
subplot(2,2,1);
imshow(I);
title('Original Road Image');
subplot(2,2,2);
imshow(R);
title('Red Channel');
subplot(2,2,3);
imshow(G);
title('Green Channel');
subplot(2,2,4);
imshow(B);
title('Blue Channel');

% 3. Create an RGB red-region mask
redMask = R > 0.4 & R > 1.3*G & R > 1.3*B;

figure('Name', 'RGB Red Mask');
imshow(redMask);
title('RGB Red Mask');

% 4. Create an HSV mask for comparison
hsvImage = rgb2hsv(I);
H = hsvImage(:,:,1);
S = hsvImage(:,:,2);
V = hsvImage(:,:,3);

hsvMask = (H < 0.05 | H > 0.95) & S > 0.4 & V > 0.2;

figure('Name', 'RGB vs HSV Comparison');
subplot(1,2,1);
imshow(redMask);
title('RGB Mask');
subplot(1,2,2);
imshow(hsvMask);
title('HSV Mask');

% 5. Clean the RGB mask using morphological operations
se = strel('disk', 3);
cleanMask = imopen(redMask, se);
cleanMask = imclose(cleanMask, se);

figure('Name', 'Cleaned RGB Mask');
imshow(cleanMask);
title('Cleaned RGB Mask');

% 6. Find connected components and measure their properties
CC = bwconncomp(cleanMask);
stats = regionprops(CC, 'Area', 'BoundingBox');

% 7. Filter candidate regions and draw bounding boxes
figure('Name', 'Speed Limit Sign Candidate Detection');
imshow(I);
hold on;

candidateCount = 0;
for k = 1:CC.NumObjects
    area = stats(k).Area;
    box = stats(k).BoundingBox;
    width = box(3);
    height = box(4);
    aspectRatio = width / height;

    if area > 1000 && width > 30 && height > 30 && ...
            aspectRatio > 0.85 && aspectRatio < 1.2
        rectangle('Position', box, ...
            'EdgeColor', 'g', ...
            'LineWidth', 2);
        candidateCount = candidateCount + 1;
    end
end

if candidateCount == 0
    title('No Candidate Passed the Selected Filters');
else
    title('Candidate Speed Limit Sign Regions');
end
hold off;

fprintf('Connected components examined: %d\n', CC.NumObjects);
fprintf('Candidate regions displayed: %d\n', candidateCount);

% 8. Apply Canny edge detection to the grayscale image
grayImage = rgb2gray(I);
edges = edge(grayImage, 'Canny');

figure('Name', 'Canny Edge Detection');
subplot(1,2,1);
imshow(I);
title('Original Road Image');
subplot(1,2,2);
imshow(edges);
title('Canny Edge Detection');

% Notes:
% - Thresholds and geometric filters are experimental values for the
%   demonstrated image; they are not universal.
% - This script detects candidate red regions, not sign meaning.
% - OCR is not implemented. The visible number in the example image is
%   not automatically recognised by this script.
