% Construction of model
% Variabili: col(E), dove E è l'insieme degli archi, e col(e) dà il colore di un arco e
% Domini: {1,2,3}
% Vincoli: Given a graph <V, E>, ∀ e1, e2, e3 ∈ E, if ∃ v1, v2, v3 ∈ V s.t. e1=v1↔v2, e2=v2↔v3, e3=v3↔v1 ==> {col(e1), col(e2), col(e3)} =/= {1,1,1}, {2,2,2}, {3,3,3}

% Specify the graph - starting at the first node, write the ending node of all edges. Repeat for all nodes. Note that this method specifies all edges twice.
int: nc = 3;
int: v; % num vertices
int: N; % num edges
array [1..2*N] of 1..v: froms;  % starting node of edges
array [1..2*N] of 1..v: tos; % ending node of edges

% Variables and constraints
array[1..2*N] of var 1..nc: edges; % colours of edges, counting twice
constraint forall (i in 1..2*N, j in 1..2*N, k in 1..2*N) 
  (if froms[i]==tos[j] /\ froms[j] == tos[k] /\ froms[k] == tos[i]
  then exists (ind1 in {i,j,k}, ind2 in {i,j,k})(edges[ind1]!=edges[ind2]) endif); % forces one different edge
constraint forall (i in 1..2*N, j in 1..2*N)
  (if froms[i] == tos[j] /\ froms[j] == tos[i] then edges[i] == edges[j] endif);

solve satisfy;


% For example given run with input:
% v = 11
% N = 19
% froms = [1,1,1,1,  2,2, 2,2,2,3, 3,3,3,4, 4,4,5,5,5,5,6,6,7,7, 7,8,8,8,8,9,9,9,10,10,11,11,11,11]
% tos   = [8,9,5,11,11,9,10,7,3,4,11,2,7,5,11,3,6,8,1,4,8,5,2,10,3,9,1,5,6,2,1,8, 2, 7, 1, 2, 3, 4]