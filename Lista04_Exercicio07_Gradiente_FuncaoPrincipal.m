clc;
clear;

% Codigo modularizado, porem em um unico arquivo.

% =====================================================
% Funcao Principal: Define os dados do exercicio
% e chama o metodo do Gradiente.
% =====================================================

function Lista04_Exercicio07_Gradiente_FuncaoPrincipal()
  x0 = [2; -3];
  tol = 1e-3;
  imax = 1000;

  ######Testes dos valores para Alpha######
  #valoresAlpha = [0.1, 0.5, 1.0, 1.5];
  #valoresAlpha = [1.5, 1.7, 1.8, 1.9, 1.95];
  #valoresAlpha = [1.75, 1.8, 1.82, 1.85, 1.88];
  #(Escolhido):
  valoresAlpha = [1.80, 1.805, 1.81, 1.815, 1.82];
  #valoresAlpha = [1.90, 1.92, 1.923, 1.925, 1.93];

  disp("Metodo do Gradiente\n");
  disp("                    Testes de valores de alpha: ");

  fprintf("\n  Alpha  |  Iteracoes  |     x1      |      x2     |     f(x)\n");

  for i = 1:length(valoresAlpha)
    alpha = valoresAlpha(i);

    [pontoFinal, iteracoes, historico, diferencas] = ...
    metodoGradiente(x0, alpha, tol, imax);

    fprintf("%8.4f %10d    %12.6f %12.6f  %12.6f\n", ...
        alpha, iteracoes, pontoFinal(1), ...
        pontoFinal(2), funcaoObjetivo(pontoFinal));
  endfor

% =====================================================
% Executando o metodo com o alpha escolhido
% =====================================================

  alpha = 1.8;

  [pontoFinal, iteracoes, historico, diferencas] = ...
    metodoGradiente(x0, alpha, tol, imax);

    fprintf("\nResultado do Metodo do Gradiente: \n\n");
    fprintf("Alpha utilizado: %.6f\n", alpha);
    fprintf("Ponto otimo calculado: (%.6f, %.6f)\n", ...
            pontoFinal(1), pontoFinal(2));
    fprintf("Valor da funcao: %.6f\n", funcaoObjetivo(pontoFinal));
    fprintf("Numero de iteracoes: %d\n", iteracoes);

    graficoConvergencia(diferencas);
endfunction

% =====================================================
% Funcao auxiliar: Funcao objetivo do exercicio
% =====================================================

function resultado = funcaoObjetivo(x)
  resultado = 0.26 * (x(1)^2 + x(2)^2) - 0.48*x(1)*x(2);
endfunction

% =====================================================
% Funcao auxiliar: Metodo do Gradiente
% =====================================================

function [pontoFinal, iteracoes, historico, diferencas] = ...
          metodoGradiente(x0, alpha, tol, imax)

  x = x0;
  iteracoes = 0;
  historico = x0;
  diferencas = [];

  while iteracoes < imax

    #Calculo do vetor Gradiente
    gradiente = [0.52 * x(1) - 0.48 * x(2);
                 0.52 * x(2) - 0.48 * x(1)];

    #Calculo do novo ponto
    novoPonto = x - alpha * gradiente;

    #Calculando a diferença entre os pontos
    diferenca = norm(novoPonto - x);

    #Atualizando o ponto atual
    x = novoPonto;
    iteracoes = iteracoes + 1;

    #Armazenando os resultados
    historico(:, iteracoes + 1) = x;
    diferencas(iteracoes) = diferenca;

    if diferenca < tol
      break;
    endif

  endwhile

  pontoFinal = x;

endfunction

% =====================================================
% Grafico de convergencia
% =====================================================

function graficoConvergencia(diferencas)

  figure;

  semilogy(1:length(diferencas), diferencas, "-o");

  xlabel("Numero de iteracoes", "FontSize", 13);
  ylabel("Diferenca entre os pontos", "FontSize", 13);
  title({"Convergencia do Metodo do Gradiente", ...
           "f(x1,x2) = 0.26(x1^2 + x2^2) - 0.48x1x2"}, ...
           "FontSize", 15);

  set(gca, "FontSize", 15);
  grid on;
endfunction

Lista04_Exercicio07_Gradiente_FuncaoPrincipal();
