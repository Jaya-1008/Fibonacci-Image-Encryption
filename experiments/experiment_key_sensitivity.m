
clc;
clear;
close all;

%% 1. Read image
I = imread('peppers.png');

if ndims(I) == 3
    I = rgb2gray(I);
end

I = uint8(I);

% Ensure even dimensions
[M,N] = size(I);
I = I(1:2*floor(M/2), 1:2*floor(N/2));

%% 2. Parameters
rounds = 2;
n = 10;

key1 = 12345;
key2 = 12344;

fprintf('KEY SENSITIVITY EXPERIMENT\n');
fprintf('Key 1 = %d\n',key1);
fprintf('Key 2 = %d\n\n',key2);

%% 3. Encrypt using key 1
tic;
[C1,SS1] = Encrypt(I,rounds,n,key1);
time1 = toc;

%% 4. Encrypt using key 2
tic;
[C2,SS2] = Encrypt(I,rounds,n,key2);
time2 = toc;

%% 5. Ciphertext NPCR and UACI
C1d = double(C1);
C2d = double(C2);

NPCR = 100 * nnz(C1d ~= C2d) / numel(C1d);

UACI = 100 * mean(abs(C1d(:)-C2d(:))) / 255;

%% 6. Correct-key decryption
D1 = Decrypt(C1,SS1,n);
D2 = Decrypt(C2,SS2,n);

MSE1 = mean((double(I(:))-double(D1(:))).^2);
MSE2 = mean((double(I(:))-double(D2(:))).^2);

%% 7. Wrong-key test
% Attempt to decrypt ciphertext C1 using key 2's saved data.
D_wrong = Decrypt(C1,SS2,n);

wrongMSE = mean((double(I(:))-double(D_wrong(:))).^2);

%% 8. Display results
fprintf('KEY SENSITIVITY RESULTS\n');
fprintf('Encryption time, key 1: %.6f seconds\n',time1);
fprintf('Encryption time, key 2: %.6f seconds\n',time2);

fprintf('\nCiphertext comparison:\n');
fprintf('NPCR = %.6f %%\n',NPCR);
fprintf('UACI = %.6f %%\n',UACI);

fprintf('\nCorrect-key decryption:\n');
fprintf('MSE with key 1 = %.10f\n',MSE1);
fprintf('MSE with key 2 = %.10f\n',MSE2);

fprintf('\nWrong-key decryption:\n');
fprintf('Wrong-key MSE = %.10f\n',wrongMSE);

%% 9. Display images
figure('Name','Key Sensitivity Analysis',...
       'NumberTitle','off','Color','white');

subplot(2,3,1);
imshow(I);
title('Original');

subplot(2,3,2);
imshow(C1);
title('Ciphertext: Key 1');

subplot(2,3,3);
imshow(C2);
title('Ciphertext: Key 2');

subplot(2,3,4);
imshow(D1);
title('Correct decryption');

subplot(2,3,5);
imshow(D_wrong);
title('Wrong-key attempt');

subplot(2,3,6);
imshow(abs(C1d-C2d),[]);
title('Ciphertext difference');
