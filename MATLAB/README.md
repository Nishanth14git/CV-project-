# MATLAB implementation

## Main script
Run `speed_limit_sign_detection.m` from MATLAB. The script resolves the project root relative to its own location.

## Input
Default input: `images/input/original-road-image.webp`.

If the MATLAB installation cannot read WebP, convert the image to PNG and change `inputFile` near the top of the script to `original-road-image.png`.

## Processing stages
1. RGB channel exploration.
2. RGB red-region segmentation.
3. HSV red-region segmentation for comparison.
4. Morphological opening and closing.
5. Connected-component analysis.
6. Area, dimension and aspect-ratio candidate filtering.
7. Green bounding-box visualisation.
8. Grayscale Canny edge detection.

## Saved outputs
The script creates output folders when needed and saves generated figures under `results/masks/` and `results/detections/`. See [results/README.md](../results/README.md) for the output list.

## Selected parameters
- RGB: `R > 0.4`, `R > 1.3*G`, `R > 1.3*B`.
- HSV: hue near either end of the hue range, saturation > 0.4, value > 0.2.
- Morphology: disk radius 3.
- Candidate filter: area > 1000, width > 30, height > 30, aspect ratio between 0.85 and 1.20.

These thresholds are experimental and specific to the supplied example.

## Scope
The script detects candidate red regions; it does not classify the sign or recognise its printed speed number. OCR remains an optional future extension.
