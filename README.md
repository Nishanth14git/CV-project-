# Speed-Limit Sign Candidate Detection Using MATLAB

A classical computer-vision mini-project that explores colour segmentation and geometric filtering to locate **candidate red-bordered speed-limit signs** in road photographs.

> **Demonstration scope:** This repository includes one input road photograph, RGB and HSV masks, a Canny edge screenshot and a candidate bounding-box screenshot. The MATLAB program identifies candidate red regions; it does **not** classify a traffic sign or read the printed speed value using OCR. The visible “80” in the photograph is not machine-recognised.

## Project summary

| Item | Details |
|---|---|
| Language | MATLAB |
| Domain | Classical computer vision / image processing |
| Techniques | RGB and HSV thresholding, morphology, connected components, region properties, bounding boxes, Canny edge detection |
| Input | Road photograph |
| Output | Candidate red-region bounding boxes and diagnostic figures |
| Current evidence | Input image, RGB mask, HSV mask, Canny output and candidate-box output |
| Validation | One example image; broader test plan pending |

## Visual evidence

### Input road image
![Original road image](images/input/original-road-image.webp)

### Colour segmentation
| RGB red mask | HSV red mask |
|---|---|
| ![RGB red mask](results/masks/rgb-red-mask.webp) | ![HSV red mask](results/masks/hsv-red-mask.webp) |

### Candidate bounding-box detection
![Final detection](results/detections/final-detection.png)

The green rectangle in the supplied screenshot highlights the sign region in the example photograph. The screenshot is evidence of the supplied demonstration; it does not establish performance on additional road scenes.

### Canny edge detection
![Canny edge detection](results/detections/canny-edge-detection.png)

The edge map contains boundaries from the sign and other scene content, including the road and vegetation.

## Processing pipeline

1. Load the road image and convert it to double precision.
2. Extract and display the RGB channels.
3. Generate an RGB red-region mask.
4. Convert the image to HSV and generate a second red mask.
5. Compare the RGB and HSV masks.
6. Apply morphological opening and closing to the RGB mask.
7. Find connected components in the cleaned binary image.
8. Measure area and bounding boxes.
9. Filter candidates by area, width, height and aspect ratio.
10. Draw green bounding boxes around accepted candidate regions.
11. Convert the image to grayscale and apply Canny edge detection.
12. Save diagnostic figures and the edge map under `results/`.

## Experimental parameters

| Stage | Parameter |
|---|---|
| RGB segmentation | `R > 0.4`, `R > 1.3 × G`, `R > 1.3 × B` |
| HSV comparison | Hue near 0 or 1; saturation > 0.4; value > 0.2 |
| Morphology | Disk structuring element, radius 3 |
| Minimum candidate area | 1000 pixels |
| Minimum dimensions | Width > 30 pixels; height > 30 pixels |
| Aspect-ratio interval | 0.85 to 1.20 |
| Edge detection | Canny |

These are experimental starting values for the supplied image, not universal traffic-sign thresholds.

## Requirements

- MATLAB
- Image Processing Toolbox

The implementation uses functions including `imread`, `im2double`, `rgb2hsv`, `strel`, `imopen`, `imclose`, `bwconncomp`, `regionprops`, `rgb2gray`, `edge`, `imshow` and `imwrite`.

## Run locally

1. Clone or download this repository.
2. Open `MATLAB/speed_limit_sign_detection.m` in MATLAB.
3. Confirm the input image exists at `images/input/original-road-image.webp`.
4. Run the script.
5. Inspect generated files in `results/masks/` and `results/detections/`.

If your MATLAB release cannot read WebP, convert the input to PNG, save it as `images/input/original-road-image.png`, and change `inputFile` near the top of the script.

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
│       └── README.md
├── results/
│   ├── README.md
│   ├── masks/
│   │   ├── rgb-red-mask.webp
│   │   └── hsv-red-mask.webp
│   └── detections/
│       ├── final-detection.png
│       └── canny-edge-detection.png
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

## Validation status

The repository contains evidence for one example: the input photograph, both colour masks, the supplied candidate bounding-box screenshot and the Canny edge screenshot. The script can generate RGB-channel exploration, cleaned-mask, mask-comparison and updated candidate-box outputs when run in MATLAB. Those generated outputs still need to be executed, inspected and optionally committed.

Additional tests (distant signs, angled signs, multiple signs, no-sign images and confusing red objects) remain pending. No accuracy, precision, recall or generalisation claim is made until a labelled test set has been evaluated.

## Limitations

- Red objects other than traffic signs may pass the colour and geometry filters.
- Lighting, shadows, camera exposure, distance, resolution and viewing angle can change the masks.
- Simple geometric filtering can reject valid signs or accept unrelated regions.
- Canny identifies image boundaries; it does not understand sign meaning.
- OCR and automatic speed-number recognition are not implemented.
- The visual evidence currently covers one road photograph.

## Future work

- Evaluate a varied, labelled collection of road images.
- Record true positives, false positives and false negatives using a defined matching rule.
- Tune thresholds using varied illumination and viewpoints.
- Add candidate cropping and optional OCR as a separately tested extension.
- Compare the classical baseline with a trained traffic-sign detector after preparing a suitable dataset.

## Learning outcomes

RGB and HSV colour spaces, binary segmentation, morphological processing, connected-component analysis, region measurements, geometric candidate filtering and edge detection.

## Author

**Nishanth B.**  
B.Tech – Robotics and Artificial Intelligence

---

*Educational computer-vision project only. This is not a certified traffic-sign recognition or road-safety system.*
