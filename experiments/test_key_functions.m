
clc;
clear;
close all;

M = 512;
N = 512;

roundNo = 1;
totalRounds = 2;

seed1 = 12345;
seed2 = 12344;

%% Test permutation generation

S1 = generate_key_permutation(M,N,seed1,roundNo);
S2 = generate_key_permutation(M,N,seed2,roundNo);

fprintf('PERMUTATION TEST\n');
fprintf('Different permutation positions: %d\n',nnz(S1 ~= S2));

%% Test neural-network selector

q1 = fibonacci_nn_qindex(M,N,roundNo,totalRounds,seed1);
q2 = fibonacci_nn_qindex(M,N,roundNo,totalRounds,seed2);

fprintf('\nNEURAL NETWORK TEST\n');
fprintf('Changed selector entries: %d\n',nnz(q1 ~= q2));
fprintf('Total selector entries: %d\n',numel(q1));

fprintf('Selector change: %.4f %%\n', ...
    100*nnz(q1 ~= q2)/numel(q1));
