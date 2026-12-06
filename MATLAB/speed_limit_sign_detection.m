% SPEED LIMIT SIGN CANDIDATE DETECTION USING MATLAB
% Classical computer-vision pipeline:
% RGB/HSV segmentation -> morphology -> connected components ->
% geometric filtering -> bounding-box visualisation -> Canny edges.
%
% The script reads the supplied WebP image. If your MATLAB release cannot
% read WebP, convert the image to PNG and change inputFile below to .png.

clear; clc; close all;

%% 1. Resolve project paths
scriptFolder = fileparts(mfilename('fullpath'));
projectRoot = fileparts(scriptFolder);
inputFolder = fullfile(projectRoot, 'images', 'input');
outputRoot = fullfile(projectRoot, 'results');

inputFile = 'original-road-image.webp';
imagePath = fullfile(inputFolder, inputFile);

if ~isfile(imagePath)
    error('Input image not found: %s', imagePath);
end

% Create output folders if they do not exist.
outputFolders = { ...
    fullfile(outputRoot, 'masks'), ...
    fullfile(outputRoot, 'detections')};
for i = 1:numel(outputFolders)
    if ~isfolder(outputFolders{i})
        mkdir(outputFolders{i});
    end
end

%% 2. Read and prepare image
try
    Iraw = imread(imagePath);
catch ME
    error(['MATLAB could not read the WebP input. Convert it to PNG, ' ...
        'save it as images/input/original-road-image.png, and update ' ...
        'inputFile in this script. Original error: ' ME.message]);
end

if ndims(Iraw) == 2
    Iraw = repmat(Iraw, 1, 1, 3);
elseif size(Iraw, 3) > 3
    Iraw = Iraw(:, :, 1:3);
end
I = im2double(Iraw);

%% 3. Explore RGB channels
R = I(:, :, 1);
G = I(:, :, 2);
B = I(:, :, 3);

figRGB = figure('Name', 'RGB Channel Exploration', 'Color', 'w');
subplot(2, 2, 1); imshow(I); title('Original Image');
subplot(2, 2, 2); imshow(R); title('Red Channel');
subplot(2, 2, 3); imshow(G); title('Green Channel');
subplot(2, 2, 4); imshow(B); title('Blue Channel');
saveas(figRGB, fullfile(outputRoot, 'detections', 'rgb-channel-exploration.png'));

%% 4. RGB and HSV red segmentation
redMask = R > 0.4 & R > 1.3 * G & R > 1.3 * B;

hsvImage = rgb2hsv(I);
H = hsvImage(:, :, 1);
S = hsvImage(:, :, 2);
V = hsvImage(:, :, 3);
hsvMask = (H < 0.05 | H > 0.95) & S > 0.4 & V > 0.2;

figRGBMask = figure('Name', 'RGB Red Mask', 'Color', 'w');
imshow(redMask); title('RGB Red Mask');
saveas(figRGBMask, fullfile(outputRoot, 'masks', 'rgb-red-mask.png'));

figHSVMask = figure('Name', 'HSV Red Mask', 'Color', 'w');
imshow(hsvMask); title('HSV Red Mask');
saveas(figHSVMask, fullfile(outputRoot, 'masks', 'hsv-red-mask.png'));

figCompare = figure('Name', 'RGB vs HSV Comparison', 'Color', 'w');
subplot(1, 2, 1); imshow(redMask); title('RGB Mask');
subplot(1, 2, 2); imshow(hsvMask); title('HSV Mask');
saveas(figCompare, fullfile(outputRoot, 'masks', 'rgb-vs-hsv-comparison.png'));

%% 5. Morphological cleanup
se = strel('disk', 3);
cleanMask = imopen(redMask, se);
cleanMask = imclose(cleanMask, se);

figClean = figure('Name', 'Cleaned RGB Mask', 'Color', 'w');
imshow(cleanMask); title('Cleaned RGB Mask');
saveas(figClean, fullfile(outputRoot, 'masks', 'cleaned-rgb-mask.png'));

%% 6. Connected components and candidate filtering
CC = bwconncomp(cleanMask);
stats = regionprops(CC, 'Area', 'BoundingBox');

% These are experimental thresholds for the supplied example image.
minArea = 1000;
minWidth = 30;
minHeight = 30;
minAspectRatio = 0.85;
maxAspectRatio = 1.20;

figDetection = figure('Name', 'Speed Limit Sign Candidate Detection', 'Color', 'w');
imshow(I); hold on;

candidateCount = 0;
for k = 1:CC.NumObjects
    box = stats(k).BoundingBox;
    area = stats(k).Area;
    width = box(3);
    height = box(4);
    aspectRatio = width / height;

    if area > minArea && width > minWidth && height > minHeight && ...
            aspectRatio > minAspectRatio && aspectRatio < maxAspectRatio
        rectangle('Position', box, 'EdgeColor', 'g', 'LineWidth', 2);
        candidateCount = candidateCount + 1;
    end
end

if candidateCount == 0
    title('No Candidate Passed the Selected Filters');
else
    title('Candidate Speed Limit Sign Regions');
end
hold off;
saveas(figDetection, fullfile(outputRoot, 'detections', 'final-detection.png'));

%% 7. Canny edge detection
grayImage = rgb2gray(I);
edges = edge(grayImage, 'Canny');

figEdges = figure('Name', 'Canny Edge Detection', 'Color', 'w');
subplot(1, 2, 1); imshow(I); title('Original Image');
subplot(1, 2, 2); imshow(edges); title('Canny Edges');
saveas(figEdges, fullfile(outputRoot, 'detections', 'canny-edge-detection.png'));

% Save the binary edge map as a separate image too.
imwrite(edges, fullfile(outputRoot, 'detections', 'canny-edge-map.png'));

%% 8. Summary
fprintf('\n--- Speed Limit Sign Candidate Detection ---\n');
fprintf('Input image: %s\n', imagePath);
fprintf('Image size: %d x %d pixels\n', size(I, 2), size(I, 1));
fprintf('Connected components examined: %d\n', CC.NumObjects);
fprintf('Candidate regions displayed: %d\n', candidateCount);
fprintf('Saved visual outputs under: %s\n', outputRoot);

% IMPORTANT:
% This program detects candidate red regions using colour and geometry.
% It does not classify the sign or read the printed speed value.
% The number 80 is visible in the example photograph but is not recognised
% by the algorithm. OCR is not implemented.
