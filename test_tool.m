e0 = 8.8541878128e-12; p = struct('W',4,'H',2,'t',0.5,'d',1,'L',2,'V',3,'h',0.05,'box','insulated','eps',2); s = electrode_field(p);     % plates fill the box: exact
assert(abs(s.C/(2*e0*2/1)-1) < 1e-10,'ideal capacitor'); k = abs(s.x) < 0.5; assert(max(abs(s.V(:,k)+3*s.x(k)),[],'all') < 1e-10,'linear potential'); assert(abs(sum(s.Q)) < 1e-22,'charge balance');
p = struct('W',6,'H',6,'t',0.1,'d',0.2,'L',2,'V',1,'h',0.05); s = electrode_field(p); assert(max(abs(s.V+fliplr(s.V)),[],'all') < 1e-10 && max(abs(s.V-flipud(s.V)),[],'all') < 1e-10,'symmetry');
c = zeros(1,3); h = [0.1 0.05 0.025]; for i = 1:3, p.h = h(i); s = electrode_field(p); c(i) = s.C; end
assert(abs(c(3)-c(2)) < abs(c(2)-c(1)) && abs(c(3)/c(2)-1) < 0.02,'grid convergence'); assert(c(3) > e0*p.L/p.d,'fringe field adds capacitance');
[~,j] = min(abs(s.x)); i = (numel(s.y)+1)/2; assert(abs(s.E(i,j)*p.d/p.V-1) < 0.01,'field between the plates');
disp('PASS electrode-field-2d');
