# Test plan and result record

This document defines repeatable tests for the current MATLAB speed-limit sign candidate detector. It is a plan, not a claim that the tests have already been run.

## Test setup

Record the MATLAB release, operating system, input image filename, image dimensions, and any changes to thresholds before testing. Keep the same script version and parameter values throughout one test batch.

## Test cases

| ID | Input condition | Expected observation to check | Actual result |
|---|---|---|---|
| T01 | Primary example image containing a red-bordered sign | Check whether a candidate box surrounds the sign | Pending |
| T02 | Sign farther from the camera | Check whether the sign remains large enough to pass area and dimension filters | Pending |
| T03 | Sign viewed at an angle | Check whether the region still satisfies the geometric filters | Pending |
| T04 | Multiple speed-limit signs | Check how many candidate regions are displayed | Pending |
| T05 | Road image with no speed-limit sign | Check whether any false candidate is displayed | Pending |
| T06 | Image containing another prominent red object | Check whether the red object is incorrectly selected | Pending |
| T07 | Bright or washed-out lighting | Observe changes in RGB and HSV masks | Pending |
| T08 | Low-light or shadowed image | Observe whether red segmentation is retained | Pending |

## Recording each trial

For each test, record:

- Test ID and input filename.
- Whether a sign is present and, if present, its location.
- Whether the candidate bounding box overlaps the sign.
- Number of candidate regions reported by the script.
- False candidates observed.
- Notes on lighting, angle, distance, and image quality.
- Screenshot or output filename.

Do not label a detection as correct solely because a bounding box appears. Inspect the image and compare the box with the actual sign.

## Metrics (only after ground-truth labels exist)

For a labelled test set, detection precision and recall can be calculated from manually checked true positives (TP), false positives (FP), and false negatives (FN):

- Precision = TP / (TP + FP)
- Recall = TP / (TP + FN)

State the number of labelled images and the matching rule used. Do not calculate or publish a metric while the required counts are unavailable.

## Results table

| Test ID | Input file | Candidate count | Correct sign detected? | False candidates? | Notes |
|---|---|---:|---|---|---|
| T01–T08 | To be completed | — | Pending | Pending | No test results recorded yet |

## Current validation status

The test cases above are pending. Populate the actual-result column only after executing the script in MATLAB. Keep failed cases in the report; they are useful evidence for explaining limitations and future improvements.
