clc;
clear;
% Codigo modularizado, porem em um unico arquivo.

%==================================================
% Funcao Principal: Define os dados do exercicio
% chama o Metodo da Bisseccao e os dois graficos.
%==================================================
function Lista01_Exercicio03_FuncaoPrincipal()
    xl = 1.0;
    xu = 1.5;
    tol = 1e-5;
    imax = 1000;

    fprintf("Metodo da Bisseccao - Lista 01 - Exercicio 03\n");

    [xr, iter, valoresxr, erros] = metodoBisseccao(xl, xu, tol, imax);
    grafico_animado(valoresxr, xl, xu);
    grafico_convergencia(erros);

    fprintf("Raiz aproximada: %.6f\n", xr)
    fprintf("Quantidade de iteracoes: %d\n", iter)
endfunction

%==================================================
% Funcao da Equacao: Define a funcao matematica do
% exercicio.
%==================================================
function y = funcao(x)
    y = x^3 - 2*x^2 + x - 0.275;
endfunction

%==================================================
% Metodo da Bissecao: Execucao do algoritmo numerico
% para encontrar a raiz.
%==================================================
function [xr, iter, valoresxr, erros] = metodoBisseccao(xl, xu, tol, imax)
    iter = 0;
    ea = 100;
    xr = 0;
    valoresxr = [];
    erros = [];

    while ea > tol && iter < imax
        xrold = xr;
        xr = (xl + xu) / 2;
        iter = iter + 1;
        valoresxr(iter) = xr;

      if xr ~= 0
         ea = abs((xr - xrold) / xr) * 100;
      endif

      if iter > 1
        erros(iter - 1) = ea;
      endif

      test = funcao(xl)*funcao(xr);

      if test < 0
        xu = xr;
      elseif test > 0
            xl = xr;
      else
            ea = 0;
      endif
    endwhile
endfunction

%==================================================
% Grafico animado
%==================================================
function grafico_animado(valoresxr, xl, xu)
  x = linspace(xl, xu, 300);
  y = zeros(size(x));

  for k = 1:length(x)
     y(k) = funcao(x(k));
  endfor

  for i = 1:length(valoresxr)
    figure(1);
    clf;
    plot(x, y, 'linewidth', 2);
    hold('on');

  plot(valoresxr(i), funcao(valoresxr(i)), 'o', 'markerfacecolor', [1 0 0], 'markersize', 8);

  xlabel('x');
  ylabel('f(x)');
  grid('on');
  set(gca, 'fontsize', 14);
  xlim([xl xu]);
  title(sprintf('Grafico animado - f(x) = x^3 - 2x^2 + x - 0.275 | Iteracao %d de %d', i, length(valoresxr)));
  legend('f(x)', 'Estimativa da raiz', 'location', 'northwest');
  hold('off');
  pause(0.5);

  endfor
endfunction

%==================================================
% Grafico de convergencia
%==================================================
function grafico_convergencia(erros)
  figure(2);
  clf;

  semilogy(2:length(erros)+1, erros, '-o','linewidth', 2, 'color', [0 0 1], 'markerfacecolor', [1 0 0], 'markeredgecolor', [1 0 0], 'markersize', 7);
  xlabel('Iteracao');
  ylabel('Erro relativo aproximado(%)');
  grid('on');
  set(gca, 'fontsize', 14);
  title('Grafico de convergencia - Metodo da Bisseccao');
  hold('off');

endfunction

Lista01_Exercicio03_FuncaoPrincipal();
