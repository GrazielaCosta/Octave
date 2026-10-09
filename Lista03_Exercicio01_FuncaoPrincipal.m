clc;
clear;

% Codigo modularizado, porem em um unico arquivo.

% =====================================================
% Funcao Principal: Define os dados do exercicio
% chama o metodo direto da Eliminação Gaussiana.
% =====================================================

function Lista03_Exercicio01_FuncaoPrincipal()

% =====================================================
% Reescrevendo o sistema como uma matriz aumentada
% e definindo a dimensão
% =====================================================

A = [1    6    3    -3     2;
     2    7    1     2     5;
     1    5    3    -3     3;
     0   -6   -2     3     6];

     [n, m] = size(A);

     [matrizA_Pivotada, matrizA_Final, solucao] = metodoEliminacaoGaussiana(A);

     disp("Matriz A aumentada: \n");
     disp(A);

     disp("\nMatriz A apos o pivotamento:\n ");
     disp(matrizA_Pivotada);

     disp("\nMatriz A apos execucao do metodo direto da Eliminacao Gaussiana:\n");
     disp(matrizA_Final);

     disp("\nSolucao do sistema:\n ");
     disp(solucao);
endfunction

% ======================================================
% Funcao auxiliar: metodo direto da Eliminacao Gaussiana
% ======================================================

function [matrizA_Pivotada, matrizA_Final, solucao] = metodoEliminacaoGaussiana(A)

  [n, m] = size(A);

% ======================================================
% Pivotamento parcial da matriz aumentada
% ======================================================

  for i = 1:n-1
    [~, idx] = max(abs(A(i:n, i)));
    idx = idx + i - 1;
    if idx != i
      A([i, idx], :) = A([idx, i], :);
    endif
  endfor

  matrizA_Pivotada = A;

% ======================================================
% Metodo direto da Eliminacao Gaussiana
% ======================================================

  for i = 1:n-1
    for idx = i+1:n
      fator = A(idx, i) / A(i, i);
      A(idx, :) = A(idx, :) - fator * A(i, :);
    endfor
  endfor

  matrizA_Final = A;

  solucao = zeros(n,1);
  for i = n:-1:1
    soma = 0;
    for idx = i+1:n
      soma = soma + A(i, idx) * solucao(idx);
    endfor
      solucao(i) = (A(i, m) - soma) / A(i, i);
  endfor
endfunction

Lista03_Exercicio01_FuncaoPrincipal();
