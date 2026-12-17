
clc;
clear;
close all;

%% 1. Read original image
I1 = imread('lena_gray.png');

% Convert RGB image to grayscale if necessary
if ndims(I1) == 3
    I1 = rgb2gray(I1(:,:,1:3));
end

I1 = uint8(I1);

[M,N] = size(I1);

% Ensure image dimensions are even
if mod(M,2) ~= 0
    I1(end+1,:) = uint8(0);
end

if mod(N,2) ~= 0
    I1(:,end+1) = uint8(0);
end

[M,N] = size(I1);

fprintf('Image size: %d x %d\n',M,N);

%% 2. Create second image
I2 = I1;

% Change exactly one pixel
I2(100,100) = uint8(mod(double(I2(100,100))+1,256));

%% 3. Experimental parameters
round_values = 1:5;

n = 10;
seed = 12345;

NPCR_values = zeros(length(round_values),1);
UACI_values = zeros(length(round_values),1);

Time1_values = zeros(length(round_values),1);
Time2_values = zeros(length(round_values),1);

%% 4. Display heading
fprintf('\n');
fprintf('============================================\n');
fprintf('       NPCR AND UACI EXPERIMENT\n');
fprintf('============================================\n');

%% 5. Perform experiments
for idx = 1:length(round_values)

    r = round_values(idx);

    fprintf('\n-----------------------------\n');
    fprintf('Rounds = %d\n',r);
    fprintf('-----------------------------\n');

    %% Encrypt original image
    tic;
    [C1,SX1] = Encrypt(I1,r,n,seed);
    encryption_time1 = toc;

    %% Encrypt modified image
    tic;
    [C2,SX2] = Encrypt(I2,r,n,seed);
    encryption_time2 = toc;

    %% Check encrypted image dimensions
    if ~isequal(size(C1),size(C2))
        error('Encrypted image dimensions do not match.');
    end

    %% Convert to double
    C1_double = double(C1);
    C2_double = double(C2);

    %% Calculate NPCR
    D = C1_double ~= C2_double;

    changed_pixels = sum(D(:));
    total_pixels = numel(C1_double);

    NPCR = (changed_pixels/total_pixels)*100;

    %% Calculate UACI
    UACI = mean(abs(C1_double(:)-C2_double(:))/255)*100;

    %% Store results
    NPCR_values(idx) = NPCR;
    UACI_values(idx) = UACI;

    Time1_values(idx) = encryption_time1;
    Time2_values(idx) = encryption_time2;

    %% Display results
    fprintf('Changed pixels = %d\n',changed_pixels);
    fprintf('Total pixels   = %d\n',total_pixels);

    fprintf('NPCR           = %.6f %%\n',NPCR);
    fprintf('UACI           = %.6f %%\n',UACI);

    fprintf('Encryption time (Image 1) = %.6f seconds\n', ...
        encryption_time1);

    fprintf('Encryption time (Image 2) = %.6f seconds\n', ...
        encryption_time2);

end

%% 6. Final results table
Results = table(round_values(:),NPCR_values,UACI_values, ...
    Time1_values,Time2_values, ...
    'VariableNames',{'Rounds','NPCR','UACI', ...
    'EncryptionTime1','EncryptionTime2'});

fprintf('\n\n============================================\n');
fprintf('             FINAL RESULTS\n');
fprintf('============================================\n');

disp(Results);

%% 7. Plot NPCR
figure;
plot(round_values,NPCR_values,'-o','LineWidth',1.5);
xlabel('Number of Rounds');
ylabel('NPCR (%)');
title('NPCR versus Number of Rounds');
grid on;

%% 8. Plot UACI
figure;
plot(round_values,UACI_values,'-s','LineWidth',1.5);
xlabel('Number of Rounds');
ylabel('UACI (%)');
title('UACI versus Number of Rounds');
grid on;
