function p = community_parameters()
%COMMUNITY_PARAMETERS  Default parameters of the seven-species skin community (relative units).
%   Illustrative values chosen to give plausible niches; they are not fitted to data.
%   Order: C. acnes, S. epidermidis, S. hominis, S. aureus, Corynebacterium, Micrococcus, Malassezia
p.names = {'C. acnes','S. epidermidis','S. hominis','S. aureus','Corynebacterium','M. luteus','Malassezia'};
p.r = [1.85; 1.05; 0.95; 0.80; 1.00; 0.75; 0.82];                      % growth
p.mu = [0.055; 0.15; 0.15; 0.15; 0.15; 0.15; 0.13];                    % removal
p.gamma = [0.005; 0.36; 0.34; 0.85; 0.24; 0.18; 0.10];                 % sensitivity to propionic acid
p.KO = [0.08; 0.25; 0.25; 0.35; 0.35; 0.30; 0.45];                     % oxygen half constants
p.KF = [0.35; 0.35; 0.35; 0.35; 0.35; 0.35; Inf];                      % food half constants
p.KL = [0.07; Inf; Inf; Inf; 0.40; Inf; 0.28];                         % lipid half constants
p.etaA = 0.30; p.etaZ = 0.12;                                          % growth left without oxygen: S. aureus, Malassezia
p.bF = [0.20; 0.52; 0.48; 0.50; 0.60; 0.45; 0];                        % uptake of food,
p.bL = [1.35; 0; 0; 0; 0.15; 0; 0.75];                                 % lipid
p.bO = [0; 0.55; 0.50; 0.35; 0.55; 0.35; 0];                           % and oxygen
p.dF = 0.30; p.dL = 0.30; p.dO = 0.30; p.sP = 1.60; p.KP = 0.15; p.dP = 0.28; p.imm = 0.005;
a = 0.12*ones(7); a(1:8:end) = 0.80; a(1,[1 2 3 5 7]) = [0.38 0.10 0.10 0.08 0.10]; a(2:7,1) = [0.28 0.26 0.35 0.28 0.22 0.12];
a(2,4) = 0.35; a(4,2) = 0.35; a(3,4) = 0.30; a(4,3) = 0.30; a(5,2) = 0.08; a(5,3) = 0.08; a(2,5) = 0.14; a(2,7) = 0.18; a(5,7) = 0.16; p.alpha = a;   % a(i,j): species j suppresses i
end
