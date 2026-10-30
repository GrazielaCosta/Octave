clc;
clear;

% Codigo modularizado, porem em um unico arquivo.

% =====================================================
% Funcao Principal - Metodo de Newton
% =====================================================

function Lista04_Exercicio07_Newton_FuncaoPrincipal()
  pontoInicial = [2; -3];
  tol = 1e-3;
  imax = 1000;
  alpha = 1;

  [pontoFinal, iteracoes, historico, diferencas] = ...
   metodoNewton(pontoInicial, alpha, tol, imax);

   fprintf("\nResultado do Metodo de Newton:\n\n");
   fprintf("Ponto final: (%.6f, %.6f)\n", ...
            pontoFinal(1), pontoFinal(2));
   fprintf("Numero de iteracoes:  %d\n", iteracoes);
   fprintf("\nCinco primeira iteracoes do método:\n");
   fprintf("\nIteracao | Ponto anterior | Ponto atual | Diferenca\n");

   quantidade = min(5, iteracoes);
    for i = 1:quantidade

        pontoAnterior = historico(:, i);
        pontoAtual = historico(:, i+1);
        diferenca = diferencas(i);

        fprintf("%d | (%.6f, %.6f) | (%.6f, %.6f) | %.6f\n", ...
                i, pontoAnterior(1), pontoAnterior(2), ...
                pontoAtual(1), pontoAtual(2), diferenca);

    endfor

    graficoConvergencia(diferencas);
endfunction

% =====================================================
% Funcao auxiliar - Funcao objetivo do exercicio
% =====================================================

function resultado = funcaoObjetivo(ponto)

    x1 = ponto(1);
    x2 = ponto(2);

    resultado = 0.26*(x1^2 + x2^2) - 0.48*x1*x2;

endfunction

% =====================================================
% Metodo de Newton
% =====================================================

function [ponto, iteracoes, historico, diferencas] = ...
    metodoNewton(pontoInicial, alpha, tol, imax)

    ponto = pontoInicial;
    iteracoes = 0;
    historico = ponto;
    diferencas = [];

    #Matriz Hessiana
    H = [0.52, -0.48;
         -0.48, 0.52];

    while iteracoes < imax

      #Calculo do vetor gradiente
      gradiente = [0.52 * ponto(1) - 0.48*ponto(2);
                   0.52*ponto(2) - 0.48*ponto(1)];

      #Calculo da direcao
      direcao = H / gradiente;

      #Atualizacao do ponto
      novoPonto = ponto - alpha * direcao;

      #Calculando a diferenca entre  os pontos
      diferenca = norm(novoPonto - ponto);

      #Atualizando o historico
      ponto = novoPonto;
      iteracoes = iteracoes + 1;
      historico(:, iteracoes + 1) = ponto;
      diferencas(iteracoes) = diferenca;

      if diferenca < tol
        break;
      endif

    endwhile

endfunction

% =====================================================
% Grafico de Convergencia
% =====================================================

function graficoConvergencia(diferencas)

    figure;

    semilogy(1:length(diferencas), diferencas, ...
             "-o", "LineWidth", 1.5, "MarkerSize", 5);

    xlabel("Numero de iteracoes", "FontSize", 13);
    ylabel("Diferenca entre os pontos", "FontSize", 13);

    title({"Convergencia do Metodo de Newton", ...
           "f(x1,x2) = 0.26(x1^2 + x2^2) - 0.48x1x2"}, ...
           "FontSize", 15);

    set(gca, "FontSize", 11);

    grid on;

endfunction

Lista04_Exercicio07_Newton_FuncaoPrincipal();
