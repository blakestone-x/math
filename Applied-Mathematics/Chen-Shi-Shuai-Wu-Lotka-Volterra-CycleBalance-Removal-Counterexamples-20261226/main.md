# Strictly weak competition can have an unstable coexistence equilibrium on a directed three-cycle

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `efb3b12840f484cec83fd0b6e18b917c678fbc3e9cee7a5e0088074370f0c29d`. 


Internally mathematically audited, 26 December 2026; external priority provisional. Shanshan Chen, Junping Shi, Zhisheng Shuai, Yixiang Wu, *Global dynamics of a Lotka–Volterra competition patch model*, Nonlinearity 35 (2022)817–842, DOI10.1088/1361-6544/ac3c2e, arXiv2101.02265v2 https://arxiv.org/pdf/2101.02265. Source (1.2)–(1.3), (A1)–(A3), Theorem3.1 and Theorem3.2. Final discussion PDF page32 explicitly conjectures Theorem3.2 remains valid when the cycle-balanced hypothesis A3 is removed. We give a fully rational counterexample on three patches, strict bc<1, all positive resources, common irreducible connection matrix and distinct positive dispersal rates. This answers the exact universal conjecture negatively, and shows Theorem3.1 cannot omit cycle balance either. Three patches minimum by source A3b and Proposition2.3: every irreducible two-patch matrix is cycle-balanced. No claim of accepted erratum or application to real ecological data.

Priority: live GitHub exact source ID2101.02265 pre/post zero and exact authors/title+cycle-balanced query zero; current conventional primary and indexed specialist searches found original and related papers, not same conjecture answer. Related 2026 weak competition asymmetric diffusion article S100757042600002X treats mobile and sedentary competitors (different model), 2026 MBE23(4)800–812 DOI10.3934/mbe.2026032 solves symmetric-diffusion HST conjecture (distinct), 2025 JDE437:113278 advection and 2025 CPAA doi10.3934/cpaa.2025116 stream dispersal models are distinct. Prior reversible/cycle-balanced theorem is fully credited. No first-priority conclusion from negative search.

## 1. Actual source model and exact parameters

For n patches, both species obey
 u'_i = μu Σ_j L_ij u_j + u_i(p_i−u_i−c v_i),
 v'_i = μv Σ_j L_ij v_j + v_i(q_i−b u_i−v_i).
Connection matrix L has nonnegative off-diagonal entries and column sum zero (L_ij is migration from j to i). Strongly connected weighted digraph means irreducibility. Source assumes b,c>0 and 0<bc≤1, p_i,q_i>0, plus cycle balance (removed by conjecture).

Choose n=3 and
 L = [[−1/64,0,1/64],[1/64,−64,0],[0,64,−1/64]],
 μu=5/2, μv=20, b=c=999/1000,
 U=(8,1/4,16), V=(8,1/128,4).
L indeed is irreducible and each column sums to zero. It is not cycle-balanced (reverse arcs absent). Strict weak competition bc=998001/1000000<1.

Set resources
 p_i=U_i+cV_i−μu(LU)_i/U_i,
 q_i=bU_i+V_i−μv(LV)_i/V_i.
Precisely
 128000 p=(2041976,20352999,2244488),
 128000 q=(2066976,122912968,2277952).
Every resource component is strictly positive, and these definitions make (U,V) an exact positive equilibrium by substitution in (1.3). All model parameters are admissible under A1 and A2.

## 2. Exact unstable eigenvalue certificate

Let J be the 6×6 Jacobian at (U,V). Use diagonal similarity by D=diag(U_1,U_2,U_3,−V_1,−V_2,−V_3). The cooperative ratio-coordinate matrix M=D^-1 J D has:
 for i≠j, M_ij=μu L_ij U_j/U_i and M_(3+i,3+j)=μv L_ij V_j/V_i;
 M_ii=−U_i−μu Σ_{j≠i} L_ij U_j/U_i,
 M_(3+i,3+i)=−V_i−μv Σ_{j≠i} L_ij V_j/V_i;
 M_(i,3+i)=cV_i and M_(3+i,i)=bU_i; all other cross entries vanish.
This follows by direct differentiation and the equilibrium identity.

The exact integer matrix A=−128000 M is
 [ [1034000,0,−10000,−1022976,0,0],
   [−160000,192000,0,0,−999,0],
   [0,−320000,2368000,0,0,−511488],
   [−1022976,0,0,1044000,0,−20000],
   [0,−31968,0,−40960000,40961000,0],
   [0,0,−2045952,0,−320000,832000] ].

Its determinant is
 det A = −3186566092306798099584476703096832 <0.
For reproducibility the exact Bareiss fraction-free diagonal pivots before the final determinant are
 1034000,
 198528000000,
 469602304000000000,
 14476441518342144000000,
 592833074778952453220990976000.
All are nonzero, so no row exchanges. At elimination stage k, replace lower-right entries a_ij by (a_ij a_kk−a_ik a_kj)/previous_pivot, with previous_pivot initially1. Every division is exact. The resulting bottom-right final entry is the displayed determinant. A direct permutation sum of the 720 signed products yields the same integer (can verify independently).

