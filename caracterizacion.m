%% ============================================================
%   CARGA DE ARCHIVOS CSV
% =============================================================

data40 = readtable('U40_datos_procesados_para_MATLAB.csv');
data60 = readtable('U60_datos_procesados_para_MATLAB.csv');
data70 = readtable('U70_datos_procesados_para_MATLAB.csv');
data80 = readtable('U80_datos_procesados_para_MATLAB.csv');

%% ============================================================
%   EXTRAER VARIABLES (t, U, Temp)
% =============================================================

t40 = data40.t;   u40 = data40.U;   y40 = data40.Temp;
t60 = data60.t;   u60 = data60.U;   y60 = data60.Temp;
t70 = data70.t;   u70 = data70.U;   y70 = data70.Temp;
t80 = data80.t;   u80 = data80.U;   y80 = data80.Temp;

%% ============================================================
%   DEFINIR TIEMPO DE MUESTREO AUTOMÁTICAMENTE
% =============================================================

Ts40 = mean(diff(t40));
Ts60 = mean(diff(t60));
Ts70 = mean(diff(t70));
Ts80 = mean(diff(t80));

%% ============================================================
%   CREAR iddata PARA SYSTEM IDENTIFICATION
% =============================================================

id40 = iddata(y40, u40, Ts40);
id60 = iddata(y60, u60, Ts60);
id70 = iddata(y70, u70, Ts70);
id80 = iddata(y80, u80, Ts80);

%% ============================================================
%   ESTIMAR MODELOS FOPDT (1 POLO, 0 CEROS, 1 MUESTRA DE RETARDO)
% =============================================================

np = 1; 
nz = 0; 
nk = 1;

model40 = tfest(id40, np, nz, nk);
model60 = tfest(id60, np, nz, nk);
model70 = tfest(id70, np, nz, nk);
model80 = tfest(id80, np, nz, nk);

%% ============================================================
%   MOSTRAR RESULTADOS
% =============================================================

disp('===== MODELO U40 ====='); model40
disp('===== MODELO U60 ====='); model60
disp('===== MODELO U70 ====='); model70
disp('===== MODELO U80 ====='); model80

%% ============================================================
%   GRAFICAR COMPARACIÓN Real vs Modelo
% =============================================================

figure; compare(id40, model40); title('U40: Datos vs Modelo FOPDT');
figure; compare(id60, model60); title('U60: Datos vs Modelo FOPDT');
figure; compare(id70, model70); title('U70: Datos vs Modelo FOPDT');
figure; compare(id80, model80); title('U80: Datos vs Modelo FOPDT');

