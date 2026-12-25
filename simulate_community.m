function [t,X,E] = simulate_community(p,supply,tend,X0)
%SIMULATE_COMMUNITY  Time course for a constant supply [food lipid oxygen].
%   tend end time, X0 start abundances (7x1, default 0.1)
%   t time, X abundances (columns = species), E = [food lipid oxygen acid]
if nargin < 4, X0 = 0.1*ones(7,1); end
p.sF = supply(1); p.sL = supply(2); p.sO = supply(3); o = odeset('RelTol',1e-7,'AbsTol',1e-9,'NonNegative',1:11);
[t,y] = ode45(@(t,y) community_ode(t,y,p),[0 tend],[X0(:); 0.8; 0.8; 0.8; 0],o); X = y(:,1:7); E = y(:,8:11);
end
