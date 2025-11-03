%% Lab 4: Noise and Filtering
% Learning outcomes
% 1. Model Gaussian & salt-and-pepper noise
% 2. Compute MSE and SNR
% 3. Compare mean, median, and Gaussian filters
%
close all; clear; clc;

%% 0) Load and convert image
I = im2double(rgb2gray(imread('peppers.png')));   % 0-1 double, grayscale

%% 1) Add different noise types
I_gauss = imnoise(I, 'gaussian', 0, 0.01);        % mean=0, var=0.01
I_sp    = imnoise(I, 'salt & pepper', 0.05);      % 5 % corrupted pixels

figure('Name','Original & Noisy Images','NumberTitle','off');
montage({I, I_gauss, I_sp}, 'Size',[1 3]);
title('Original | Gaussian noise | Salt & pepper noise');

%% 2) Compute quality metrics (MSE & SNR)
% MSE
MSE_gauss = immse(I_gauss, I);
MSE_sp    = immse(I_sp,    I);

% SNR (in dB)  –  SNR = 10*log10( P_signal / P_noise )
P_signal = mean(I(:).^2);
P_noise_gauss = MSE_gauss;
P_noise_sp    = MSE_sp;
SNR_gauss = 10*log10(P_signal / P_noise_gauss);
SNR_sp    = 10*log10(P_signal / P_noise_sp);

fprintf('MSE  – Gaussian: %.4f | S&P: %.4f\n', MSE_gauss, MSE_sp);
fprintf('SNR  – Gaussian: %.2f dB | S&P: %.2f dB\n', SNR_gauss, SNR_sp);

%% 3) Linear filtering (mean & Gaussian)
h_avg   = fspecial('average', 3);                 % 3×3 uniform mean
I_avg_gauss = imfilter(I_gauss, h_avg, 'replicate');
I_avg_sp    = imfilter(I_sp,    h_avg, 'replicate');

h_gauss = fspecial('gaussian', [3 3], 0.7);        % σ = 0.7
I_gauss_gauss = imfilter(I_gauss, h_gauss, 'replicate');
I_gauss_sp    = imfilter(I_sp,    h_gauss, 'replicate');

%% 4) Non-linear filtering (median)
I_med_gauss = medfilt2(I_gauss, [3 3]);
I_med_sp    = medfilt2(I_sp,    [3 3]);

%% Visual comparison of filtered results
figure('Name','Filtered Results','NumberTitle','off');
montage({I_avg_sp, I_med_sp, I_avg_gauss, I_med_gauss}, 'Size',[2 2]);
title('Top: Avg vs Median (S&P) | Bottom: Avg vs Median (Gaussian)');

%% 5) Metrics after filtering
fprintf('\n--- After filtering (S&P) ---\n');
fprintf('MSE Avg : %.4f\n', immse(I_avg_sp, I));
fprintf('MSE Med : %.4f\n', immse(I_med_sp, I));
fprintf('MSE Gaus: %.4f\n', immse(I_gauss_sp, I));

fprintf('\n--- After filtering (Gaussian) ---\n');
fprintf('MSE Avg : %.4f\n', immse(I_avg_gauss, I));
fprintf('MSE Med : %.4f\n', immse(I_med_gauss, I));
fprintf('MSE Gaus: %.4f\n', immse(I_gauss_gauss, I));

%% 6) (Optional) Show a few zoomed regions to see edge preservation
% (uncomment to explore)
% figure; imshowpair(I(100:200,200:300), I_avg_sp(100:200,200:300), 'montage');