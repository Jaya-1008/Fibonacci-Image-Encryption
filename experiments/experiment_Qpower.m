clc
clear all
close all

%% Read image
I=imread('baboon.png');

[M,N,nc]=size(I);

% Make image dimensions even
if mod(M,2)==1
    M=M+1;
end

if mod(N,2)==1
    N=N+1;
end

I=imresize(I,[M N]);

%% Fixed number of rounds
rounds=2;

%% Q powers to test
n_values=[1 2 3 5 10 15 20];

%% Storage
MSE_values=zeros(length(n_values),1);
PSNR_values=zeros(length(n_values),1);
Entropy_values=zeros(length(n_values),1);
Hcorr_values=zeros(length(n_values),1);
Vcorr_values=zeros(length(n_values),1);
Time_values=zeros(length(n_values),1);

fprintf('\n');
fprintf('============================================\n');
fprintf('       FIBONACCI Q^n EXPERIMENT\n');
fprintf('============================================\n');

for k=1:length(n_values)

    n=n_values(k);

    fprintf('\n-----------------------------\n');
    fprintf('Q POWER: n = %d\n',n);
    fprintf('-----------------------------\n');

    %% Encryption
    tic

    for i=1:nc
        [I_enc(:,:,i),SX{i}]=Encrypt(I(:,:,i),rounds,n);
    end

    encryption_time=toc;

    %% Decryption
    for i=1:nc
        I_dec(:,:,i)=Decrypt(I_enc(:,:,i),SX{i},n);
    end

    %% MSE
    y1=I(:);
    y2=I_dec(:);

    MSE=sum((y1-y2).^2)/length(y1);

    %% PSNR
    impsnr=psnr(I_dec,I);

    %% Entropy
    entropy_enc=entropy(I_enc);

    %% Correlation
    Ienc_double=double(I_enc);

    horizontal=corr2( ...
        Ienc_double(:,1:end-1), ...
        Ienc_double(:,2:end));

    vertical=corr2( ...
        Ienc_double(1:end-1,:), ...
        Ienc_double(2:end,:));

    %% Store
    MSE_values(k)=MSE;
    PSNR_values(k)=impsnr;
    Entropy_values(k)=entropy_enc;
    Hcorr_values(k)=horizontal;
    Vcorr_values(k)=vertical;
    Time_values(k)=encryption_time;

    %% Display
    fprintf('Encrypted image size   = %d x %d\n', ...
        size(I_enc,1),size(I_enc,2));

    fprintf('Decrypted image size   = %d x %d\n', ...
        size(I_dec,1),size(I_dec,2));

    fprintf('MSE                    = %f\n',MSE);
    fprintf('PSNR                   = %f\n',impsnr);
    fprintf('Entropy                = %.6f\n',entropy_enc);
    fprintf('Horizontal Correlation = %.6f\n',horizontal);
    fprintf('Vertical Correlation   = %.6f\n',vertical);
    fprintf('Encryption Time        = %.6f seconds\n',encryption_time);

end

%% Final results

Results=table( ...
    n_values', ...
    MSE_values, ...
    PSNR_values, ...
    Entropy_values, ...
    Hcorr_values, ...
    Vcorr_values, ...
    Time_values, ...
    'VariableNames', ...
    {'n','MSE','PSNR','Entropy', ...
     'HorizontalCorrelation', ...
     'VerticalCorrelation', ...
     'EncryptionTime'});

fprintf('\n\n============================================\n');
fprintf('             FINAL RESULTS\n');
fprintf('============================================\n');

disp(Results);