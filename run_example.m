% Oily or dry, open or closed skin: which microbes win?
clear; close all; p = community_parameters(); S = [1 0.2 1.5; 1 1.5 1.5; 1 0.2 0.1; 1 1.5 0.1]; nm = {'dry, open','oily, open','dry, closed','oily, closed'};
figure('Color','w','Position',[100 100 1250 560]); c = lines(7);
for i = 1:4
    [t,X] = simulate_community(p,S(i,:),75); f = X(end,:)/sum(X(end,:)); [m,k] = max(f); fprintf('%-13s dominant: %-16s %.0f %% of the community, Shannon index %.2f\n',nm{i},p.names{k},100*m,-sum(f(f>0).*log(f(f>0))));
    subplot(2,3,i+(i > 2)); set(gca,'ColorOrder',c,'NextPlot','replacechildren'); plot(t,X,'LineWidth',1.4); grid on; title([nm{i} ' skin']); xlabel('time (rel. units)'); ylabel('abundance');
end
v = linspace(0.05,2,18); D = dominance_map(p,v,v,1,75); subplot(2,3,[3 6]); imagesc(v,v,D,[0.5 7.5]); axis xy square; colormap(c); h = colorbar('Ticks',1:7); h.TickLabels = p.names; xlabel('lipid supply'); ylabel('oxygen supply'); title('dominant species'); saveas(gcf,'example.png');
