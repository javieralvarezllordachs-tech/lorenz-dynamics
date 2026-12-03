function dx = tfglorenzPARAODE45(~,x,r)

sigma=10;
b=8/3;

if nargin < 3
    r = 28;
end

y=size(x);

if y(1) == 1
    x=x';
end

dx = [sigma * (x(2) - x(1));
    x(1) * (r - x(3)) - x(2);
    x(1) * x(2) - b * x(3)];

end


%[appendix]{"version":"1.0"}
%---
