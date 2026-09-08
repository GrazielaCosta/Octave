clc;
clear;

function lista1_03()
    xl = 1.0;
    xu = 1.5;
    tol = 1e-5;
    imax = 1000;

    xr = metodoBisseccao(xl, xu, tol, imax);
    fprintf("Raiz aproximada: %.6f\n", xr);
endfunction

function y = funcao(x)
    y = x^3 - 2*x^2 + x - 0.275;
endfunction

function xr = metodoBisseccao(xl, xu, tol, imax)
    inter = 0;
    ea = 100;
    xr = 0;

    while ea > tol && inter < imax
      xrold = xr;
      xr = (xl + xu) / 2;
      inter = inter + 1;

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
