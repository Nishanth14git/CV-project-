# Speed Limit Sign Detection Using MATLAB

A computer-vision mini-project that explores colour segmentation and basic image-processing techniques to identify likely red-bordered speed-limit signs in road photographs.

> **Project type:** MATLAB image processing  
> **Status:** Core pipeline implemented; visual evidence and broader testing are still being completed.

## Overview

The project uses a colour-based and geometry-based pipeline to identify candidate speed-limit signs. It compares RGB and HSV red-region masks, cleans the selected mask using morphological operations, measures connected components, and draws bounding boxes around regions that satisfy selected geometric conditions. Canny edge detection is also used to examine scene boundaries.

The current demonstration is based on one road photograph containing a sign displaying **80**. The value is visible in the photograph; the current script does **not** read it using OCR.

## Processing pipeline

1. Load the input road photograph.
2. Convert the image to double precision and inspect its RGB channels.
3. Create an RGB red mask and an HSV red mask.
4. Compare the two masks on the example image.
5. Apply morphological opening and closing to the RGB mask.
6. Detect connected components.
7. Measure component area and bounding boxes.
8. Filter candidates using area, dimensions and aspect ratio.
9. Draw green bounding boxes around accepted candidates.
10. Convert the image to grayscale and apply Canny edge detection.

## Repository structure

```text
CV-project-/
├── README.md
├── MATLAB/
│   ├── README.md
│   └── speed_limit_sign_detection.m
├── images/
│   ├── input/
│   │   └── README.md
│   └── test/
│       └── README.md
├── results/
│   ├── README.md
│   ├── masks/
│   │   └── README.md
│   └── detections/
│       └── README.md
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
- Image Processing Toolbox (for functions such as `rgb2hsv`, `strel`, `imopen`, `imclose`, `bwconncomp`, `regionprops`, and `edge`)

## Run the project

1. Clone or download this repository.
2. Add the input photograph at `images/input/original-road-image.jpg`.
3. Open `MATLAB/speed_limit_sign_detection.m` in MATLAB.
4. Run the script.

The script locates the input relative to its own file location, so MATLAB's current working directory does not need to be the repository root.

If your image has a different filename or format, update `imagePath` near the beginning of the script.

## Selected experimental parameters

| Stage | Selected condition |
|---|---|
| RGB red mask | `R > 0.4`, `R > 1.3*G`, `R > 1.3*B` |
| HSV comparison | Red hue near 0/1, saturation > 0.4, value > 0.2 |
| Morphology | Disk structuring element, radius 3 |
| Candidate area | Greater than 1000 pixels |
| Candidate width and height | Each greater than 30 pixels |
| Aspect ratio | Between 0.85 and 1.2 |
| Edge detection | Canny |

These values were selected for the demonstrated example. They are not universal parameters and have not been validated across a large dataset.

## Results and evidence

The repository currently contains documentation describing the expected screenshots, but the original input photograph and corrected result screenshots still need to be added. See [results/README.md](results/README.md) for the intended file names.

Do not interpret the selected candidate as a validated detection rate or general-purpose traffic-sign detector. Additional positive and negative test images are required.

## Limitations

- Red objects other than speed-limit signs may be selected.
- Lighting, shadows, image quality, distance and viewing angle can affect colour thresholds.
- Simple geometric filtering may reject valid signs or accept incorrect regions.
- Canny edge detection finds image boundaries; it does not identify sign meaning.
- OCR is not implemented in the current script.
- The pipeline has only been demonstrated on the supplied example; broader evaluation remains future work.

## Future improvements

- Add and evaluate multiple test images, including no-sign and confusing-red-object cases.
- Save reproducible output images for each processing stage.
- Tune thresholds using a representative dataset.
- Add sign cropping and OCR as an optional extension.
- Explore more robust detection methods after establishing a reliable baseline.

## Learning objectives

This project provides practical experience with MATLAB image handling, RGB/HSV colour spaces, binary masks, morphological processing, connected components, region properties, bounding-box visualisation and edge detection.
