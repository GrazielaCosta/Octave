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

     disp("Matriz A apos o pivotamento: ");
     disp(matrizA_Pivotada);

     disp("Matriz A apos execucao do metodo direto da Eliminacao Gaussiana: ");
     disp(matrizA_Final);

     disp("Solucao do sistema: ");
     disp(solucao);
end

Lista03_Exercicio01_FuncaoPrincipal();
