# Lab 4: Noise Modeling & Filtering in MATLAB  


---

## Overview

This repository implements **Lab 4** of an Image Processing course using **MATLAB**. It fulfills the following **learning outcomes**:

1. **Model** Gaussian and salt-and-pepper noise  
2. **Measure** image quality using **MSE** and **SNR**  
3. **Compare** the performance of **mean**, **median**, and **Gaussian** filters for noise reduction  
4. **Analyze** results visually and quantitatively  
5. **Reflect** on filter behavior and advanced denoising strategies

---

## Files in Repository

| File | Description |
|------|-------------|
| `lab4_noise_filtering.m` | Complete MATLAB script (auto-saves figures) |
| ![Unit Ramp](Screenshot_5.png) | Original test image (MATLAB sample) |
| ![Unit Ramp](Screenshot_4.png) | Mean vs Median filtering on **salt & pepper, Gaussian** noise |

---

## Reflection

### 1. Which noise is best removed by the median filter? Why?  
**Salt-and-pepper noise.**  
Because it consists of isolated extreme values (0 or 1). The median selects the middle value in a local window, which is usually a valid pixel, effectively removing outliers.

---

### 2. Why does linear filtering blur edges more?  
**It averages pixels across intensity boundaries.**  
At edges, pixels from both sides are included in the mean, smoothing sharp transitions and reducing high-frequency detail.

---

### 3. How could we design adaptive filters to preserve detail?  
**Use edge-aware weighting:**  
- **Bilateral filter**: reduces weights for pixels with different intensity.  
- **Anisotropic diffusion**: smooths within regions, stops at edges.  
- **Guided filter**: uses original image to guide filtering.  
These preserve edges while reducing noise.
