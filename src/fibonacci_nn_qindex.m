function qIndex = fibonacci_nn_qindex(M,N,roundNo,totalRounds,seed)

% Fibonacci-initialized neural network
% Output: selected Q-matrix power for every 2x2 block

inputSize = 4;
hiddenSize = 8;
outputSize = 5;

%% Generate Fibonacci-derived weights
numWeights = inputSize*hiddenSize + hiddenSize*outputSize;

F = zeros(1,numWeights+2);
F(1) = 0;
F(2) = 1;

for k = 3:numWeights+2
    F(k) = F(k-1)+F(k-2);
end

fib = F(3:end);

% Bound the weights to avoid excessively large values
fibWeights = mod(fib,257)/128 - 1;

W1 = reshape(fibWeights(1:32),hiddenSize,inputSize);
W2 = reshape(fibWeights(33:72),outputSize,hiddenSize);

b1 = zeros(hiddenSize,1);
b2 = zeros(outputSize,1);

%% Generate one output for every 2x2 block
numRows = M/2;
numCols = N/2;

qIndex = zeros(numRows,numCols);

for i = 1:numRows
    for j = 1:numCols

        % Four network input features
        X = [i/numRows;
             j/numCols;
             mod(seed,997)/997;
             roundNo/totalRounds];

        % Forward propagation
        H = tanh(W1*X+b1);
        Y = W2*H+b2;

        % Select one of five Fibonacci transformations
        [~,qIndex(i,j)] = max(Y);

    end
end

end