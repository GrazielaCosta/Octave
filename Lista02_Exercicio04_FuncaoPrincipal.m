clc;
clear;
% Codigo modularizado, porem um um unico arquivo.

% =====================================================
% Funcao Principal: Define os dados do exercicio
% chama o Metodo de Newton-Raphson e os dois graficos.
% =====================================================

function Lista02_Exercicio04_FuncaoPrincipal()
  x0 = 3.0;
  tol = 1e-5;
  imax = 1000;

  fprintf("Metodo de Newton-Rapshon - Lista 02 - Exercicio 04\n");

  [xr, iter, valoresxr, erros] = metodoNewtonRaphson(x0, tol, imax);

  fprintf("Raiz aproximada: %.6f\n", xr);
  fprintf("Quantidade de iteracoes: %d\n", iter);

  grafico_animado(valoresxr);
  grafico_convergencia(erros);

endfunction

% =====================================================
% Funcao da equacao: Define a funcao matematica do
% exercicio.
% =====================================================

function y = funcao(x)
  y = 16*x*sin(x/10) - (37/2);
endfunction

% =====================================================
% Funcao da derivada: Define a derivada da funcao
% matematica do exercicio
% =====================================================

function y = derivada(x)
  y = 16*sin(x/10) + (8*(x/5)) * cos(x/10);
endfunction

% ======================================================
% Metodo de Newton-Rapshon: Exercucao do algoritmo
% numerico para encontrar a raiz.
% ======================================================

function [xr, iter, valoresxr, erros] = metodoNewtonRaphson(x0, tol, imax)
  iter = 0;
  xr = x0;
  valoresxr = [];
  erros = [];

  while iter < imax
    xrold = xr;
    xr = xrold - funcao(xrold)/derivada(xrold);

    iter = iter + 1;
    valoresxr(iter) = xr;

    erro = abs(xr - xrold);
    erros(iter) = erro;

    if erro < tol
      break;
    endif
  endwhile
endfunction

% ======================================================
% Grafico animado
% ======================================================

function grafico_animado(valoresxr);
  x = linspace(2.5, 4.2, 300);
  y = zeros(size(x));

  for k = 1:length(x)
    y(k) =  funcao(x(k));
  endfor

  for i = 1:length(valoresxr)
    figure(1);
    clf;
    plot(x, y, 'linewidth', 2, 'color', [0 0 0]);
    hold('on');

    plot(valoresxr(i), funcao(valoresxr(i)), 'o', ...
      'markerfacecolor', [1 0 0], 'markersize', 8);

      xlabel('x');
      ylabel('f(x)');
      grid('on');
      set(gca, 'fontsize', 14);
      xlim([2.5 4.2]);

      title(sprintf('Gráfico animado - f(x) = 16xsin(x/10) - (37/2)\n  Método de Newton-Raphson | Iteração %d de %d', ...
          i, length(valoresxr)));

          legend('f(x)', 'Estimativa da raiz', 'location', 'northwest');
          hold('off');
          pause(1.0);
  endfor
endfunction

% ======================================================
% Grafico de convergencia
% ======================================================

function grafico_convergencia(erros)
  figure(2);
  clf;

  semilogy(1:length(erros), erros, '-o', ...
    'linewidth', 2, 'color', [0 0 0], ...
    'markerfacecolor', [1 0 0], ...
    'markeredgecolor', [1 0 0], ...
    'markersize', 7);

    xlabel('Iteração');
    ylabel('Diferença entre aproximações');
    grid('on');
    set(gca, 'fontsize', 14);
    title('Gráfico de convergência - Método de Newton-Raphson');
    hold('off');
endfunction

Lista02_Exercicio04_FuncaoPrincipal();

