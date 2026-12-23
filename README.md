# Signal Noise Reduction & FFT Analysis in MATLAB

A MATLAB project demonstrating digital signal processing fundamentals: composite signal generation, white Gaussian noise addition, low-pass Butterworth filtering, and frequency-domain verification using Fast Fourier Transform (FFT).

## Project Overview
* **Composite Signal:** Combines two sine waves at **50 Hz** and **120 Hz** sampled at `fs = 1000 Hz`.
* **Noise Injection:** Adds Additive White Gaussian Noise (AWGN) with a scaling factor of `1.2`, seeded with `rng(0)` for reproducibility.
* **Filtering:** Applies a **4th-order Butterworth low-pass filter** with a **150 Hz cutoff frequency** using zero-phase digital filtering (`filtfilt`) to prevent phase distortion.
* **Frequency Analysis:** Uses single-sided FFT to compare the frequency spectrum before and after filtering, confirming the attenuation of high-frequency noise above 150 Hz.

## Why a 4th-Order Butterworth Filter at 150 Hz?
Digital filters cannot achieve an ideal sharp (brick-wall) cutoff at exactly 120 Hz; instead, they exhibit a gradual transition band (roll-off). Choosing a **150 Hz** cutoff preserves the 120 Hz component without attenuation, while a **4th-order** design offers an effective balance between roll-off steepness (80 dB/decade) and numerical stability without introducing significant ringing artifacts.

## Results
![Signal Filtering Results](signal_filtering_results.png)

* **Top Left (Time Domain – Clean vs. Noisy):** Shows how AWGN distorts the original composite sine wave over the first 0.1 seconds.
* **Top Right (Time Domain – Clean vs. Filtered):** Demonstrates that the filtered signal closely tracks the original clean wave while smoothing out high-frequency spikes.
* **Bottom Left (FFT – Noisy Signal):** Clearly displays the 50 Hz and 120 Hz peaks alongside a broadband noise floor across 0–500 Hz.
* **Bottom Right (FFT – Filtered Signal):** Confirms that the 50 Hz and 120 Hz components are preserved while noise above 150 Hz is attenuated down to near zero.

## Requirements
* **MATLAB**
* **Signal Processing Toolbox** (required for `butter` and `filtfilt`)

## How to Run
1. Clone this repository or download the `.m` script.
2. Open the script in MATLAB and run it.
3. The script generates the 2x2 comparison figure and saves it as `signal_filtering_results.png`.
