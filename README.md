# Speed Limit Sign Detection Using MATLAB

A learning-focused computer-vision project that detects candidate red-bordered speed-limit signs in road images using classical image-processing techniques in MATLAB.

> **Current status:** The core processing script and methodology are documented. The primary input photograph, saved MATLAB output screenshots, and broader test results still need to be added by running the project in MATLAB.

## Project overview

The pipeline explores RGB and HSV colour segmentation, morphological cleanup, connected-component analysis, geometric candidate filtering, bounding-box visualisation, and Canny edge detection.

The current example image visibly contains a speed-limit sign marked **80**. The present implementation does **not** use OCR and does not automatically read the displayed number. It detects candidate red regions only; it is not a trained or production-ready traffic-sign recognition system.

## Processing pipeline

1. Load a road photograph and display its RGB channels.
2. Create RGB and HSV red-region masks.
3. Compare the two colour-segmentation approaches.
4. Clean the RGB mask using morphological opening and closing.
5. Find connected components and measure their area and bounding boxes.
6. Filter candidate regions by area, dimensions, and aspect ratio.
7. Draw green bounding boxes around accepted candidates.
8. Convert the image to grayscale and apply Canny edge detection.

## Repository structure

```text
CV-project-/
├── README.md
├── MATLAB/
│   ├── README.md
│   └── speed_limit_sign_detection.m
├── images/
│   ├── input/              # Add the primary road photograph here
│   └── test/               # Add additional test photographs here
├── results/
│   ├── masks/              # RGB, HSV, and cleaned mask screenshots
│   └── detections/         # Detection, RGB channels, and Canny screenshots
├── documentation/
│   ├── methodology.md
│   ├── rgb-vs-hsv-comparison.md
│   └── limitations.md
├── project-requirements/
│   └── project-brief.md
└── progress/
    └── learning-progress.md
```

## Requirements

- MATLAB
- Image Processing Toolbox

The script uses functions including `imread`, `im2double`, `rgb2hsv`, `strel`, `imopen`, `imclose`, `bwconncomp`, `regionprops`, and `edge`.

## Run locally

1. Clone or download this repository.
2. Put the road photograph in `images/input/` and name it exactly `original-road-image.jpg`.
3. Open `MATLAB/speed_limit_sign_detection.m` in MATLAB.
4. Run the script.

The script resolves the input path relative to its own location, so the current MATLAB working directory does not need to be the repository root. See [MATLAB/README.md](MATLAB/README.md) for implementation details.

## Main experimental parameters

| Stage | Selected condition |
|---|---|
| RGB segmentation | `R > 0.4`, `R > 1.3*G`, `R > 1.3*B` |
| HSV comparison | `H < 0.05` or `H > 0.95`, `S > 0.4`, `V > 0.2` |
| Morphology | Disk structuring element, radius 3 |
| Candidate area | Greater than 1000 pixels |
| Candidate width and height | Each greater than 30 pixels |
| Aspect ratio | Between 0.85 and 1.2 |
| Edge detection | Canny |

These are experimental values selected for the example image, not universal thresholds.

## Results and validation

The expected result filenames and capture instructions are listed in [results/README.md](results/README.md). The current repository state does not yet include the primary input image or the expected output screenshots. The script has not been executed in this environment, and no accuracy or generalisation claim is made.

Test cases to add include distant signs, angled signs, multiple signs, images with no speed-limit sign, and confusing red objects. Record actual observations rather than estimating or inventing performance.

## Known limitations

- Other red objects may pass the colour and geometry filters.
- Lighting, shadows, distance, viewing angle, and image quality can change segmentation.
- Geometric filtering can reject valid signs or accept incorrect regions.
- Canny detects scene edges; it does not understand sign meaning.
- OCR is not implemented.
- The current demonstration is based on one example image and is not a broad evaluation.

## Future improvements

- Add repeatable tests using a varied image set.
- Save each processing stage as an output image.
- Tune thresholds using representative images.
- Optionally add sign cropping and MATLAB OCR after the baseline detector is evaluated.
- Compare the current classical pipeline with more robust detection approaches as a separate extension.

## Learning outcomes

The project provides hands-on practice with image loading, RGB and HSV colour spaces, binary masks, morphology, connected components, region properties, bounding-box visualisation, and edge detection.
