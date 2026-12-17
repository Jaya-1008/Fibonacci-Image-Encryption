
function S = generate_key_permutation(M,N,seed,roundNo)

% Reproducible key-dependent permutation using the
% six-dimensional chaotic system.

if mod(M,2) ~= 0 || mod(N,2) ~= 0
    error('Image dimensions must be even.');
end

if ~isscalar(seed) || ~isfinite(seed) || seed < 0 || seed ~= floor(seed)
    error('Seed must be a nonnegative integer.');
end

MN = M*N;

%% Six-dimensional chaotic system parameters

a = 10;
b = 8/3;
c = 28;
d = -1;
e = 8;
r = 3;

odefun = @(t,x) [
    a*(x(2)-x(1))+x(4)-x(5)-x(6);
    c*x(1)-x(2)-x(1)*x(3);
    -b*x(3)+x(1)*x(2);
    d*x(4)-x(2)*x(3);
    e*x(6)+x(3)*x(2);
    r*x(1)
];

%% Generate key-dependent initial conditions

% Different seed and round produce different initial conditions.
keyValue = mod(double(seed) + 104729*double(roundNo), 2^32-1);

primeValues = [1543 3079 6151 12289 24593 49157];

x0 = zeros(6,1);

for k = 1:6
    u = mod(keyValue*primeValues(k) + 7919*k,104729)/104729;
    x0(k) = 0.1 + u;
end

%% Solve the chaotic system

tspan = linspace(0,10,MN);

options = odeset('RelTol',1e-6,'AbsTol',1e-9);

[~,Y] = ode45(odefun,tspan,x0,options);

if size(Y,1) ~= MN || any(~isfinite(Y(:)))
    error('Chaotic system failed to generate a valid sequence.');
end

%% Generate permutation

L = sum(Y,2);

if any(~isfinite(L))
    error('Non-finite chaotic sequence generated.');
end

[~,S] = sort(L);

end
