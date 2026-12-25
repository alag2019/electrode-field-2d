% Two 2 mm long electrodes, 0.1 mm thick, at 1 V: field map and effect of the gap.
clear; close all; p = struct('W',6,'H',6,'t',0.1,'d',0.2,'L',2,'V',1,'h',0.025); s = electrode_field(p); c = find(s.x >= -1e-9,1); m = (numel(s.y)+1)/2;
fprintf('gap 0.2 mm: field in the centre %.3f V/mm (ideal plates %.3f), capacitance %.1f pF per m\n',s.E(m,c),p.V/p.d,s.C*1e12);
d = [0.1 0.2 0.3 0.5 0.8 1.2]; C = 0*d; for i = 1:numel(d), q = p; q.d = d(i); u = electrode_field(q); C(i) = u.C; end
figure('Color','w','Position',[100 100 1100 330]); subplot(1,3,1); contourf(s.x,s.y,s.V,21,'LineStyle','none'); axis image; colorbar; title('potential (V)'); xlabel('x (mm)'); ylabel('y (mm)');
subplot(1,3,2); imagesc(s.x,s.y,log10(s.E+1e-6),[-2 1]); axis image xy; colorbar; hold on; k = 1:12:numel(s.x); n = max(s.E,1e-9); quiver(s.x(k),s.y(k),s.Ex(k,k)./n(k,k),s.Ey(k,k)./n(k,k),0.5,'w'); title('log_{10} field (V/mm)'); xlabel('x (mm)');
subplot(1,3,3); plot(d,C*1e12,'o-',d,8.854*p.L./d,'k--','LineWidth',1.3); grid on; xlabel('gap (mm)'); ylabel('capacitance (pF/m)'); legend('this solver','ideal plates'); saveas(gcf,'example.png');
