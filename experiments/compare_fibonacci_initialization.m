clc;
clear;
close all;

%% 1. Network configuration
inputSize = 4;
hiddenSize = 5;
outputSize = 4;

epochs = 500;
learningRate = 0.01;

%% 2. Same training data for both experiments
rng(10);
X = rand(inputSize,500);
T = X;

%% 3. Fibonacci-derived initialization

numW1 = inputSize * hiddenSize;
numW2 = outputSize * hiddenSize;
numWeights = numW1 + numW2;

% Generate Fibonacci numbers
F = zeros(1, numWeights + 2);
F(1) = 0;
F(2) = 1;

for k = 3:numWeights + 2
    F(k) = F(k-1) + F(k-2);
end

fibValues = F(3:numWeights+2);

% Split the sequence between the two weight matrices
fibW1 = fibValues(1:numW1);
fibW2 = fibValues(numW1+1:numWeights);

% Normalize each layer independently
fibW1 = (fibW1 - mean(fibW1)) / std(fibW1);
fibW2 = (fibW2 - mean(fibW2)) / std(fibW2);

% Apply the same scaling used by random initialization
scale1 = sqrt(2/(inputSize + hiddenSize));
scale2 = sqrt(2/(hiddenSize + outputSize));

W1_fib = reshape(fibW1, hiddenSize, inputSize) * scale1;
W2_fib = reshape(fibW2, outputSize, hiddenSize) * scale2;

% Zero biases for both layers
b1_fib = zeros(hiddenSize,1);
b2_fib = zeros(outputSize,1);

fprintf('\nFIBONACCI INITIALIZATION\n');
fprintf('Number of weights: %d\n', numWeights);
fprintf('W1 size: %d x %d\n', size(W1_fib,1), size(W1_fib,2));
fprintf('W2 size: %d x %d\n', size(W2_fib,1), size(W2_fib,2));
fprintf('W1 standard deviation: %.6f\n', std(W1_fib(:)));
fprintf('W2 standard deviation: %.6f\n', std(W2_fib(:)));

%% 4. Conventional random initialization
rng(20);

W1_rand = randn(hiddenSize,inputSize)*scale1;
W2_rand = randn(outputSize,hiddenSize)*scale2;

b1_rand = zeros(hiddenSize,1);
b2_rand = zeros(outputSize,1);

%% 5. Initial weight statistics
fprintf('\nINITIAL WEIGHT STATISTICS\n');

fprintf('Fibonacci W1 std: %.6f\n',std(W1_fib(:)));
fprintf('Random W1 std:    %.6f\n',std(W1_rand(:)));

fprintf('Fibonacci W2 std: %.6f\n',std(W2_fib(:)));
fprintf('Random W2 std:    %.6f\n',std(W2_rand(:)));

%% 6. Train both networks
[W1_fib,W2_fib,b1_fib,b2_fib,lossFib] = ...
    trainNetwork(X,T,W1_fib,W2_fib,b1_fib,b2_fib, ...
                 epochs,learningRate);

[W1_rand,W2_rand,b1_rand,b2_rand,lossRand] = ...
    trainNetwork(X,T,W1_rand,W2_rand,b1_rand,b2_rand, ...
                 epochs,learningRate);

%% 7. Display comparison
fprintf('\nTRAINING COMPARISON\n');

fprintf('Fibonacci initial loss: %.8f\n',lossFib(1));
fprintf('Fibonacci final loss:   %.8f\n',lossFib(end));

fprintf('\nRandom initial loss: %.8f\n',lossRand(1));
fprintf('Random final loss:   %.8f\n',lossRand(end));

%% 8. Plot loss curves
figure;

plot(lossFib,'LineWidth',1.5);
hold on;
plot(lossRand,'LineWidth',1.5);

xlabel('Epoch');
ylabel('Mean Squared Error');

title('Fibonacci vs Random Initialization');
legend('Fibonacci','Random');
grid on;

%% 9. Local training function
function [W1,W2,b1,b2,lossHistory] = ...
    trainNetwork(X,T,W1,W2,b1,b2,epochs,lr)

    lossHistory = zeros(epochs,1);

    for epoch = 1:epochs

        % Forward propagation
        Z1 = W1*X + b1;
        H = 1./(1+exp(-Z1));

        Z2 = W2*H + b2;
        Y = 1./(1+exp(-Z2));

        % Loss
        E = Y-T;
        lossHistory(epoch) = mean(E(:).^2);

        % Backpropagation
        dZ2 = (2/numel(E))*E.*Y.*(1-Y);

        dW2 = dZ2*H';
        db2 = sum(dZ2,2);

        dH = W2'*dZ2;
        dZ1 = dH.*H.*(1-H);

        dW1 = dZ1*X';
        db1 = sum(dZ1,2);

        % Gradient descent
        W2 = W2-lr*dW2;
        b2 = b2-lr*db2;

        W1 = W1-lr*dW1;
        b1 = b1-lr*db1;

    end
end