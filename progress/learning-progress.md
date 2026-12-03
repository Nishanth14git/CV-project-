# Project progress

## Objective

Explore a MATLAB image-processing pipeline for detecting likely red-bordered speed-limit signs in a road photograph, highlight candidate regions and inspect scene edges.

## Implemented in the repository script

- [x] Load an input road image from a path relative to the script.
- [x] Extract and display RGB channels.
- [x] Generate an RGB red-region mask.
- [x] Generate an HSV mask for comparison.
- [x] Apply morphological opening and closing.
- [x] Find connected components.
- [x] Measure area and bounding boxes with `regionprops()`.
- [x] Filter candidate regions using area, dimensions and aspect ratio.
- [x] Draw green bounding boxes around candidate regions.
- [x] Apply Canny edge detection.
- [x] Print the number of components and candidate regions.

## Repository documentation

- [x] Main README describes the workflow, requirements, run instructions and limitations.
- [x] Methodology and RGB-vs-HSV comparison documented.
- [x] Limitations and future test cases documented.
- [x] Expected input and result screenshot paths documented.

## Still required from the project owner

- [ ] Add the original road photograph at `images/input/original-road-image.jpg`.
- [ ] Run the updated MATLAB script with the actual input image.
- [ ] Capture RGB channel exploration.
- [ ] Capture RGB and HSV masks.
- [ ] Capture the cleaned RGB mask.
- [ ] Capture final candidate bounding-box output.
- [ ] Capture Canny edge output.
- [ ] Add the screenshots under `results/`.
- [ ] Test additional images: distant, angled, multiple signs, no sign and confusing red objects.

## Optional future work

- [ ] Add sign cropping and MATLAB OCR as a bonus extension.
- [ ] Evaluate detection performance on a labelled set of images.
- [ ] Tune thresholds using a broader range of lighting and viewpoints.

## Current status

**Core pipeline and documentation are present. Visual evidence and broader testing remain pending.** The script has been updated in the repository but has not been executed in MATLAB in this environment. Do not report accuracy or general reliability until testing has been completed.
