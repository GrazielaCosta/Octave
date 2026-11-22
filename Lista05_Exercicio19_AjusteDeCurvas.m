clc;
clear;

% Codigo modularizado, porem em um unico arquivo.

% =====================================================
% Funcao Principal - Ajuste de Curvas
% =====================================================

function Lista05_Exercicio19_AjusteDeCurvas()

    #Dados do exercicio
    x = [0, 1, 2, 3, 4, 5];
    y = [0, 0.5, 0.8, 0.9, 0.941176, 0.961538];

    numAmostras = length(x);
    ordemPolinomio = 3;
    pontoEstimado = 4.7;

    #Calculo dos coeficientes do polinomio
    a = minimosQuadradosAjustePolinomial( ...
        x, y, numAmostras, ordemPolinomio);

    #Calculo dos  valores estimados pelo polinomio
    yEstimado = polyval(flipud(a), x);

    #Valor estimado para x = 4.7
    resultado = polyval(flipud(a), pontoEstimado);

    #Calculo dos  coeficientes de determinacao e correlacao
    [Sr, St, r2, r] = coeficientesAjuste(y, yEstimado);

    #Resultados
    fprintf("Resultado do Ajuste de Curvas:\n\n");

    fprintf("Ordem do polinomio: %d\n", ordemPolinomio);

    fprintf("\nCoeficientes encontrados:\n");
    fprintf("a0 = %.12f\n", a(1));
    fprintf("a1 = %.12f\n", a(2));
    fprintf("a2 = %.12f\n", a(3));
    fprintf("a3 = %.12f\n", a(4));

    fprintf("\nPolinomio ajustado:\n");
    fprintf("P(x) = %.12f + %.12fx", a(1), a(2));
    fprintf(" + (%.12f)x^2", a(3));
    fprintf(" + %.12fx^3\n", a(4));

    fprintf("\nEstimativa para x = %.2f:\n", pontoEstimado);
    fprintf("P(%.2f) = %.12f\n", pontoEstimado, resultado);

    fprintf("\nCalculo dos coeficientes:\n");
    fprintf("Sr = %.12f\n", Sr);
    fprintf("St = %.12f\n", St);
    fprintf("r2 = %.12f\n", r2);
    fprintf("r = %.12f\n", r);

    graficoAjuste(x, y, a);

endfunction

% =====================================================
% Funcao auxiliar - Minimos Quadrados
% =====================================================

function a = minimosQuadradosAjustePolinomial( ...
    x, y, numAmostras, ordemPolinomio)

    #Matriz aumentada
    Aa = zeros((ordemPolinomio + 1), ...
               (ordemPolinomio + 2));

    for oo = 1:(ordemPolinomio + 1)

        for oo2 = 1:oo

            k = oo + oo2 - 2;
            soma = sum(x(1:numAmostras).^k);

            Aa(oo, oo2) = soma;
            Aa(oo2, oo) = soma;

        end

        soma = sum(y(1:numAmostras) .* ...
                   (x(1:numAmostras)).^(oo - 1));

        Aa(oo, (ordemPolinomio + 2)) = soma;

    end

    A = Aa(:, 1:(end - 1));
    b = Aa(:, end);

    a = A\b;

endfunction

% =====================================================
% Funcao auxiliar - Coeficientes do Ajuste
% =====================================================

function [Sr, St, r2, r] = coeficientesAjuste(y, yEstimado)

    #Calculo da media dos valores observados
    mediaY = mean(y);

    #Calculo da soma dos quadrados dos residuos
    Sr = sum((y - yEstimado).^2);

    #Calculo da soma dos quadrados em relacao a media
    St = sum((y - mediaY).^2);

    #Calculo do coeficiente de determinacao
    r2 = (St - Sr) / St;

    #Calculo do coeficiente de correlacao
    r = sqrt(r2);

endfunction


% =====================================================
% Grafico do Ajuste de Curvas
% =====================================================

function graficoAjuste(x, y, a)

    xCurva = linspace(min(x), max(x), 200);

    #Calculo dos valores da curva ajustada
    yCurva = polyval(flipud(a), xCurva);

    figure("Name", "Ajuste de Curvas - Grau 3", ...
           "NumberTitle", "off");

    plot(x, y, "o", ...
         "MarkerSize", 8, ...
         "LineWidth", 1.8);

    hold on;

    plot(xCurva, yCurva, "-", ...
         "LineWidth", 2);

    xlabel("Valores de X", "FontSize", 14);
    ylabel("Valores de Y", "FontSize", 14);

    titulo = "Ajuste de Curvas - Polinômio de Grau 3";

    polinomio = sprintf( ...
        "P(x) = %.6f + %.6fx - %.6fx^2 + %.6fx^3", ...
        a(1), a(2), abs(a(3)), a(4));

    title({titulo, polinomio}, "FontSize", 14);

    legend("Dados observados", ...
           "Polinomio ajustado (grau 3)", ...
           "Location", "northwest", ...
           "FontSize", 12);

    set(gca, "FontSize", 12);
    set(gca, "LineWidth", 1.2);

    grid on;
    hold off;

endfunction

Lista05_Exercicio19_AjusteDeCurvas();

