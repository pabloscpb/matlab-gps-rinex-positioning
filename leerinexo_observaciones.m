% Lectura de un fichero de observaciones RINEX

function [obs,head] = leerinexo_observaciones(f)

% estructura de una observación
obs=struct('Gpsw',0,'Gpsdow',0,'t_oc',0,'nsats',2,'prn',[],'C1',[],'L1',[],'P2',[],'L2',[]);
head=[];

% % Saltamos la cabecera
% linea=fgetl(f);
% while isempty(strfind(linea,'END OF HEADER'))==1,
%     linea=fgetl(f);
% end




% Lectura de los datos

linea=fgetl(f);
if ~ischar(linea)
    obs=[];
    return
end

if(length(linea)<1)
    obs=[];
    return
end

%disp(linea);
head=linea;
%linea=strrep(linea,'G',' ');
%linea=strrep(linea,'R',' ');
s=linea(33:68);
[d]=sscanf(linea,'%f');
s=strrep(s,'G',' ');
sa=sscanf(s,'%d');
linea=fgetl(f);
linea=strrep(linea,'R',' ');
agno=d(1);
mes=d(2);
dia=d(3);
hora=d(4);
minuto=d(5);
segundo=d(6);
otro=d(7);
nsatot=d(8);
nsat=length(sa);
sats=[];
% for isat=1:nsat
%     sats=[sats d(8+isat)];
% end
sats = sa';
if(agno<80) agno=2000+agno;
elseif(agno<=99) agno=1900+agno; % Fallará en 2080
end
[gpsw,gpsdow,secsbow]=gpsTime(agno,mes,dia,hora,minuto,segundo);
obs.Gpsw=gpsw;
obs.Gpsdow=gpsdow;
obs.t_oc=secsbow;
obs.nsats=length(sats);
obs.prn=sats;
obs.C1=[];
obs.L1=[];
obs.P2=[];
obs.L2=[];
%fprintf('Obsevación: %d <%2d %2d %2d %2d %2d %f>\n',...
%    Nobs,agno,mes,dia,hora,minuto,segundo);
% Lectura de los datos individuales de cada sateline
for isat=1:nsat
    linea=fgetl(f);
    d=sscanf(linea,'%f');
    c1 = 0;
    l1 = 0;
    p2 = 0;
    l2 = 0;
    nn=length(d);
    if(nn>=1) c1=d(1); end
    if(nn>=2) l1=d(2); end
    if(nn>=3) p2=d(3); end
    if(nn>=4) l2=d(4); end
    obs.C1=[obs.C1 c1];
    obs.L1=[obs.L1 l1];
    obs.P2=[obs.P2 p2];
    obs.L2=[obs.L2 l2];
end
for isat=nsat+1:nsatot
     linea=fgetl(f);
end
