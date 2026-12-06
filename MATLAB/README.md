# MATLAB implementation

## Main program

Run `speed_limit_sign_detection.m`. It resolves the repository root from the script's own location, reads the supplied image and saves the processing figures under `results/`.

## Input image

Default input:

```text
images/input/original-road-image.webp
```

If your MATLAB version cannot read WebP, convert the source image to PNG, save it as `images/input/original-road-image.png`, and change `inputFile` near the top of the script.

## Requirements

- MATLAB
- Image Processing Toolbox

## Processing stages

1. Load and prepare the input image.
2. Display RGB channel exploration.
3. Generate RGB and HSV red masks.
4. Compare the two masks.
5. Apply morphological opening and closing to the RGB mask.
6. Identify connected components.
7. Measure area and bounding boxes.
8. Filter candidates using area, width, height and aspect ratio.
9. Draw bounding boxes around candidate regions.
10. Apply Canny edge detection to a grayscale image.

## Output files

The script creates output directories as needed and saves figures under:

- `results/masks/`
- `results/detections/`

Refer to [the results guide](../results/README.md) for the complete output list.

## Selected thresholds

- RGB mask: `R > 0.4`, `R > 1.3*G`, `R > 1.3*B`.
- HSV mask: red hue near the hue wrap-around, saturation > 0.4 and value > 0.2.
- Morphology: disk structuring element with radius 3.
- Candidate filter: area > 1000, width > 30, height > 30, aspect ratio between 0.85 and 1.20.

These are experimental values for the supplied image and require validation on additional examples.

## Important scope note

The program detects candidate red regions. It does not classify the object as a speed-limit sign and does not perform OCR or automatically recognise the displayed speed.
