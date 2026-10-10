clc;
clear;

% Codigo modularizado, porem em um unico arquivo.

% =====================================================
% Funcao Principal: Define os dados do exercicio
% chama o metodo direto de Gauss-Jordan.
% =====================================================

function Lista03_Exercicio09_FuncaoPrincipal()

% =====================================================
% Reescrevendo o sistema como uma matriz aumentada
% e definindo a dimensão
% =====================================================

A = [1    6    3    -3     2;
     2    7    1     2     5;
     1    5    3    -3     3;
     0   -6   -2     3     6];

     [n, m] = size(A);

     [matrizA_Pivotada, matrizA_Final, solucao] = metodoGaussJordan(A);

     disp("Matriz A aumentada: \n");
     disp(A);

     disp("\nMatriz A apos o pivotamento:\n ");
     disp(matrizA_Pivotada);

     disp("\nMatriz A apos execucao do metodo direto de Gauss-Jordan:\n");
     disp(matrizA_Final);

     disp("\nSolucao do sistema:\n ");
     disp(solucao);

endfunction

% =====================================================
% Funcao auxiliar: Metodo de Gauss-Jordan
% =====================================================

function [matrizA_Pivotada, matrizA_Final, solucao] = metodoGaussJordan(A)

    [n, m] = size(A);

% =====================================================
% Pivotamento parcial da matriz aumentada
% =====================================================

  for i = 1:n-1
    [~, idx] = max(abs(A(i:n, i)));
    idx = idx + i - 1;
    if idx != i
      A([i, idx], :) = A([idx, i], :);
    endif
  endfor

  matrizA_Pivotada = A;

% =====================================================
% Metodo direto de Gauss-Jordan
% =====================================================

  for i = 1:n
    A(i, :) = A(i, :) / A(i, i);
    for idx = 1:n
      if idx != i
        fator = A(idx, i);
        A(idx, :) = A(idx, :) - fator * A(i, :);
      endif
    endfor
  endfor

  matrizA_Final = A;

  solucao = A(:, m);
endfunction

Lista03_Exercicio09_FuncaoPrincipal();
