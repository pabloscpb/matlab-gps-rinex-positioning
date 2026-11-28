% Lectura de un fichero de observaciones RINEX
% Datos de Navegación

function Mn=leerinexn_navegacion(fichero)

% estructura de una observación
nav=struct('PRN',0,'Gpsw',0,'Gpsdow',0,'t_oc',0,'a_f0',0,'a_f1',0,'a_f2',0,...
           'IOD',0,'C_rs',0,'deltan',0,'M_0',0,...
           'C_uc',0,'e',0,'C_us',0,'sqrtA',0,...
           't_oe',0,'C_ic',0,'Omega_0',0,'C_is',0,...
           'i_0',0,'C_rc',0,'w',0,'OmegaDot',0,...
           'iDot',0,'CodesL2',0,'GpsWeek',0,'L2Pdata',0,...
           'accuracy',0,'health',0,'T_GD',0,'IODC',0,...
           'TTOM',0,'Fit_interval',0);
Mn=struct('IONalpha',[0 0 0 0],'IONbeta',[0 0 0 0],'A0',0,'A1',0,'T',0,'W',0,'data',[]);

f=fopen(fichero,'r');
if(f<0)
    disp('Error abriendo el fichero');
    return
end

% Lectura de la cabecera
linea1=fgetl(f);
linea2=fgetl(f);
linea3=fgetl(f);
linea4=fgetl(f);
linea5=fgetl(f);
linea6=fgetl(f);
linea7=fgetl(f);
linea7=strtrim(linea7);
if(~strcmp(linea7,'END OF HEADER'))
    fprintf('Error: Fichero no válido\n');
    return
end

% Decodificación de los datos de la cabecera
d=sscanf(strrep(linea3,'D','e'),'%f',4);
Mn.IONalpha=d';
d=sscanf(strrep(linea4,'D','e'),'%f',4);
Mn.IONbeta=d';
d=sscanf(strrep(linea5,'D','e'),'%f',4);
Mn.A0=d(1);
Mn.A1=d(2);
Mn.T=d(3);
Mn.W=d(4);

% Lectura de los datos
Nobs=0;
while(1)
    linea=fgetl(f);
    if ~ischar(linea), break, end % Fin del archivo
    if(length(linea)<1), break, end
    %disp(linea);
    Nobs=Nobs+1;
    % Cabecera y lineas de datos
    head=strrep(linea,'D','e');
    linea=fgetl(f);
    l1=strrep(linea,'D','e');
    linea=fgetl(f);
    l2=strrep(linea,'D','e');
    linea=fgetl(f);
    l3=strrep(linea,'D','e');
    linea=fgetl(f);
    l4=strrep(linea,'D','e');
    linea=fgetl(f);
    l5=strrep(linea,'D','e');
    linea=fgetl(f);
    l6=strrep(linea,'D','e');
    linea=fgetl(f);
    l7=strrep(linea,'D','e');
    % Procesado de la cabecera
%% 'PRN',0,'Gpsw',0,'Gpsdow',0,'t_oc',0,'a_f0',0,'a_f1',0,'a_f2',0,...
    %fprintf('<%s>\n',head);
    nav.PRN=sscanf(head(1:2),'%f',1);
    agno=sscanf(head(4:5),'%f',1);
    mes=sscanf(head(7:8),'%f',1);
    dia=sscanf(head(10:11),'%f',1);
    hora=sscanf(head(13:14),'%f',1);
    minuto=sscanf(head(16:17),'%f',1);
    segundo=sscanf(head(18:22),'%f',1);
    if(agno<80) agno=2000+agno;
    elseif(agno<=99) agno=1900+agno; % Fallará en 2080
    end
    [gpsw,gpsdow,secsbow]=gpsTime(agno,mes,dia,hora,minuto,segundo);
    nav.Gpsw=gpsw;
    nav.Gpsdow=gpsdow;
    nav.t_oc=secsbow;
    nav.a_f0  = sscanf(head(23:41),'%f',1);
    nav.a_f1  = sscanf(head(42:60),'%f',1);
    nav.a_f2  = sscanf(head(61:79),'%f',1);
%% 'IOD',0,'C_rs',0,'deltan',0,'M_0',0,..
    %fprintf('<%s>\n',l1);
    nav.IOD    = sscanf(l1(4:22),'%f',1);
    nav.C_rs   = sscanf(l1(23:41),'%f',1);
    nav.deltan = sscanf(l1(42:60),'%f',1);
    nav.M_0    = sscanf(l1(61:79),'%f',1);
    %nav
%% 'C_uc',0,'e',0,'C_us',0,'sqrtA',0,...
    %fprintf('<%s>\n',l2);
    nav.C_uc  = sscanf(l2(4:22),'%f',1);
    nav.e     = sscanf(l2(23:41),'%f',1);
    nav.C_us  = sscanf(l2(42:60),'%f',1);
    nav.sqrtA = sscanf(l2(61:79),'%f',1);
    %nav
%% 't_oe',0,'C_ic',0,'Omega_0',0,'C_is',0,....
    %fprintf('<%s>\n',l3);
    nav.t_oe    = sscanf(l3(4:22),'%f',1);
    nav.C_ic    = sscanf(l3(23:41),'%f',1);
    nav.Omega_0 = sscanf(l3(42:60),'%f',1);
    nav.C_is    = sscanf(l3(61:79),'%f',1);
    %nav
%% 'i_0',0,'C_rc',0,'w',0,'OmegaDot',0,...
    %fprintf('<%s>\n',l4);
    nav.i_0      = sscanf(l4(4:22),'%f',1);
    nav.C_rc     = sscanf(l4(23:41),'%f',1);
    nav.w        = sscanf(l4(42:60),'%f',1);
    nav.OmegaDot = sscanf(l4(61:79),'%f',1);
    %nav
%% 'iDot',0,'CodesL2',0,'GpsWeek',0,'L2Pdata',0,...
    %fprintf('<%s>\n',l5);
    nav.iDot    = sscanf(l5(4:22),'%f',1);
    nav.CodesL2 = sscanf(l5(23:41),'%f',1);
    nav.GpsWeek = sscanf(l5(42:60),'%f',1);
    nav.L2Pdata = sscanf(l5(61:79),'%f',1);
    %nav
%% 'accuracy',0,'health',0,'T_GD',0,'IODC',0,...
    %fprintf('<%s>\n',l6);
    nav.accuracy = sscanf(l6(4:22),'%f',1);
    nav.health   = sscanf(l6(23:41),'%f',1);
    nav.T_GD     = sscanf(l6(42:60),'%f',1);
    nav.IODC     = sscanf(l6(61:79),'%f',1);
    %nav
%% 'TTOM',0,'Fit_interval',0);
    %fprintf('<%s>\n',l7);
    nav.TTOM         = sscanf(l7(4:22),'%f',1);
    nav.Fit_interval = sscanf(l7(23:41),'%f',1);
    %nav
    Mn.data=[Mn.data ; nav];
end
fclose(f);
%fprintf('Leidos %d datos de Navegación\n',Nobs);
