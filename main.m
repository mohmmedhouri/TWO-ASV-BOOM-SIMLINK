  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Autor: Guillermo Bejarano Pellicer
% Proyecto: AQUATRONIC
% Escuela Técnica Superior de Ingeniería 
% Universidad Loyola Andalucía
% Fecha: 28.09.2022
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ARCHIVO QUE IMPLEMENTA EL DIAGRAMA DE FLUJO DEL MODELO DINÁMICO DE UN ASV QUE RECORRE 
% UNA TRAYECTORIA ESPECIFICADA EXTERNAMENTE EN UN LAGO

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear all
close all
clc
format long g

%% 1. Se añaden carpetas al directorio principal:

addpath('path'); 
add_path

%% 2. Se crean los parámetros de entrada necesarios:

% 2.1. Parámetros del ASV:

vesselScript

% 2.2. Condiciones iniciales del barco:

initialStateScript

disp('Inicialización de los parámetros del sistema realizada');

%% 3. Se definen los parámetros de la simulación:

configuracion

disp('Configuración realizada');

%% 4. Se crean las variables en memoria:

creacion_variables

%BOOMParameters
BOOMParameters2025

disp('Creación de variables realizada');

%% 5. Se crean perfiles temporales para las condiciones de contorno:

perfiles_temporales

disp('Creación de perfiles temporales de condiciones de contorno realizada');

%% 6. Se inicializan las variables en memoria:

inicializacion_memoria

disp('Inicialización de variables realizada');

%% 7. Bucle temporal principal:

tic
disp('Entrando en bucle temporal del ciclo...');

sim('estimated_controlled_Vessels_2025Final.slx');           % Simulación de ASV con control de movimiento 
% sim('estimated_Vessel_2020a.slx');                      % Simulación de ASV sin control de movimiento

disp('FIN del bucle temporal del ciclo');

duracion = toc;
if(duracion>= 300)
    disp('Duración de la simulación: '), disp(duracion/60), disp(' minutos');
else
    disp('Duración de la simulación: '), disp(duracion), disp(' segundos');
end

%% 8. Análisis de resultados:

analisis_resultados

disp('Finalizada prueba');

%% 9. Representación de resultados:

%representacion_GB


%% 10. Almacenamiento de datos:

%guarda_datos
