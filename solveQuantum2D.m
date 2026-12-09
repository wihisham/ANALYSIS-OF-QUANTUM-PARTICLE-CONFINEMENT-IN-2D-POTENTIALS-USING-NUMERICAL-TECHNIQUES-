function result = solveQuantum2D(potentialType,N,L,numStates,customExpression)
% SOLVEQUANTUM2D Sparse finite-difference solution of the 2-D Hamiltonian.
% Uses dimensionless units hbar=m=1 and homogeneous Dirichlet boundaries.

if ~isscalar(N) || ~isfinite(N) || N < 10 || N > 200 || N ~= round(N)
    error('N must be an integer between 10 and 200.');
end
if ~isscalar(L) || ~isfinite(L) || L <= 0
    error('L must be a positive finite scalar.');
end
if ~isscalar(numStates) || ~isfinite(numStates) || numStates < 1 || numStates >= N^2 || numStates ~= round(numStates)
    error('numStates must be positive and smaller than N^2.');
end

xFull = linspace(-L/2,L/2,N+2);
x = xFull(2:end-1);
dx = xFull(2)-xFull(1);
[X,Y] = meshgrid(x,x);
r = hypot(X,Y);

switch potentialType
    case 'Infinite Square Well'
        V = zeros(N,N);
    case 'Harmonic Oscillator'
        V = 0.5*(X.^2+Y.^2);
    case 'Gaussian Well'
        V = -5*exp(-(r.^2)/(2*0.35^2));
    case 'Gaussian Barrier'
        V = 5*exp(-(r.^2)/(2*0.35^2));
    case 'Yukawa Potential'
        coupling = 1;
        screening = 1;
        softening = 0.05;
        V = -coupling*exp(-screening*r)./sqrt(r.^2+softening^2);
    case 'User Defined'
        if isempty(strtrim(customExpression))
            error('Enter a custom potential expression.');
        end
        try
            potentialFunction = str2func(['@(X,Y) ' customExpression]);
            V = potentialFunction(X,Y);
        catch ME
            error('Could not evaluate custom potential: %s',ME.message);
        end
    otherwise
        error('Unknown potential type.');
end

if ~isequal(size(V),[N N]) || ~isreal(V) || any(~isfinite(V(:)))
    error('Potential must be a finite, real N-by-N matrix.');
end

% Five-point Laplacian on interior nodes; boundary values are zero.
e = ones(N,1);
D = spdiags([e -2*e e],[-1 0 1],N,N)/(dx^2);
I = speye(N);
T = -0.5*(kron(I,D)+kron(D,I));
H = T+spdiags(V(:),0,N^2,N^2);

opts.issym = true;
opts.isreal = true;
opts.tol = 1e-10;
opts.maxit = 2000;
opts.disp = 0;
[states,E] = eigs(H,numStates,'smallestreal',opts);
[energies,order] = sort(real(diag(E)),'ascend');
states = states(:,order);

wavefunctions = zeros(N,N,numStates,'like',states);
for j = 1:numStates
    psi = reshape(states(:,j),N,N);
    psi = psi/sqrt(sum(abs(psi(:)).^2)*dx^2);
    wavefunctions(:,:,j) = psi;
end

result.X = X;
result.Y = Y;
result.potential = V;
result.energies = energies;
result.wavefunctions = wavefunctions;
result.dx = dx;
result.domainWidth = L;
result.gridPoints = N;
end
