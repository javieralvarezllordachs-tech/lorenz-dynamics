function [sol_en_T, trayectoria, hvec] = integradornumerico(gpaso,florenz,x0,T,h)

n=ceil(T/h);
h=T/n; 
numfilas = numel(x0);
hvec=linspace(0,T,n+1);

trayectoria=zeros(numfilas,n+1); %para guardar el valor de xk como columna en cada instante de tiempo tk

y=size(x0);

if y(1) == 1
    x0=x0';
end

trayectoria(:,1)=x0; % columna 1 - estado inicial

for i=1:n
    xn1= gpaso(florenz,x0,h); %x_n+1 - primer paso
    trayectoria(:,i+1)=xn1(:); %guardo el valor del estado en la columna i
    x0=xn1; %el nuevo x0 es el primer paso
end

sol_en_T= trayectoria(:,end); % x(T) - como ultima columna de trayectoria
end













%[appendix]{"version":"1.0"}
%---