As 6 is even, det(−M)=128000^-6 det A<0. The real characteristic polynomial P(t)=det(tI−M) is monic degree6 and P(0)<0, P(t)>0 for sufficiently large positive t. The intermediate value theorem gives t*>0 with P(t*)=0. Therefore J, similar to M, has a strictly positive real eigenvalue. Linear instability theorem for smooth autonomous ODE implies (U,V) is unstable. Since (U,V) lies strictly inside positive state space, arbitrarily close admissible initial conditions exhibit instability. (Alternatively irreducible Metzler M gives positive eigenvector at its largest real eigenvalue.)

### Independent exact arithmetic certificate (plain Node/JS)

The following derives all integers from model parameters using a single denominator and rational arithmetic rather than copying the matrix:

```js
const g=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let h=g(a,b);return [a/h,b/h]};
const add=([a,b],[c,d])=>R(a*d+b*c,b*d);
const neg=([a,b])=>[-a,b];
const mul=([a,b],[c,d])=>R(a*c,b*d);
const div=([a,b],[c,d])=>R(a*d,b*c);
const sum=xs=>xs.reduce(add,R(0));
const u=[R(8),R(1,4),R(16)],v=[R(8),R(1,128),R(4)];
const L=[[R(-1,64),R(0),R(1,64)],[R(1,64),R(-64),R(0)],[R(0),R(64),R(-1,64)]];
const b=R(999,1000),c=b,h=R(5,2),k=R(20),den=128000n;
const p=[],q=[],M=Array.from({length:6},()=>Array.from({length:6},()=>R(0)));
for(let i=0;i<3;i++){
 p[i]=add(add(u[i],mul(c,v[i])),neg(mul(h,div(sum(L[i].map((z,j)=>mul(z,u[j]))),u[i]))));
 q[i]=add(add(mul(b,u[i]),v[i]),neg(mul(k,div(sum(L[i].map((z,j)=>mul(z,v[j]))),v[i]))));
 let au=R(0),av=R(0);
 for(let j=0;j<3;j++)if(j!==i){
 M[i][j]=mul(h,mul(L[i][j],div(u[j],u[i])));
 M[3+i][3+j]=mul(k,mul(L[i][j],div(v[j],v[i])));
 au=add(au,M[i][j]);av=add(av,M[3+i][3+j]);
 }
 M[i][i]=neg(add(u[i],au)); M[3+i][3+i]=neg(add(v[i],av));
 M[i][3+i]=mul(c,v[i]);M[3+i][i]=mul(b,u[i]);
}
const scaled=([a,b])=>{if((a*den)%b)throw Error('not integer');return a*den/b};
const A=M.map(row=>row.map(x=>-scaled(x)));
if(p.some(x=>x[0]<=0n)||q.some(x=>x[0]<=0n))throw Error('resource');
let perms=0;
function determinant(A){
 let n=A.length,total=0n;
 function rec(i,used,sgn,prod){
 if(i===n){perms++;total+=sgn*prod;return}
 for(let j=0;j<n;j++)if(!(used>>j&1)){
 let inv=0;for(let l=j+1;l<n;l++)inv+=(used>>l&1);
 rec(i+1,used|(1<<j),inv%2?-sgn:sgn,prod*A[i][j]);
 }}
 rec(0,0,1n,1n);return total;
}
let det=determinant(A);
console.log(p.map(scaled).map(String),q.map(scaled).map(String),det.toString(),perms);
if(det!==-3186566092306798099584476703096832n||perms!==720)throw Error('certificate');
```

## 3. Consequence for the exact source conjecture

Source Theorem3.2 partitions all positive dispersal parameters into two cases of globally asymptotically stable semitrivial equilibria for all positive initial data, one case of unique globally asymptotically stable positive equilibrium, or degenerate bc=1 with proportional single-species equilibria and a segment of equilibria. Here strict bc<1 rules out the last case. The existence of our positive stationary point rules out global attraction to either semitrivial equilibrium, because that stationary point is itself admissible positive initial data. The remaining case would require a unique globally asymptotically stable positive equilibrium, but our positive equilibrium is unstable. Hence none of the alternatives can hold. This refutes the source's final-discussion conjecture of deleting A3 without changing the theorem or assumptions. Theorem3.1 local-stability extension also fails directly.

The determinant sign, strict positive resource/dispersal and strict bc<1 are all open inequalities, giving a neighborhood of counterexamples parametrized continuously by U,V, off-diagonal L rates, b,c,μu,μv, with p,q defined from the equilibrium formula. In particular adding all missing reverse migration arcs with sufficiently small positive rates (and adjusting each diagonal to preserve column sum zero) yields complete weighted digraphs with all off-diagonals positive and still noncycle-balanced; strict instability remains. Thus failure is not due to absent reverse edges or equality at bc=1. No explicit upper bound on size of this neighborhood needed for existence.

This is a precise mathematical counterexample to an asserted possible extension, not criticism of the already-proved cycle-balanced theorem, and no claim that real ecosystems follow these particular parameters. Independent cold audit required before publication.
