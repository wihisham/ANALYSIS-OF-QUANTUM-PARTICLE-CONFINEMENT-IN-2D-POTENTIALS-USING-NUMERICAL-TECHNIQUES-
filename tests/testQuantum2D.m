function tests = testQuantum2D
tests = functiontests(localfunctions);
end

function testInfiniteWellGroundStateAgainstDiscreteBenchmark(testCase)
N = 30;
L = 2;
result = solveQuantum2D('Infinite Square Well',N,L,4,'');
dx = L/(N+1);
expected = 2*(1-cos(pi/(N+1)))/(dx^2);
verifyEqual(testCase,result.energies(1),expected,'RelTol',1e-8);
for k = 1:numel(result.energies)
    psi = result.wavefunctions(:,:,k);
    discreteNorm = sum(abs(psi(:)).^2)*dx^2;
    verifyEqual(testCase,discreteNorm,1,'AbsTol',1e-10);
end
end

function testPotentialShapesAndFiniteValues(testCase)
types = {'Harmonic Oscillator','Gaussian Well','Gaussian Barrier','Yukawa Potential'};
for k = 1:numel(types)
    result = solveQuantum2D(types{k},20,2,3,'');
    verifySize(testCase,result.potential,[20 20]);
    verifyTrue(testCase,all(isfinite(result.potential(:))));
    verifyTrue(testCase,all(isfinite(result.energies)));
end
end

function testCustomPotential(testCase)
result = solveQuantum2D('User Defined',20,2,3,'X.^2 + Y.^2');
verifyEqual(testCase,result.potential,result.X.^2+result.Y.^2,'AbsTol',1e-12);
end
