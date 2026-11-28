%PRACTICA_GPS
% Posicionamiento GPS: determinar la posición en tres dimensiones del
% usuario y el offset tu. 
%                rho = || Xs - X || + Dt + tu  
% Xs: posición de los satélites
% X: posición del receptor (incognitas)
% rho: distancia entre satélite y receptor (pseudo-rango)
% Dt: bias del reloj del satélite
% tu: bias del reloj del receptor GPS. (otra incógnita)

% Necesitamos como mínimo 4 satélites, ya que tenemos 4 incógnitas (X,tu)
% Método para resolverlo: Iterative Least Square(ILS), Kalman filtering,...


clear;close all;clc

%%%% Utilice los ficheros de datos y observaciones que se ha descargado.
fobs = './CAAL0130.17o';
fnav = './CAAL0130.17n';

Info_Nav=leerinexn_navegacion(fnav);    % Información del fichero de Navegación

% POSICION APROXIMADA DEL RECEPTOR
f=fopen(fobs,'r');
PosRxAprox=leerinexo_appPos(f);   % leemos posición aproximada coordenadas cartesianas ECEF del receptor
[Latitud, Longitud, Altura] = cart2geo(PosRxAprox(1),PosRxAprox(2),PosRxAprox(3), 5);  % Buscad el punto en Google Maps


figure(1);
title('Posición aproximada proporcionada por el fichero')
ax=worldmap('Spain');
land = shaperead('landareas', 'UseGeoCoords', true);
geoshow(ax, land, 'FaceColor', [0.5 0.7 0.5])
rivers = shaperead('worldrivers', 'UseGeoCoords', true);
geoshow(ax,rivers, 'Color', 'blue')
cities = shaperead('worldcities', 'UseGeoCoords', true);
geoshow(ax,cities, 'Marker', '.', 'Color', 'red')

LatMadrid=40+25/60+0.8/(60*60);
LongMadrid=-(3+41/60+31/(60*60));
LatGranada=37+10/60+41/(60*60);
LongGranada=-(3+36/60+0.3/(60*60));
LatCalarAlto=37+13/60+25/(60*60);
LongCalarAlto=-(2+32/60+46/(60*60));

geoshow(ax,LatMadrid,LongMadrid, 'Marker', 'o', 'Color', 'black')
geoshow(ax,LatGranada,LongGranada, 'Marker', 'o', 'Color', 'black')
geoshow(ax,LatCalarAlto,LongCalarAlto, 'Marker', 'o', 'Color', 'black')
geoshow(ax,Latitud,Longitud, 'Marker', '*', 'Color', 'y')



% POSICION DEL RECEPTOR USANDO LAS EFEMÉRIDES. ACTUALIZADO CADA 1 SEGUNDO
% Como son ficheros de 1 hora con observaciones cada segundo, tendremos 3600 observaciones

Nobs=3600;
for n=1:1:Nobs
    [obs,head] = leerinexo_observaciones(f);
    satelites=obs.prn;           % identificador del satélite
    rhoC1=obs.C1;               % distancia al satélite usando código C1
    rhoP2=obs.P2;               % distancia al satélite usando código P2 (más exacta)
    
    [prn, Xs, Dt] = CalcularCoordenadasSatelite(Info_Nav,obs);
    % prn: id del satélite
    % Xs: posición del satélite en coordenadas cartesianas ECEF
    % Dt: corrección del reloj del satélite
    
    [PosRx,tu] = CalcularCoordenadasReceptor(Xs,Dt,rhoC1);
    
    % PosRx: posición del receptor GPS en coordenadas cartesianas ECEF
    % tu: correción del reloj del usuario
    
    [Latitud, Longitud, Altura] = cart2geo(PosRx(1),PosRx(2),PosRx(3), 5);
        [Latitud, Longitud, Altura]
    Fig=figure(1);
    title(['Posición actualizada segundo: ' num2str(n) '/365']);
    ax=worldmap('Spain');
    land = shaperead('landareas', 'UseGeoCoords', true);
    geoshow(ax, land, 'FaceColor', [0.5 0.7 0.5])
    rivers = shaperead('worldrivers', 'UseGeoCoords', true);
    geoshow(ax,rivers, 'Color', 'blue')
    cities = shaperead('worldcities', 'UseGeoCoords', true);
    geoshow(ax,cities, 'Marker', '.', 'Color', 'black')
    
    geoshow(ax,LatMadrid,LongMadrid, 'Marker', 'o', 'Color', 'black')
    geoshow(ax,LatGranada,LongGranada, 'Marker', 'o', 'Color', 'black')
    geoshow(ax,LatCalarAlto,LongCalarAlto, 'Marker', 'o', 'Color', 'black')
    geoshow(ax,Latitud,Longitud, 'Marker', '*', 'Color', 'y')
        
    pause
    close(Fig);
end
fclose(f);










