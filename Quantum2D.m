function Quantum2D
clc;

%% ================= MAIN WINDOW ======================
fig = uifigure('Name','Analysis of Quantum Particle Confinement in 2D Potentials using Numerical Techniques',...
               'Position',[20 40 3500 820],...
               'Color',[0.96 0.96 0.96]);

%% ================= HEADER ===========================
uilabel(fig,'Text','Analysis of Quantum Particle Confinement in 2D Potentials using Numerical Techniques',...
    'FontSize',25,'FontWeight','bold',...
    'Position',[400 780 2000 30]);

uilabel(fig,'Text','Finite Difference Numerical Solution of Schrödinger Equation',...
    'FontSize',15,'FontAngle','italic',...
    'Position',[600 755 600 22]);

%% ================= INPUT PANEL ======================
ctrl = uipanel(fig,'Title','Simulation Control',...
    'FontSize',14,'FontWeight','bold',...
    'Position',[30 150 360 560]);

uilabel(ctrl,'Text','Quantum Numbers',...
    'FontWeight','bold','FontSize',12,...
    'Position',[30 490 200 22]);

uilabel(ctrl,'Text','n_x','Position',[30 455 50 22]);
nxField = uieditfield(ctrl,'numeric','Position',[80 455 100 25],'Value',1);

uilabel(ctrl,'Text','n_y','Position',[200 455 50 22]);
nyField = uieditfield(ctrl,'numeric','Position',[250 455 100 25],'Value',1);

uilabel(ctrl,'Text','Potential Type',...
    'FontWeight','bold','FontSize',12,...
    'Position',[30 400 200 22]);

potDrop = uidropdown(ctrl,...
    'Items',{'Infinite Square Well',...
             'Harmonic Oscillator',...
             'Gaussian Well',...
             'Inverted Gaussian',...
             'Yukawa Potential',...
             'User Defined'},...
    'Position',[30 370 300 28],...
    'ValueChangedFcn',@toggleUserInput);

uilabel(ctrl,'Text','Custom Potential V(X,Y)',...
    'Position',[30 320 200 22]);

userPot = uieditfield(ctrl,'text',...
    'Position',[30 295 300 28],...
    'Value','X.^2 + Y.^2',...
    'Enable','off');

runBtn = uibutton(ctrl,'Text','RUN SIMULATION',...
    'FontSize',14,...
    'FontWeight','bold',...
    'BackgroundColor',[0.2 0.6 0.9],...
    'FontColor','white',...
    'Position',[30 220 300 45],...
    'ButtonPushedFcn',@runSimulation);

statusLabel = uilabel(ctrl,...
    'Text','Status : Ready',...
    'FontAngle','italic',...
    'Position',[30 190 250 22]);

%% ================= VISUALIZATION AREA ================
panelWidth = 340;
panelHeight = 300;
startX = 430;
gap = 20;

p1 = uipanel(fig,'Title','Potential Surface',...
    'FontWeight','bold',...
    'Position',[startX 420 panelWidth panelHeight]);
ax1 = uiaxes(p1,'Position',[10 10 panelWidth-20 panelHeight-40]);

p2 = uipanel(fig,'Title','Eigenfunction ψ(x,y)',...
    'FontWeight','bold',...
    'Position',[startX+panelWidth+gap 420 panelWidth panelHeight]);
ax2 = uiaxes(p2,'Position',[10 10 panelWidth-20 panelHeight-40]);

p3 = uipanel(fig,'Title','Probability Density |ψ|²',...
    'FontWeight','bold',...
    'Position',[startX+2*(panelWidth+gap) 420 panelWidth panelHeight]);
ax3 = uiaxes(p3,'Position',[10 10 panelWidth-20 panelHeight-40]);

%% ===================================================
function toggleUserInput(~,~)
    userPot.Enable = strcmp(potDrop.Value,'User Defined');
end

%% ===================================================
function runSimulation(~,~)

statusLabel.Text = 'Status : Computing...';
drawnow;

n_x = round(nxField.Value);
n_y = round(nyField.Value);

%% GRID
N = 100;
L = 2;
x = linspace(-L/2,L/2,N);
dx = x(2)-x(1);
[X,Y] = meshgrid(x,x);

%% POTENTIAL
switch potDrop.Value
    case 'Infinite Square Well'
        V = zeros(size(X));
    case 'Harmonic Oscillator'
        V = 0.5*(X.^2 + Y.^2);
    case 'Gaussian Well'
        V = exp(-0.5*(X.^2 + Y.^2));
    case 'Inverted Gaussian'
        V = 1 - exp(-0.5*(X.^2 + Y.^2));
    case 'Yukawa Potential'
        esp = 120;
        r = sqrt(X.^2 + Y.^2);
        r(r==0) = dx;
        V = -exp(-esp*r)./r;
    case 'User Defined'
        Vfunc = str2func(['@(X,Y)',userPot.Value]);
        V = Vfunc(X,Y);
end

%% HAMILTONIAN
e = ones(N,1);
D = spdiags([e -2*e e],[-1 0 1],N,N)/dx^2;
T = -0.5*(kron(D,speye(N)) + kron(speye(N),D));
U = spdiags(V(:),0,N^2,N^2);
H = T + U;

%% SOLVE
numStates = max(20,(n_x+n_y)*8);
[psi,E] = eigs(H,numStates,'sm');
[~,idx] = sort(diag(E));
psi = psi(:,idx);

stateIndex = min(n_x^2 + n_y^2 , numStates);
psiSel = reshape(psi(:,stateIndex),N,N);

%% PLOTS (Original style colors)
surf(ax1,X,Y,V);
title(ax1,'V(x,y)');
colorbar(ax1);

surf(ax2,X,Y,psiSel);
colormap(ax2,jet);
title(ax2,'Eigenfunction');

surf(ax3,X,Y,psiSel.^2);
colormap(ax3,jet);
title(ax3,'Probability Density');
colorbar(ax3);

statusLabel.Text = 'Status : Complete';

end
end