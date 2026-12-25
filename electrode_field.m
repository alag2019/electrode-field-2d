function s = electrode_field(p)
%ELECTRODE_FIELD  Potential and electric field of two parallel plate electrodes in a box.
%   All lengths share one unit. p.W, p.H box; p.t plate thickness, p.d gap between the
%   plates, p.L plate length, p.V voltage between them (+-V/2), p.h grid step
%   p.box 'grounded' (box at 0 V, default) or 'insulated'; p.eps relative permittivity (1)
%   s.x, s.y grid; s.V potential; s.Ex, s.Ey, s.E field (volt per length unit), zero in metal
%   s.C  capacitance per depth between the plates (F/m); s.Q charge of [plus minus] (C/m)
if ~isfield(p,'box'), p.box = 'grounded'; end, if ~isfield(p,'eps'), p.eps = 1; end
nx = round(p.W/p.h)+1; ny = round(p.H/p.h)+1; h = p.W/(nx-1); assert(abs(p.H/(ny-1)/h-1) < 1e-6,'W and H must be multiples of h');
x = linspace(-p.W/2,p.W/2,nx); y = linspace(-p.H/2,p.H/2,ny); [X,Y] = meshgrid(x,y); e = 1e-6*h;
in = abs(Y) <= p.L/2+e; a = in & X <= -p.d/2+e & X >= -p.d/2-p.t-e; b = in & X >= p.d/2-e & X <= p.d/2+p.t+e; assert(any(a(:)) && any(b(:)),'grid step too coarse for the plates');
fix = a | b; V = p.V/2*(double(a)-double(b)); g = strcmp(p.box,'grounded'); if g, fix([1 end],:) = true; fix(:,[1 end]) = true; end
N = nx*ny; id = reshape(1:N,ny,nx); wv = ones(ny-1,nx); wv(:,[1 end]) = 0.5; wh = ones(ny,nx-1); wh([1 end],:) = 0.5;      % edge weights: half cells on the rim
i = [reshape(id(1:end-1,:),[],1); reshape(id(:,1:end-1),[],1)]; j = [reshape(id(2:end,:),[],1); reshape(id(:,2:end),[],1)]; w = [wv(:); wh(:)];
K = sparse([i;j;i;j],[i;j;j;i],[w;w;-w;-w],N,N); f = ~fix(:); v = V(:); v(f) = -K(f,f)\(K(f,~f)*v(~f));
q = p.eps*8.8541878128e-12*(K*v); s.Q = [sum(q(a)) sum(q(b))]; s.C = (s.Q(1)-s.Q(2))/2/p.V; s.x = x; s.y = y; s.V = reshape(v,ny,nx);
[Ex,Ey] = gradient(s.V,h); s.Ex = -Ex; s.Ey = -Ey; s.Ex(a|b) = 0; s.Ey(a|b) = 0; s.E = hypot(s.Ex,s.Ey); s.metal = a | b;
end
