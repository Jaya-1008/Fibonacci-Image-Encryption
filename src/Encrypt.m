
function [I_enc, SS] = Encrypt(I, rounds, n, seed)

% Image encryption:
% 1. Six-dimensional chaotic permutation
% 2. Fibonacci-weighted neural-network selector
% 3. Fibonacci Q-matrix diffusion

if nargin < 2 || isempty(rounds)
    rounds = 2;
end

if nargin < 3 || isempty(n)
    n = 10;
end

if nargin < 4 || isempty(seed)
    seed = 12345;
end

if ~ismatrix(I)
    error('Encrypt expects a 2-D grayscale image.');
end

if rounds < 1 || n < 1 || ...
        rounds ~= floor(rounds) || n ~= floor(n)
    error('rounds and n must be positive integers.');
end

% Preserve original dimensions
originalSize = size(I);

% Convert image to double
I = double(I);

% Pad image to even dimensions
[M,N] = size(I);

if mod(M,2) ~= 0
    I(end+1,:) = 0;
end

if mod(N,2) ~= 0
    I(:,end+1) = 0;
end

[M,N] = size(I);
MN = M*N;

SS = cell(1,rounds);

% Generate Fibonacci sequence
maxK = n + 4;

F = zeros(1,maxK+2);
F(1) = 0;
F(2) = 1;

for k = 3:length(F)
    F(k) = F(k-1)+F(k-2);
end

% ODE parameters
a = 10;
b = 8/3;
c = 28;
d = -1;
e = 8;
r = 3;

% Original six-dimensional ODE system
odefun = @(t,x) [
    a*(x(2)-x(1))+x(4)-x(5)-x(6);
    c*x(1)-x(2)-x(1)*x(3);
    -b*x(3)+x(1)*x(2);
    d*x(4)-x(2)*x(3);
    e*x(6)+x(3)*x(2);
    r*x(1)
];

% ODE solver options
options = odeset('RelTol',1e-6,'AbsTol',1e-9);

for round_iter = 1:rounds

    %% STEP 1: Hyperchaotic permutation

    P = double(I(:));

    % Image-dependent initial condition
    x = zeros(1,6);

    x(1) = (sum(P)+MN)/(MN+2^23);

    for k = 2:6
        x(k) = mod(x(k-1)*1e6,1);
    end

    % Request MN output samples over [0,10]
    tspan = linspace(0,10,MN);

    [~,Y] = ode45(odefun,tspan,x,options);

    % Check integration output
    if size(Y,1) ~= MN || any(~isfinite(Y(:)))
        error(['ODE integration failed in round %d. ', ...
               'Returned %d samples; expected %d.'], ...
               round_iter,size(Y,1),MN);
    end

    % Generate chaotic sorting sequence
    L = sum(Y,2);

    if any(~isfinite(L))
        error('Non-finite chaotic sequence generated.');
    end

    [~,S] = sort(L);

    % Permute pixels
    R = P(S);

    R_ = reshape(R,M,N);

    %% STEP 2: Neural-network Fibonacci selector

    qIndex = fibonacci_nn_qindex( ...
        M,N,round_iter,rounds,seed);

    % Validate selector output
    if ~isequal(size(qIndex),[M/2,N/2])
        error('NN selector returned an incorrect map size.');
    end

    if any(qIndex(:) < 1 | qIndex(:) > 5 | ...
            qIndex(:) ~= floor(qIndex(:)))
        error('NN selector must return integer values from 1 to 5.');
    end

    %% STEP 3: Fibonacci Q-matrix diffusion

    C = zeros(M,N);

    for i = 1:2:M

        for j = 1:2:N

            blockRow = (i+1)/2;
            blockCol = (j+1)/2;

            q = qIndex(blockRow,blockCol);

            % Selected Fibonacci exponent
            k = n+q-1;

            % Fibonacci Q^k
            Ak = [
                F(k+2), F(k+1);
                F(k+1), F(k)
            ];

            % Extract 2x2 block
            Cx = R_(i:i+1,j:j+1);

            % Diffusion modulo 256
            C(i:i+1,j:j+1) = mod(Cx*Ak,256);

        end
    end

    % Save information needed for decryption
    SS{round_iter} = struct( ...
        'permutation',S, ...
        'qIndex',qIndex);

    % Next encryption round
    I = C;

end

I_enc = uint8(mod(I,256));

% Store original dimensions for possible cropping during decryption
SS{1}.originalSize = originalSize;

end
