function D = dominance_map(p,sL,sO,sF,tend)
%DOMINANCE_MAP  Index of the most abundant species for each lipid and oxygen supply.
%   sL, sO vectors, sF food supply, tend end time; D(i,j) belongs to sO(i), sL(j)
D = zeros(numel(sO),numel(sL));
for i = 1:numel(sO), for j = 1:numel(sL), [~,X] = simulate_community(p,[sF sL(j) sO(i)],tend); [~,D(i,j)] = max(X(end,:)); end, end
end
