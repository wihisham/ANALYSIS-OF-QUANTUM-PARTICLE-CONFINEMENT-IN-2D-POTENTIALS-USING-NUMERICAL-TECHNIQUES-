function Quantum2D
% Interactive 2-D finite-difference quantum confinement demo.
% Dimensionless units: hbar = m = 1.

fig = uifigure('Name','2-D Quantum Particle Confinement', ...
    'Position',[80 80 1500 850],'Color',[0.97 0.98 0.99]);
main = uigridlayout(fig,[1 2]);
main.ColumnWidth = {310,'1x'};
main.Padding = [14 14 14 14];
main.ColumnSpacing = 14;

ctrl = uipanel(main,'Title','Simulation settings','FontWeight','bold');
ctrl.Layout.Column = 1;
uilabel(ctrl,'Text','Potential','Position',[18 690 260 22],'FontWeight','bold');
potentialDrop = uidropdown(ctrl,'Items', ...
    {'Infinite Square Well','Harmonic Oscillator','Gaussian Well', ...
     'Gaussian Barrier','Yukawa Potential','User Defined'}, ...
    'Position',[18 660 270 28],'ValueChangedFcn',@toggleCustom);

uilabel(ctrl,'Text','Eigenstate index','Position',[18 610 260 22],'FontWeight','bold');
stateField = uieditfield(ctrl,'numeric','Position',[18 580 120 28], ...
    'Limits',[1 50],'RoundFractionalValues','on','Value',1);
uilabel(ctrl,'Text','Interior grid points per axis','Position',[18 530 270 22], ...
    'FontWeight','bold');
gridField = uieditfield(ctrl,'numeric','Position',[18 500 120 28], ...
    'Limits',[10 200],'RoundFractionalValues','on','Value',80);
uilabel(ctrl,'Text','Domain width L','Position',[18 450 260 22],'FontWeight','bold');
lengthField = uieditfield(ctrl,'numeric','Position',[18 420 120 28], ...
    'Limits',[0.1 20],'Value',2);
uilabel(ctrl,'Text','Custom V(X,Y)','Position',[18 370 260 22],'FontWeight','bold');
customField = uieditfield(ctrl,'text','Position',[18 340 270 28], ...
    'Value','-5*exp(-(X.^2+Y.^2))','Enable','off');
uilabel(ctrl,'Text','Use MATLAB element-wise operators (.^, .*, ./).', ...
    'Position',[18 305 275 28],'WordWrap','on','FontSize',10);
runButton = uibutton(ctrl,'push','Text','RUN SIMULATION', ...
    'Position',[18 235 270 46],'FontWeight','bold', ...
    'BackgroundColor',[0.12 0.38 0.65],'FontColor',[1 1 1], ...
    'ButtonPushedFcn',@runSimulation);
statusLabel = uilabel(ctrl,'Text','Status: Ready', ...
    'Position',[18 195 270 24],'FontWeight','bold');
energyLabel = uilabel(ctrl,'Text','Energy: —','Position',[18 155 270 24]);
uilabel(ctrl,'Text','Hamiltonian: H = -1/2 ∇² + V(X,Y). Dimensionless units.', ...
    'Position',[18 45 270 85],'WordWrap','on');

plots = uigridlayout(main,[1 3]);
plots.Layout.Column = 2;
plots.ColumnWidth = {'1x','1x','1x'};
plots.Padding = [4 4 4 4];
plots.ColumnSpacing = 12;
axPotential = uiaxes(plots); axPotential.Layout.Column = 1;
axWave = uiaxes(plots); axWave.Layout.Column = 2;
axDensity = uiaxes(plots); axDensity.Layout.Column = 3;
title(axPotential,'Potential V(x,y)');
title(axWave,'Wavefunction Re(psi)');
title(axDensity,'Probability density |psi|^2');
xlabel(axPotential,'x'); ylabel(axPotential,'y'); zlabel(axPotential,'V');
xlabel(axWave,'x'); ylabel(axWave,'y'); zlabel(axWave,'Re(psi)');
xlabel(axDensity,'x'); ylabel(axDensity,'y'); zlabel(axDensity,'|psi|^2');

    function toggleCustom(~,~)
        if strcmp(potentialDrop.Value,'User Defined')
            customField.Enable = 'on';
        else
            customField.Enable = 'off';
        end
    end

    function runSimulation(~,~)
        runButton.Enable = 'off';
        statusLabel.Text = 'Status: Computing...';
        energyLabel.Text = 'Energy: —';
        drawnow;
        try
            N = round(gridField.Value);
            stateIndex = round(stateField.Value);
            k = min(max(8,stateIndex+5),min(80,N^2-2));
            result = solveQuantum2D(potentialDrop.Value,N,lengthField.Value,k,customField.Value);
            if stateIndex > numel(result.energies)
                error('Requested state was not returned. Increase the grid size.');
            end
            psi = result.wavefunctions(:,:,stateIndex);
            cla(axPotential);
            surf(axPotential,result.X,result.Y,result.potential,'EdgeColor','none');
            title(axPotential,'Potential V(x,y)'); colorbar(axPotential);
            view(axPotential,42,28); axis(axPotential,'tight');
            cla(axWave);
            surf(axWave,result.X,result.Y,real(psi),'EdgeColor','none');
            title(axWave,sprintf('Re(psi), state %d',stateIndex)); colorbar(axWave);
            view(axWave,42,28); axis(axWave,'tight');
            cla(axDensity);
            surf(axDensity,result.X,result.Y,abs(psi).^2,'EdgeColor','none');
            title(axDensity,'Probability density |psi|^2'); colorbar(axDensity);
            view(axDensity,42,28); axis(axDensity,'tight');
            energyLabel.Text = sprintf('Energy: %.8g',result.energies(stateIndex));
            statusLabel.Text = 'Status: Complete';
        catch ME
            statusLabel.Text = 'Status: Error';
            uialert(fig,ME.message,'Simulation error');
        end
        runButton.Enable = 'on';
    end
end
