clc;
clear;

function lista1_03()
  xr = metodoBisseccao(xl, xu, tol, imax)
  xl = 0.0;
  xu = 1.0;
  tol = 1e-5;
  imax = 1000;
endfunction

function y = funcao(x)
  y = x^3 - 2x^2 + x - 0.275;
endfunction

function xr = metodoBisseccao(xl, xu, imax, iter)
  inter = 0;
  xrold = xr;
  xr = (xl + xu) / 2;
  iter = iter + 1;
    if xr ~= 0
      ea = abs((xr - xrold / xr) * 100;
    endif
    test = f(xl)*f(xr)
      if test < 0
        xu = xr;
        elseif test > 0
          xl = xr;
        else
          ea = 0;
      endif
        if ea < es || inter >= imax
  endwhile
    metodoBisseccao = xr;
endfunction
