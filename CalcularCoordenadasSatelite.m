% Calcula posición de los satélites en coordenadas cartesianas ECEF
% También calcula deriva de los relojes.


function [prn, xyz, bcclok] = CalcularCoordenadasSatelite(Mn,obs)      
% Input: 
%  Mn: datos de navegación
% obs: datos de las observaciones

% Output:
% prn: id del satélite
% xyz: posición del satélite en coordenadas cartesianas ECEF
% bclock: corrección del reloj del satélite 'Dt'. 



% Parámetros
DEBUG      = 1;
secsofweek = 7*24*60*60;
dt=0.075;              %(etimación del tiempo de vuelo de la señal desde el satélite a la Tierra)


% Procesado de la observaciones

nvmask=0;

tr=obs.t_oc;  % Tiempo de recepción
% Extracción de los datos de navegación de cada satélite
navdata=[];
Ps=[];

prn=zeros(obs.nsats,1);
xyz=zeros(obs.nsats,3);
bcclok=zeros(obs.nsats,1);

for k=1:obs.nsats
    % Datos de navegación
    prn(k)=obs.prn(k);
    ps=obs.C1(k);
    nav=find_navdata(Mn,prn(k),tr);
    % Comprobación de las observaciones
    if(size(nav,1)>0) % Datos de navegación válidos
        dgpstime=(obs.Gpsw-nav.Gpsw)*secsofweek+(obs.t_oc-nav.t_oc);
        if(dgpstime<secsofweek) % Datos de navegación actualizados
            if(ps>0) % Pseudorango válido
                Ps=[Ps;ps];
                navdata=[navdata;nav];
             else
                nvmask=nvmask+1;
                if DEBUG, fprintf('EXCLUIDO Nobs=%4d tr=%5d G%02d ps=%9.3f <%s>\n',Nobs,tr,prn(k),ps,head); pause;end
                %disp('Pausa...');pause
            end
        else
            if DEBUG, fprintf('G%2d EXCLUIDO nav dgpstime: %d\n',prn(k),dgpstime); pause;end
        end
    else
        if DEBUG, fprintf('G%2d EXCLUIDO nav dgpstime: %d\n',prn(k),dgpstime); pause;end
    end
    % Rutina de cálculo de las coordenadas XYZ del satélite
    [xyz(k,:),bcclok(k)]=satpos(nav,tr-dt);
    
    %fprintf('G%2d [%36.16f %26.16f %26.16f] %26.16f\n',prn, xyz, bcclok);
    
    
end
end
