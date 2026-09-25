clc;
clear;
% Codigo modularizado, porem um um unico arquivo.

% =====================================================
% Funcao Principal: Define os dados do exercicio
% chama o Metodo da Secante e os dois graficos.
% =====================================================

function Lista02_Exercicio20_FuncaoPrincipal()
  xmenos1 = 0;
  x0 = 3.0;
  tol = 1e-5;
  imax = 1000;

  fprintf("Metodo da Secante - Lista 02 - Exercicio 20\n");

  [xr, iter, valoresxr, erros] = metodoDaSecante(xmenos1, x0, tol, imax);

  fprintf("Raiz aproximada: %.6f\n", xr);
  fprintf("Quantidade de iteracoes: %d\n", iter);

  grafico_animado(xr);
  grafico_convergencia(valoresxr, erros);

endfunction

% =====================================================
% Funcao da equacao: Define a funcao matematica
% do exercicio.
% =====================================================

function y = funcao(x)
  y = 16*x*sin(x/10) - (37/2);
endfunction

% ======================================================
% Metodo da Secante: Exercucao do algoritmo
% numerico para encontrar a raiz.
% ======================================================

function [xr, iter, valoresxr, erros] = metodoDaSecante(xmenos1, x0, tol, imax)
  valoresxr = [];
  erros = [];
  iter = 0;

  while iter < imax

    xr = x0 - (funcao(x0) * (xmenos1 - x0)) / (funcao(xmenos1) - funcao(x0));
    iter = iter + 1;
    erro = abs(xr - x0);
    valoresxr(iter) = xr;
    erros(iter) = erro;

    if erro < tol
      break;
    endif

    xmenos1 = x0;
    x0 = xr;
  end

endfunction
Lista02_Exercicio20_FuncaoPrincipal();
