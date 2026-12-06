# Speed-Limit Sign Candidate Detection Using MATLAB

A classical computer-vision mini-project that explores colour segmentation and geometric filtering to locate **candidate red-bordered speed-limit signs** in road photographs.

> **Demonstration scope:** The repository includes one input road photograph and the corresponding RGB and HSV mask images. The current MATLAB program identifies candidate red regions; it does **not** classify a traffic sign or read the printed speed value using OCR. The visible “80” in the input is not machine-recognised.

## Project at a glance

| Item | Details |
|---|---|
| Language | MATLAB |
| Domain | Image processing / classical computer vision |
| Main techniques | RGB and HSV thresholding, morphology, connected components, region properties, bounding boxes, Canny edges |
| Input | Road photograph |
| Output | Candidate red-region bounding boxes and saved diagnostic figures |
| Current evidence | Input photograph, RGB mask and HSV mask |
| Validation | One example image documented; broader test plan pending |

## Visual evidence

### Input road image
![Input road image](images/input/original-road-image.webp)

### Colour-space comparison
| RGB red mask | HSV red mask |
|---|---|
| ![RGB red mask](results/masks/rgb-red-mask.webp) | ![HSV red mask](results/masks/hsv-red-mask.webp) |

The mask screenshots are the supplied project evidence. They illustrate the two thresholding approaches on this particular input; they do not establish performance on other scenes.

### Generated outputs

Running the MATLAB script generates the following files:

- `results/detections/rgb-channel-exploration.png`
- `results/masks/rgb-red-mask.png`
- `results/masks/hsv-red-mask.png`
- `results/masks/rgb-vs-hsv-comparison.png`
- `results/masks/cleaned-rgb-mask.png`
- `results/detections/final-detection.png`
- `results/detections/canny-edge-detection.png`
- `results/detections/canny-edge-map.png`

These are generated when the program is run; they are not all currently committed as screenshots.

## Processing workflow

1. Read the road image and convert it to double precision.
2. Extract the red, green and blue channels for visual inspection.
3. Generate an RGB red mask using channel comparisons.
4. Convert the image to HSV and generate a second red mask.
5. Compare the RGB and HSV results.
6. Apply morphological opening and closing to the RGB mask.
7. Find connected components in the cleaned binary image.
8. Measure region area and bounding boxes.
9. Filter candidate regions using area, width, height and aspect ratio.
10. Draw green bounding boxes around accepted candidate regions.
11. Convert the input to grayscale and apply Canny edge detection.
12. Save the diagnostic figures and edge map under `results/`.

## Experimental parameters

| Stage | Parameter |
|---|---|
| RGB segmentation | `R > 0.4`, `R > 1.3 × G`, `R > 1.3 × B` |
| HSV comparison | Hue near 0 or 1; saturation > 0.4; value > 0.2 |
| Morphology | Disk structuring element with radius 3 |
| Minimum candidate area | 1000 pixels |
| Minimum dimensions | Width > 30 pixels and height > 30 pixels |
| Aspect-ratio interval | 0.85 to 1.20 |
| Edge detection | Canny |

These values are experimental thresholds for the supplied example, not universal traffic-sign settings.

## Requirements

- MATLAB
- Image Processing Toolbox

The script uses functions including `imread`, `im2double`, `rgb2hsv`, `strel`, `imopen`, `imclose`, `bwconncomp`, `regionprops`, `rgb2gray`, `edge`, `imshow` and `imwrite`.

## Run locally

1. Clone or download this repository.
2. Open `MATLAB/speed_limit_sign_detection.m` in MATLAB.
3. Confirm that `images/input/original-road-image.webp` exists.
4. Run the script.
5. Inspect the generated output files inside `results/masks/` and `results/detections/`.

If your MATLAB release cannot read WebP, convert the input to PNG, place it at `images/input/original-road-image.png`, and update the `inputFile` variable near the top of the script.

## Repository structure

```text
CV-project-/
├── README.md
├── MATLAB/
│   ├── README.md
│   └── speed_limit_sign_detection.m
├── images/
│   ├── input/
│   │   └── original-road-image.webp
│   └── test/
│       ├── README.md
│       └── supplementary-screenshot.png
├── results/
│   ├── README.md
│   ├── masks/
│   │   ├── rgb-red-mask.webp
│   │   └── hsv-red-mask.webp
│   └── detections/
├── documentation/
│   ├── methodology.md
│   ├── rgb-vs-hsv-comparison.md
│   ├── limitations.md
│   └── TEST_PLAN.md
├── project-requirements/
│   └── project-brief.md
└── progress/
    └── learning-progress.md
```

## Limitations

- Red objects other than traffic signs may pass the colour and geometry filters.
- Lighting, shadows, camera exposure, distance, image resolution and viewing angle can change the masks.
- A geometric filter can reject valid angled or distant signs, or accept unrelated objects.
- Canny detects intensity boundaries; it does not understand traffic-sign meaning.
- OCR and automatic speed-number recognition are not implemented.
- The current visual evidence is limited to one road photograph.

## Validation and responsible claims

The repository includes a repeatable test plan in [documentation/TEST_PLAN.md](documentation/TEST_PLAN.md). Distant, angled, multiple-sign, no-sign and confusing-red-object cases remain to be tested. No accuracy, precision, recall or generalisation claim is made until a labelled test set has been evaluated.

## Future improvements

- Test on a varied, labelled collection of road images.
- Record true positives, false positives and false negatives using a defined matching rule.
- Tune thresholds against varied illumination and viewpoints.
- Add candidate cropping and optional OCR as a separately tested extension.
- Compare the classical baseline with a trained traffic-sign detector after creating a suitable dataset.

## Learning outcomes

This project demonstrates practical use of MATLAB for RGB/HSV colour spaces, binary segmentation, morphological image processing, connected-component analysis, region measurements, geometric candidate filtering and edge detection.

## Author

**Nishanth B.**  
B.Tech – Robotics and Artificial Intelligence

---

*This repository is an educational computer-vision project. It is not a certified traffic-sign recognition or road-safety system.*
