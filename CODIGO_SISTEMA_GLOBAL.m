%% ============================================================
%   1. Cargar cada experimento
% =============================================================
data40 = readtable('U40_datos_procesados_para_MATLAB.csv');
data60 = readtable('U60_datos_procesados_para_MATLAB.csv');
data70 = readtable('U70_datos_procesados_para_MATLAB.csv');
data80 = readtable('U80_datos_procesados_para_MATLAB.csv');

% Extraer columnas
t40 = data40.t; u40 = data40.U; y40 = data40.Temp;
t60 = data60.t; u60 = data60.U; y60 = data60.Temp;
t70 = data70.t; u70 = data70.U; y70 = data70.Temp;
t80 = data80.t; u80 = data80.U; y80 = data80.Temp;

% Ts de cada archivo
Ts40 = mean(diff(t40));
Ts60 = mean(diff(t60));
Ts70 = mean(diff(t70));
Ts80 = mean(diff(t80));

% Ts global promedio
Ts_global = mean([Ts40 Ts60 Ts70 Ts80]);


%% ============================================================
%   2. Crear iddata de cada experimento
% =============================================================
id40 = iddata(y40, u40, Ts40);
id60 = iddata(y60, u60, Ts60);
id70 = iddata(y70, u70, Ts70);
id80 = iddata(y80, u80, Ts80);


%% ============================================================
%   3. Fusionar todos los experimentos en un solo dataset
% =============================================================
datos_globales = merge(id40, id60, id70, id80);


%% ============================================================
%   4. Estimar UNA función de transferencia FOPDT
% =============================================================
np = 1;      % 1 polo
nz = 0;      % cero ceros
nk = 1;      % retardo = 1 muestra (1 segundo)

opciones = tfestOptions('EnforceStability', true);

modelo_global = tfest(datos_globales, np, nz, nk, opciones);

disp('=== MODELO GLOBAL OBTENIDO ===');
present(modelo_global);


%% ============================================================
%   5. Comparación gráfica
% =============================================================
figure;
step(model40,'b', model60,'g', model70,'m', model80,'c', modelo_global,'r--');
legend('U40','U60','U70','U80','Modelo Global');
title('Comparación: Modelos locales vs Modelo Global');
grid on;


%% ============================================================
%   6. Extraer parámetros K, τ y L del modelo global
% =============================================================
[num,den] = tfdata(modelo_global, 'v');
K = num(end);
tau = den(2) / den(1);
L = modelo_global.ioDelay;

disp('===============================');
disp('   PARÁMETROS DEL MODELO FOPDT');
disp('===============================');
fprintf(" Ganancia K  = %.4f\n", K);
fprintf(" Tau        = %.4f s\n", tau);
fprintf(" Retardo L  = %.4f s\n", L);
