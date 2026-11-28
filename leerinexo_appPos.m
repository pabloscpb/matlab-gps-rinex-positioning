% Lectura de un fichero de observaciones RINEX
% Lectura posición aproximada coordenadas cartesianas ECEF del receptor

function appPos = leerinexo_appPos(f)

repite=1;
while(repite)
    linea=fgetl(f);
    linea=strtrim(linea);
    a=strfind(linea,'APPROX POSITION XYZ');
    if isempty(a)==0,
        xyz=sscanf(linea,'%f %f %f');
        appPos=xyz';
    elseif(strcmp(linea,'END OF HEADER'))
        repite=0;
    end
end

end
