
clc;
clear;
close all;

%% 1. Read original image
I = imread('peppers.png');

% Convert RGB image to grayscale
if ndims(I) == 3
    I = rgb2gray(I);
end

I = uint8(I);

%% 2. Ensure even dimensions
[M,N] = size(I);

if mod(M,2) == 1
    I(end+1,:) = 0;
end

if mod(N,2) == 1
    I(:,end+1) = 0;
end

fprintf('Image size: %d x %d\n',size(I,1),size(I,2));

%% 3. Encryption parameters
rounds = 2;
n = 10;
seed = 12345;

%% 4. Encryption
tic;
[I_enc,SS] = Encrypt(I,rounds,n,seed);
encryptionTime = toc;

%% 5. Decryption
tic;
I_dec = Decrypt(I_enc,SS,n);
decryptionTime = toc;

%% 6. Calculate performance
MSE = mean((double(I(:))-double(I_dec(:))).^2);

if MSE == 0
    PSNR = Inf;
else
    PSNR = 10*log10(255^2/MSE);
end

fprintf('\nFIBONACCI NEURAL NETWORK RESULTS\n');
fprintf('Encryption time: %.6f seconds\n',encryptionTime);
fprintf('Decryption time: %.6f seconds\n',decryptionTime);
fprintf('MSE: %.10f\n',MSE);
fprintf('PSNR: %.6f\n',PSNR);

%% 7. Display images
figure('Name','Fibonacci Encryption Results',...
       'NumberTitle','off','Color','white');

subplot(1,3,1);
imshow(I);
title('Original Image');

subplot(1,3,2);
imshow(I_enc);
title('Encrypted Image');

subplot(1,3,3);
imshow(I_dec);
title('Decrypted Image');
