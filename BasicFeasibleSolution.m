format short
clc
clear

%% Phase 1 : Input
C = [4 3 0 0];
A = [1 2 1 0;
      3 1 0 1];
b = [8; 9];

[m,n] = size(A);

%% Phase 2 : Basic solutions
pairs = nchoosek(1:n,m);
basicsol = [];
bfsol = [];
nondeg = [];
deg = [];

for i = 1:size(pairs,1)
    
    y = zeros(n,1);          % full vector
    bv = pairs(i,:);         % basic indices
    B = A(:,bv);             % basic matrix
    
    if rank(B) == m
        X = B\b;             % solve system
        y(bv) = X;           % insert values
        basicsol = [basicsol y];
        
        if all(X >= 0)       % feasibility
            bfsol = [bfsol y];
            
            if all(X > 0)    % non-degenerate
                nondeg = [nondeg y];
            else             % degenerate
                deg = [deg y];
            end
        end
    end
end

%% Phase 3 : Optimal solution
cost = C * bfsol;
[opt_value,index] = max(cost);
opt_sol = bfsol(:,index);

disp('Basic Solutions:')
disp(basicsol)

disp('Basic Feasible Solutions:')
disp(bfsol)

disp('Optimal Solution:')
disp(opt_sol)

disp('Optimal Value:')
disp(opt_value)

disp('Non-degenerate BFS:')
disp(nondeg)

disp('Degenerate BFS:')
disp(deg)