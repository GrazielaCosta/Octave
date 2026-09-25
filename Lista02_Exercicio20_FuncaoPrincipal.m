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

  grafico_animado(valoresxr);
  grafico_convergencia(erros);

endfunction

% =====================================================
% Funcao da equacao: Define a funcao matematica
% do exercicio.
% =====================================================

function y = funcao(x)
  y = 16.*x.*sin(x./10) - (37/2);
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

% ======================================================
% Grafico animado
% ======================================================

function grafico_animado(valoresxr)

  x = linspace(2.5, 4.2, 300);
  y = funcao(x);

  for k = 1:length(x);
    y(k) = funcao(x(k));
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

    title(sprintf('Gráfico animado - f(x) = 16xsin(x/10) - (37/2)\n Método da Secante | Iteração %d de %d', ...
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
    title('Gráfico de convergência - Método da Secante');
    hold('off');
endfunction

Lista02_Exercicio20_FuncaoPrincipal();
