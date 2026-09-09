clc;
clear;

%==================================================
% Funcao Principal: Define os dados do exercicio
% chama o Metodo da Bisseccao e os dois graficos.
%==================================================
function lista1_03()
    xl = 1.0;
    xu = 1.5;
    tol = 1e-5;
    imax = 1000;

    fprintf("Metodo da Bisseccao - Lista 01 - Exercicio 03\n");
    fprintf("Primeiras 5 iteracoes:\n");

    [xr, iter, valoresxr, erros] = metodoBisseccao(xl, xu, tol, imax);
    grafico_animado(valoresxr, xl, xu);
    grafico_convergencia(erros);

    fprintf("\nRaiz aproximada: %.6f\n", xr)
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

      %Exibicao das 5 primeiras iteracoes apenas para conferencia do relatorio
      if iter <= 5
         fprintf("Iteracao %d: xr = %.6f\n", iter, xr);
      endif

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
% Graficos de convergencia(erros) e de convergencia
% animado.
%==================================================
function grafico_convergencia(erros)
  figure(2);
  clf;

  semilogy(2:length(erros)+1, erros, '-o');
  xlabel('Iteracao');
  ylabel('Erro (%)');
  grid('on');
  set(gca, 'fontsize', 14);
  title('Convergencia (erros) - Metodo da Bisseccao');
  hold('off');

endfunction

function grafico_animado(valoresxr, xl, xu)
  x = linspace(xl, xu, 300);
  y = zeros(size(x));

  for k = 1:length(x)
     y(k) = funcao(x(k));
  endfor

  for i = 1:length(valoresxr)
    figure(1);
    clf;
    plot(x, y);
    hold('on');

    plot(valoresxr(i), funcao(valoresxr(i)), 'o');

    xlabel('x');
    ylabel('f(x)');
    grid('on');
    set(gca, 'fontsize', 14);
    xlim([xl xu]);
    title('Convergencia animada - Metodo da Bisseccao');
    legend('Aproximacao atual da raiz');
    hold('off');
    pause(0.5);
    endfor
endfunction

lista1_03();
