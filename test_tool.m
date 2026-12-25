p = community_parameters(); q = p; q.imm = 0; [~,X,E] = simulate_community(q,[1 0.5 0.8],80,zeros(7,1));      % sterile skin: supply/loss
assert(all(X(:) == 0) && max(abs(E(end,:)-[1/0.3 0.5/0.3 0.8/0.3 0])) < 1e-4,'resources without microbes');
[t,X,E] = simulate_community(p,[1 1.5 0.1],75); assert(all(X(:) >= 0) && all(E(:) >= 0) && t(end) == 75,'non-negative'); [~,k] = max(X(end,:)); assert(k == 1,'C. acnes dominates oily, closed skin');
q = p; q.imm = 0; x = zeros(7,1); x(2) = 0.1; [~,X,E] = simulate_community(q,[1 0.2 1.5],300,x); F = E(end,1); O = E(end,3); s = (q.r(2)*F/(0.35+F)*O/(0.25+O)-q.mu(2))/q.alpha(2,2);
assert(abs(X(end,2)/s-1) < 1e-4 && E(end,4) == 0 && all(X(:,[1 3:7]) == 0,'all'),'single species steady state');
[~,A] = simulate_community(p,[1 1.5 1.5],75); [~,B] = simulate_community(p,[1 1.5 1.5],150); assert(max(abs(A(end,:)-B(end,:))) < 0.1,'settles');
disp('PASS skin-microbiome-model');
