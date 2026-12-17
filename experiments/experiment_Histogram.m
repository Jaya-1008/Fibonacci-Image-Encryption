
clc;
clear;
close all;

%% 1. Read Original Grayscale Image
I = imread('peppers.png');

if ndims(I) == 3
    I = rgb2gray(I);
end

I = uint8(I);

[M,N] = size(I);

% Make dimensions even
if mod(M,2) ~= 0
    I(end+1,:) = 0;
end

if mod(N,2) ~= 0
    I(:,end+1) = 0;
end

%% 2. Encryption Parameters
rounds = 2;
n = 10;
seed = 12345;

%% 3. Encrypt Image
tic;
[I_enc,SS] = Encrypt(I,rounds,n,seed);
encryption_time = toc;

%% 4. Decrypt Image
I_dec = Decrypt(I_enc,SS,n);

%% 5. Calculate Image Statistics

% Original
entropy_original = entropy(I);
mean_original = mean(double(I(:)));
std_original = std(double(I(:)));

% Encrypted
entropy_encrypted = entropy(I_enc);
mean_encrypted = mean(double(I_enc(:)));
std_encrypted = std(double(I_enc(:)));

% Decrypted
entropy_decrypted = entropy(I_dec);
mean_decrypted = mean(double(I_dec(:)));
std_decrypted = std(double(I_dec(:)));

% Chi-square of encrypted image
counts = imhist(I_enc);
expected = numel(I_enc)/256;
chi_square = sum((counts-expected).^2/expected);

% Decryption verification
MSE = mean((double(I(:))-double(I_dec(:))).^2);

%% 6. Display Results in Command Window

fprintf('\n============================================\n');
fprintf('       HISTOGRAM ANALYSIS RESULTS\n');
fprintf('============================================\n');

fprintf('\nORIGINAL IMAGE\n');
fprintf('Entropy              = %.6f bits\n',entropy_original);
fprintf('Mean Intensity       = %.6f\n',mean_original);
fprintf('Standard Deviation   = %.6f\n',std_original);

fprintf('\nENCRYPTED IMAGE\n');
fprintf('Entropy              = %.6f bits\n',entropy_encrypted);
fprintf('Mean Intensity       = %.6f\n',mean_encrypted);
fprintf('Standard Deviation   = %.6f\n',std_encrypted);
fprintf('Chi-square           = %.6f\n',chi_square);

fprintf('\nDECRYPTED IMAGE\n');
fprintf('Entropy              = %.6f bits\n',entropy_decrypted);
fprintf('Mean Intensity       = %.6f\n',mean_decrypted);
fprintf('Standard Deviation   = %.6f\n',std_decrypted);

fprintf('\nENCRYPTION TIME = %.6f seconds\n',encryption_time);

fprintf('\n============================================\n');
fprintf('       DECRYPTION VERIFICATION\n');
fprintf('============================================\n');

fprintf('MSE = %.10f\n',MSE);

if MSE == 0 && isequal(I,I_dec)
    fprintf('Decryption Successful: Images Match Exactly.\n');
else
    fprintf('Decryption Failed: Images Do Not Match.\n');
end

fprintf('============================================\n');

%% 7. Display Original, Encrypted and Decrypted Images

figure('Name','Image Encryption Results',...
       'NumberTitle','off',...
       'Color','white',...
       'Position',[100 150 1200 750]);

subplot(2,3,1);
imshow(I);
title('Original Image','FontSize',12,'FontWeight','bold');

subplot(2,3,2);
imshow(I_enc);
title('Encrypted Image','FontSize',12,'FontWeight','bold');

subplot(2,3,3);
imshow(I_dec);
title('Decrypted Image','FontSize',12,'FontWeight','bold');

%% 8. Display Separate Grayscale Histograms

subplot(2,3,4);
imhist(I);
title('Original Image Histogram','FontSize',11);
xlabel('Pixel Intensity');
ylabel('Frequency');
xlim([0 255]);
grid on;

subplot(2,3,5);
imhist(I_enc);
title('Encrypted Image Histogram','FontSize',11);
xlabel('Pixel Intensity');
ylabel('Frequency');
xlim([0 255]);
grid on;

subplot(2,3,6);
imhist(I_dec);
title('Decrypted Image Histogram','FontSize',11);
xlabel('Pixel Intensity');
ylabel('Frequency');
xlim([0 255]);
grid on;

sgtitle('Fibonacci-Based Image Encryption: Histogram Analysis',...
        'FontSize',15,'FontWeight','bold');

%% 9. Save Figure
saveas(gcf,'Histogram_Analysis_Results.png');
