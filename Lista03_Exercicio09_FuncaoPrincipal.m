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
