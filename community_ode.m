function dy = community_ode(~,y,p)
%COMMUNITY_ODE  Right-hand side: y = [7 abundances; food; lipid; oxygen; propionic acid].
%   dX/dt = X.*(r.*growth - mu - alpha*X - gamma*P), with growth set by food, lipid, oxygen.
%   p from community_parameters plus the supplies p.sF, p.sL, p.sO.
X = y(1:7); R = max(y(8:11),0); F = R(1); L = R(2); O = R(3); P = R(4); f = F./(p.KF+F); l = L./(p.KL+L); o = O./(p.KO+O);
g = f.*o; g(1) = l(1)*p.KO(1)/(p.KO(1)+O); g(4) = f(4)*(p.etaA+(1-p.etaA)*o(4)); g(7) = l(7)*(p.etaZ+(1-p.etaZ)*o(7));
d = X.*(p.r.*g-p.mu-p.alpha*X-p.gamma*P); d(1) = d(1)+p.imm;
dy = [d; p.sF-p.dF*F-sum(p.bF.*X.*f); p.sL-p.dL*L-sum(p.bL.*X.*l); p.sO-p.dO*O-sum(p.bO.*X.*o); p.sP*X(1)*L/(p.KP+L)-p.dP*P];
end
