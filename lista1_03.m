clc;
clear;

%==================================================
%Funcao Principal: Define os dados do exercicios
%e chamando o Metodo da Bisseccao.
%==================================================

function lista1_03()
    xl = 1.0;
    xu = 1.5;
    tol = 1e-5;
    imax = 1000;

    [xr, iter, valoresxr] = metodoBisseccao(xl, xu, tol, imax);
    %disp(valoresxr);
    grafico_animado(valoresxr, xl, xu);

    fprintf("Raiz aproximada: %.6f\n", xr)
    fprintf("Quantidade de iteracoes: %d\n", iter)
endfunction

%==================================================
%Funcao da Equacao: Define a funcao matematica do
%exercicio.
%==================================================

function y = funcao(x)
    y = x^3 - 2*x^2 + x - 0.275;
endfunction

%==================================================
%Metodo da Bissecao: Execucao do algoritmo numerico
%para encontrar a raiz.
%==================================================

function [xr, iter, valoresxr] = metodoBisseccao(xl, xu, tol, imax)
    iter = 0;
    ea = 100;
    xr = 0;
    valoresxr = [];

  fprintf("\nPrimeiras 5 iteracoes:\n");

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

function grafico_animado(valoresxr, xl, xu)
  figure(1);
  clf;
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
      title('Convergencia animada - Metodo da Bissecao');
      legend('Aproximacao atual da raiz');
      hold('off');
      %title(sprintf('Iteracao %d de %d', i, length(valoresxr)));
      pause(0.5);
    endfor
endfunction
lista1_03();
