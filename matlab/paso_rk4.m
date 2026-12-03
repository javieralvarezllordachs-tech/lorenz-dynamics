function x_1 = paso_rk4(f,x0,h)

k1= f(x0);
k2= f(x0+k1*h/2);
k3= f(x0+k2*h/2);
k4= f(x0+k3*h);

x_1= x0 + (k1+2*k2+2*k3+k4)*(h/6);

end


%[appendix]{"version":"1.0"}
%---
