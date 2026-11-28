
function [PosRx,tu] = CalcularCoordenadasReceptor(Pos_SV,Dt,Rho_0)
% Devuelve Posición del receptor + término tu

Xu=0;Yu=0;Zu=0;
PosRx=[Xu Yu Zu];   %Posicion receptor GPS inicial

% Parámetros de inicializacion
c=299792458;        % velocidad de la luz
FIN=100;
while (FIN > 1)
    Rho=Rho_0'+(c*Dt);    % Rho=Rho_0 + Delta_T+ otros errores no considerados
    
    % Calculamos la matriz de covarianza
    [m,n]=size(Pos_SV);
    d=zeros(1,m);
    for i=1:m
        d(i)=norm(Pos_SV(i,:)-PosRx);  % distancia
    end
    Unit_Mtrix=zeros(m,n);
    for i=1:m
        dif=Pos_SV(i,:)-PosRx;
        unit=dif./d(i);
        for j=1:n
            Unit_Mtrix(i,j)=unit(j);
        end
    end
    G=[-Unit_Mtrix ones(m,1)];
    Delta_Rho=(Rho-d');
    Delta_X=(G'*G)\(G'*Delta_Rho);
    PosRx=(PosRx'+Delta_X(1:3))';
    tu=Delta_X(4)/c;
    
    FIN=norm(Delta_X(1:3));
end 


