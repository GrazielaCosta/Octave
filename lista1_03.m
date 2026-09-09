clc;
clear;

function lista1_03()
    xl = 1.0;
    xu = 1.5;
    tol = 1e-5;
    imax = 1000;

    [xr, iter] = metodoBisseccao(xl, xu, tol, imax);
    fprintf("Raiz aproximada: %.6f\n", xr)
    fprintf("Quantidade de iteracoes: %d\n", iter)
endfunction

function y = funcao(x)
    y = x^3 - 2*x^2 + x - 0.275;
endfunction

function [xr, iter] = metodoBisseccao(xl, xu, tol, imax)
    iter = 0;
    ea = 100;
    xr = 0;
  fprintf("\nPrimeiras 5 iteracoes:\n");
    while ea > tol && iter < imax
      xrold = xr;
      xr = (xl + xu) / 2;
      iter = iter + 1;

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
lista1_03();
