# Independent cold audit: Aldous–Cruz–Feng Conjecture 5 attracting uniform fixed law

26 December 2026. Exact frozen manuscript 14563 bytes, SHA-256 998391568bcd19663ea60ff1b9b30a0bb89b26f27a68e6ebae5c3fb478fa6897, the exact pre-audit manuscript Verdict mathematical PASS, full disproof of the universally quantified Conjecture 5 by one admissible choice j,k, strengthened to asymptotic interval of ratios. This does NOT disprove the conjectured behavior separately for every (j,k), π_{1,2}, or planar Conjecture 7. No external priority or peer acceptance certified.

## Primary source scope

Direct arXiv PDF 2403.18153, https://arxiv.org/pdf/2403.18153, printed p13–14, confirms Conjecture 5 concerns iterated stationary-law map π_{j,k}^n on any finite space with distinct distances for almost all initial laws; next sentence explicitly defines uniform measure on simplex. No j=1/k=2 restriction in conjecture, and §5.3 later discusses multiple j. Omnipresent limits are point mass or equally weighted pair. Source §5.2 explicitly credits Latin square rank matrices sufficient for uniform invariance and Lemma 6 feasibility iff symmetric (this is already known/credited). Earlier example with π_{2,2} attracts only on one symmetry-restricted perturbation. Thus full-dimensional open basin, not mere existence of invariant law, is critical and genuinely different scope. Conjecture 7 explicitly planar Euclidean π_{1,2} not addressed.

## Metric rank and Euclidean realization

Checked six distances 100,101,102,103,104,105 all distinct, triangle inequality because all sides between 100 and105. Rank for every row s: 0 then s XOR1 (100/101), XOR2 (102/103), XOR3 (104/105). Thus exact Klein rank order, no need translation invariance of actual metric. Recomputed double Gram matrix by squared-distance polarization from vertex0: off-diagonals 100²+102²−105²=9379; 100²+104²−103²=10207; 102²+104²−101²=11019, diagonal 2*100² etc. Exact BigInt replay leading minors 20000, 328194359, 4613026193110 all positive, so SPD and Euclidean tetrahedron in R³. Scope not planar.

## Stationary derivative

For each row s, order-statistic transition probability difference of Bin(k,cumulative mass) upper tails, includes repeated samples no ambiguity at tied same location. F'(t)=k*C(k−1,j−1)t^{j−1}(1−t)^{k−j} by telescoping. At θ=U, rank prefix masses r/4, uniform stationary because convolution matrix doubly stochastic. Interior P positive via all samples equal any target, stationary law unique (eigenvalue1 simple); replacing one redundant equation by normalization has invertible matrix: all stationary linear equations sum to zero for any row vector, so retained independent equations plus sum zero gives only zero homogeneous solution. Cramer's rule gives local analytic map and continuous derivative.

Tangent derivative equation DΓ(I−P)=U dP plus zero mass exact. Klein characters χA=(1,−1,1,−1), χB=(1,1,−1,−1), χC=(1,−1,−1,1) orthogonal spanning 3D tangent. Convolution eigenvalues eA=2F1−2F2+2F3−1, eB=2F2−1, eC=1+2F1−2F3. Nonconstant χ each sign twice, all rank masses strictly positive so e<1. Differentiated prefix χ(s)*S_r exact, column sum average coefficients bA=bC=(f1+f3)/2 and bB=f2 (independently checked prefixes A=(1,0,1,0), B=(1,2,1,0), C=(1,0,−1,0)). Hence formulas (5) precisely b/(1−e), denominators positive; no signed magnitude oversight. Orthogonal real eigenbasis makes operator norm max absolute tangent eigenvalues, not merely spectral radius; all positive in example.

## Independent exact integer recomputation

Recomputed Q=4^66, B_i via independent BigInt binomial sum and A_i via BigInt formula. Every displayed integer matched. Exact inequality slack (right minus left) for (6):
A: 825761333476999853616923865755030602496
B: 1637424001051564106199965783489658224640
C: 1267421702554745079815000325574463165440
All strictly positive; numerical ratios for sanity only 0.8534300331018397, 0.9484097062704658, 0.04941611083250946.

Independent replay algorithm (integer JS):
let choose=(n,k)=>{let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
let Q=4n**66n,B=[],A=[]
for(let t=1;t<=3;t++){let i=BigInt(t),b=0n;for(let v=40;v<=66;v++)b+=choose(66,v)*i**BigInt(v)*(4n-i)**BigInt(66-v);B.push(b);A.push(264n*choose(65,39)*i**39n*(4n-i)**26n)}
let [a,b,c]=A,[x,y,z]=B,da=4n*(Q-x+y-z),db=2n*(Q-y),dc=4n*(z-x)
assertions: da,db,dc>0; 86n*da>100n*(a+c);95n*db>100n*b;5n*dc>100n*(a+c).
This computation is independent of author's Python and uses no floating point for proof inequalities.

## Open basin

Continuity of derivative gives affine-ball radius small enough entirely inside positive simplex and tangent norm bound <1 (example q*=.98). Integrate derivative along line segment from U to θ, contraction toward U; since Γ(U)=U, invariant ball and geometric convergence. Full three-dimensional affine open ball has positive natural simplex measure, and U has four nonzero coordinates. This exactly contradicts almost-everywhere statement; not a measure-zero special-symmetry orbit. No uniform size bound claimed.

## Asymptotic family

For j_k/k→q with 1/2<q<log2/log3≈.63093<3/4, fixed t=1/4,1/2,3/4. Binary entropy I(q||t)>0 for all three. Log derivative rate via k times binomial mass at j_k−1 in k−1 trials and Stirling (q interior). Upper-tail rate for t<q via first mass lower bound and (k+1)*first mass upper by ratios eventually decreasing; F1,F2→0, F3→1 via LLN or lower tail. Relative difference I(q||3/4)−I(q||1/2)=log2−qlog3>0, I(q||1/4)−I(q||1/2)=qlog2+(1−q)log(2/3)>0 for q>1/2. Thus derivative numerators f1+f3=o(F2), F1=o(F2). A denominator ≥4(F2−F1) positive, vA→0; B,C denominators tend to 2,4 respectively, their derivatives go to zero. For each sufficiently large k (not uniform basin) same four-point rank mapping strictly attracting and open basin. Endpoints q=1/2,log2/log3 excluded correctly. No assumption of exact ratio. Stabilizing j,k are eventually interior 1<j<k. Distance-order perturbation leaves entire map unchanged.

## Final scope

No issue found; actual model, Euclidean distinctness and basin verified. The precise statement is that universally quantified Q5 is false, not that for every individual (j,k) its almost-all conclusion fails. Source Latin-invariant point entirely credited. Conventional priority provisional; neither proof priority nor external expert acceptance established. No edits.
