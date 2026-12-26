# Unique optimal Poisson awareness and sharp vanishing peaks in random-awareness rumor dynamics

**Mathematical manuscript; independent internal mathematical and certificate audits passed. Publication priority and external review remain provisional.** Cristian F. Coletti, Denis A. Luiz, Alejandra Rada, *The Maki-Thompson model with random awareness*, arXiv:2508.07099v1 (9 August 2025), https://arxiv.org/pdf/2508.07099v1, Sections 3.1–3.3 and Remark 2. The paper subsequently appeared in J. Stat. Mech. 2026, 053402, DOI 10.1088/1742-5468/ae69b9; the final publisher full text was not accessible during this check, so all explicit problem attribution below is to the accessible arXiv version. Section 3.1 explicitly asks existence and uniqueness of the maximizing Poisson parameter; the same section numerically suggests that the maximum is below 0.1 and the terminal ignorant fraction tends to 0. Section 3.3 conjectures that the maximal spreader fraction for uniform awareness vanishes, with a numerical terminal fraction near 0.3085. Section 3.2 describes numerical zeta limits. We answer these claims in the deterministic standard-configuration limiting trajectory specified by the source, including a rigorous finite integer certificate for the Poisson parameter optimizer. We do not assert a new finite-population fluid-limit theorem.

Conventional literature gate 2026-12-26: exact title plus maximum, Poisson, uniqueness and uniform conjecture retrieved the original preprint, published article abstract, portal metadata and a summary blog, no indexed independent exact answer. The repository search for 2508.07099 returned no matches. The final publication may revise the original statements; priority and final-version scope remain provisional.

## 1. Exact reduction to Poisson transforms

Let p_j be the awareness pmf on the nonnegative integers with p_1>0. The source uses q_1=p_1 and, for j>=2 with positive denominator, q_j=p_j/(sum_{h>=j}p_h). Formula (8) and Remark 2 give in accelerated time t the standard-configuration limiting spreader trajectory y(0)=0 and

$$
y'(t)=\sum_{i\ge0}a_i e^{-t}t^i/i!-1,\quad
a_0=1+p_1,\quad a_i=P(K\ge i+1)+p_{i+1}\ (i\ge1),
$$

where K has distribution p. Terms with a zero tail are zero; thus no undefined q_j is needed. If J_t is Poisson(t), write d_0=p_1 and d_i=p_{i+1}-P(K<=i) for i>=1; then y'=E d_{J_t}. Integrating termwise,

$$
y(t)=\sum_{i\ge0}a_i A_i(t)-t,\qquad
A_i(t)=P(J_t>i).
$$

Indeed A_i'=P(J_t=i), and absolute convergence on bounded t follows from 0<=a_i<=2 and Σ A_i=t. If the pmf has finite mean μ, Σ a_i=1+μ (sum the tails), so y(t)<=1+μ−t. In all distributions studied below y' has exactly one strictly positive zero, is positive before it and negative after; thus the unrestricted global maximum coincides with the physical peak before the first strictly positive zero of y. The latter zero is the terminal accelerated time and the final ignorant fraction is e^-t by source Theorem 2.1.

For a sign criterion, if d_0>0, d_i has only one sign change from positive to nonpositive, with eventually strictly negative coefficients, then y' has at most one positive zero. To see this divide the series e^t y'(t) by t^r where r is the largest index with d_r>=0 (finite in our examples). All positive terms then have nonpositive exponents and all negative terms strictly positive exponents, so the resulting function is strictly decreasing on (0,infinity). Also a_i->0 gives y'(t)->−1, and y'(0)=p_1>0. Therefore the unique positive zero exists, and y has unique peak and unique positive terminal zero. Uniform and zeta can also be handled by direct monotonicity of d_i.

## 2. Poisson awareness: existence, uniqueness, and the quantitative maximum

Take K~Poisson(λ), λ>0. Write p_i=e^-λ λ^i/i!, with negative-index masses zero. For i>=1,

$$
\frac{P(K\le i)}{p_{i+1}}=\sum_{h=1}^{i+1}(i+1)(i)\cdots(i+2-h)\lambda^{-h}.
$$

This ratio is strictly increasing in i and tends to infinity; hence the sign criterion applies. Let Y(λ)=max_{t>=0} y(λ,t), the maximum over the unique physical peak. We prove Y has exactly one global maximizer λ_* and

$$
1.5\le\lambda_*\le1.875,\quad
0.5\le t_*\le0.75,\quad
0.095<Y(\lambda_*)<0.1.
$$

The observed approximate maximizer near λ=1.67 is consistent with the source; no approximation is used in the proof.

### 2.1. Analytic tail reduction

For λ>=40 and i>=0.6λ, we have

$$
P(K\le i)\ge p_i+p_{i-1}+p_{i-2}\ge
p_i (1+0.6+0.6(0.6-1/40)),
$$

while p_{i+1}<=p_i/0.6. Therefore d_i<0 there. By integration of the positive coefficient upper bound, using ∫_0^∞ e^-t t^i/i!dt=1,

$$
Y(\lambda)\le p_1+\sum_{1\le i<0.6\lambda}p_{i+1}
\le P(K\le0.625\lambda).
$$

The usual exponential Chernoff bound gives this last probability at most exp[−λ(1−5/8+(5/8)log(5/8))]. Since log(5/8)>−1/2 (exp(1/2)>1+1/2+1/8>8/5), it is strictly less than exp(−40/16)=exp(−2.5)<19/200. The last bound follows directly from the first six nonnegative terms of the exponential series. For λ<=40, the finite-mean bound from Section 1 gives y(λ,t)<=41−t, so no positive peak at t>=41. At λ=0, a_0=1 and all a_i=0 for i>=1, so y(0,t)=1−e^-t−t<=0. At t=0 all profiles are zero.

The function y extends smoothly in λ,t throughout the nonnegative quadrant (locally uniformly convergent entire series of Poisson masses and integrals). The witness in the certificate below has y>19/200. It follows that a global maximum is attained strictly inside the rectangle [0,40]×[0,41]; all maximizers are critical points. To prove uniqueness it now suffices to isolate all such maximizers in one convex rectangle and show the Hessian is strictly negative definite there.

### 2.2. Derivative bounds used in certificate

Set b_i=∂_λ a_i and c_i=∂_λλ a_i. Differentiating p_i'=p_{i-1}−p_i gives

$$
b_0=p_0-p_1,\quad c_0=p_1-2p_0,
$$
$$
b_i=2p_i-p_{i+1},\quad c_i=2p_{i-1}-3p_i+p_{i+1}\quad(i\ge1).
$$

Let j_i=P(J_t=i). The exact six evaluated quantities are

$$
(y,y_\lambda,y_t,y_{\lambda\lambda},y_{\lambda t},y_{tt})
=(\sum a_i A_i-t,\sum b_i A_i,\sum a_i j_i-1,\sum c_i A_i,\sum b_i j_i,\sum(a_{i+1}-a_i)j_i).
$$

Globally |y_{λλ}|<=8, |y_{λt}|<=2, |y_{tt}|<=2: respectively sum |c_i|<=8, |b_i|<=2, and 0<=a_i<=2. Third derivatives satisfy |y_{λλλ}|<=16, |y_{λλt}|<=6, |y_{λtt}|<=4, |y_{ttt}|<=4. For the first one, c_0'=3p_0−p_1 and c_i'=2p_{i-2}−5p_{i-1}+4p_i−p_{i+1} give total absolute sum <=15. For the next, |c_i|<=6. The last two use single finite differences of b_i and second finite differences of a_i against the Poisson pmf. All bounds include λ=0,t=0 by right derivatives and extend to the needed rectangle boundaries.

On a closed rectangle centered at (λ,t) with half-widths h,k, Taylor and the global bounds give

$$
\sup y\le y(\lambda,t)+|y_\lambda|h+|y_t|k+4h^2+2hk+k^2.
$$

A rectangle can alternatively be discarded if |y_λ|>8h+2k or |y_t|>2h+2k. For the Hessian, write U=y_{λλ}+16h+6k and V=y_{tt}+4h+4k and C=|y_{λt}|+6h+4k at the center. If U<0,V<0,UV>C², the Hessian is negative definite everywhere on the rectangle, since the diagonal entries are <=U,V and the absolute off-diagonal <=C.

### 2.3. Exact integer certificate and its arithmetic guarantee

The following certificate uses no floating-point value or comparison for numerical mathematics. Coordinates are dyadic with scale R=2^40; subdivisions stop with depth <=23 for the global check and <=15 for the Hessian check. Each evaluation uses fixed-point scale Q=2^128. Every integer represents its real value divided by Q. Products are truncated toward zero with absolute error <1/Q. All inputs X are exact fixed-point coordinates divisible by 64, including the separate witness. The function pois evaluates exp(−X) by the order-40 alternating Taylor series at X/64, followed by six squarings, then obtains the pmf by recurrence. Here X is understood in its scaled real convention. For X/64<=41/64<1, each term recursion has contraction factor <=41/64 and roundoff <1/Q, giving term errors <=3/Q. The truncation error is <=(41/64)^41/41!<1/Q; summing all term errors gives at most 121/Q. Each squaring has error propagation <=3 times the previous error plus 1/Q (the approximations stay in [−tiny,1+tiny]), so after six the error is <2^20/Q. The subsequent Poisson recurrence at X<=41 multiplies each earlier error by a factor bounded in the sum by exp(41)<2^60 (because 60 log 2>41). It adds <1/Q per step; iterating gives absolute error <(2^20+1)2^60/Q<2^-47 for every mass. This bound follows by expanding the recurrence; the product of factors after index k over j steps is X^j k!/(k+j)!<=X^j/j!, and summing yields exp(X).

Truncation levels are N=180 globally and N=32 in the local Hessian box and witness (both parameters <=2 in the latter). In each case the omitted tails of all six sums are bounded by 32 Σ_{m>=N−2}(m+1) M^m/m!, where M=41 globally, M=2 locally. This bound follows by replacing sums of absolute a_i,b_i,c_i and finite differences by sums of Poisson probabilities and (for a_i) by their tails; j_i,A_i<=1. The ratio of successive terms in that bound is <=1/3, so it is at most 64(N−1) M^{N−2}/(N−2)! <2^-60. The last two inequalities can be checked by integer products (and hold for both explicit (M,N) pairs).

The cumulative probability errors for each S,A and for a_i are <2^-39, as are those for b_i,c_i. All true factors have absolute value <=3, except a cumulative probability <=1. In every product in the six sums the absolute error is <5·2^-39, including the finite difference (a_i−a_{i−1}) with doubled first factor error and second factor bounded by one; roundoff <1/Q is covered by the same bound. There are at most 181 products per sum, with exact remaining additive terms. Hence each returned approximation differs from the true value by less than 2^-25. This is the uniform ERR used by every test; products in the certificate upper bounds are themselves rounded down by <1/Q, covered by an additional explicit 16/Q guard in the global upper test and 2/Q in the witness. The Hessian determinant comparison uses exact integers after outward additive error allowances, with no division.

The global check isolates every possible global maximizer inside B=[3/2,15/8]×[1/2,3/4]. It starts with the entire rectangle, bisects the longer dimension, and terminates by either a value upper bound below 19/200, the analytic t-bound, a gradient rejection, or inclusion in B. It never guesses that nonterminating branches are valid: the run has explicit depth and count limits that throw an error rather than pass. The exact replay visits 43,137 rectangles, including 35 retained entirely in B; 21,457 value rejections, 77 analytic rejections, and zero gradient rejections. There are 21,568 splits and maximum depth 23. The Hessian check starts with B and subdivides until every resulting rectangle passes the strict determinant test; exact replay visits 28,181 rectangles, 14,091 Hessian passes, 14,090 splits, maximum depth 15. These checks together prove uniqueness of the maximizer, since a twice differentiable function with negative definite Hessian everywhere on a convex box is strictly concave there. Since a global maximizer exists and all lie in B, exactly one exists.

The certificate also uses the witness (27/16,5/8), which has y>19/200. Strict concavity bounds the maximum by the tangent plane there: within B the coordinate deviations are <=3/16 and <=1/8. The exact upper test then shows the global peak <1/10. This proves the upper threshold suggested by the source, without relying on plotted numerical values.

Independent replay code (ordinary modern JavaScript, BigInt support required; e.g. save as certificate.js and run node certificate.js). The only standard output is the three successful check summaries; any problem throws. Counts are deterministic.


```javascript
const Q=1n<<128n,R=1n<<40n,SHIFT=88n,ERR=Q>>25n,LOW=19n*Q/200n;
const abs=x=>x<0n?-x:x, mul=(x,y)=>x*y/Q;
function pois(X,N){let x=X/64n,term=Q,s=Q;for(let i=1n;i<=40n;i++){term=term*x/(Q*i);s+=(i%2n?-term:term);}for(let i=0;i<6;i++)s=mul(s,s);let p=[s];for(let i=1n;i<=BigInt(N+2);i++)p.push(p[p.length-1]*X/(Q*i));return p}
function EV(L,T,N){const p=pois(L,N),j=pois(T,N);let S=Q,A=Q,y=-T,dy=-Q,dl=0n,dll=0n,dlt=0n,dtt=0n,prev=0n;for(let i=0;i<=N;i++){S-=p[i];A-=j[i];let a=i===0?Q+p[1]:S+p[i+1],b=i===0?p[0]-p[1]:2n*p[i]-p[i+1],c=i===0?p[1]-2n*p[0]:2n*p[i-1]-3n*p[i]+p[i+1];y+=mul(a,A);dy+=mul(a,j[i]);dl+=mul(b,A);dll+=mul(c,A);dlt+=mul(b,j[i]);if(i>0)dtt+=mul(a-prev,j[i-1]);prev=a;}return [y,dl,dy,dll,dlt,dtt]}
const box=[3n*R/2n,15n*R/8n,R/2n,3n*R/4n];
function check(kind){let stack=[kind==="global"?[0n,40n*R,0n,41n*R,0]:[...box,0]],ct=0,keep=0,split=0,md=0,reason={};while(stack.length){let[a,b,c,d,k]=stack.pop();ct++;md=Math.max(md,k);if(ct>200000||k>36)throw Error("limit");if(kind==="global"&&a>=box[0]&&b<=box[1]&&c>=box[2]&&d<=box[3]){keep++;continue;}if(kind==="global"&&b+R<=c){reason.analytic=(reason.analytic||0)+1;continue;}
let l=(a+b)/2n,t=(c+d)/2n,dl=(b-a)/2n<<SHIFT,dt=(d-c)/2n<<SHIFT,v=EV(l<<SHIFT,t<<SHIFT,kind==="global"?180:32);
if(kind==="global"){
 let ub=v[0]+ERR+mul(abs(v[1])+ERR,dl)+mul(abs(v[2])+ERR,dt)+4n*mul(dl,dl)+2n*mul(dl,dt)+mul(dt,dt)+16n;
 if(ub<LOW){reason.value=(reason.value||0)+1;continue;}
 if(abs(v[1])>ERR+8n*dl+2n*dt||abs(v[2])>ERR+2n*dl+2n*dt){reason.gradient=(reason.gradient||0)+1;continue;}
}else{
 let A=v[3]+ERR+16n*dl+6n*dt,B=v[5]+ERR+4n*dl+4n*dt,C=abs(v[4])+ERR+6n*dl+4n*dt;
 if(A<0n&&B<0n&&A*B>C*C){reason.hessian=(reason.hessian||0)+1;continue;}
}
split++;if(dl>dt)stack.push([a,l,c,d,k+1],[l,b,c,d,k+1]);else stack.push([a,b,c,t,k+1],[a,b,t,d,k+1]);}return{ct,keep,split,md,reason}}

function witness(){let v=EV(27n*Q/16n,5n*Q/8n,32);let upper=v[0]+ERR+mul(abs(v[1])+ERR,3n*Q/16n)+mul(abs(v[2])+ERR,Q/8n)+2n;if(!(v[0]-ERR>LOW&&10n*upper<Q))throw Error("witness");return {lower:v[0]-ERR>LOW,upper:10n*upper<Q}}
console.log(witness(),check("global"),check("hessian"));

```

## 3. Sharp uniform-awareness asymptotics

Let K be uniform on {0,1,...,k}, k>=1. Then a_0=1+1/(k+1); for 1<=i<k, a_i=(k-i+1)/(k+1); for i>=k, a_i=0. Therefore

$$
(k+1)y_k'(t)=e^{-t}-E[J_t 1_{J_t<k}]-(k+1)P(J_t\ge k).
$$

The subtracted function of J_t equals i at i<k, k+1 at i>=k, and is increasing and nonnegative. Thus (k+1)y'_k strictly decreases, starts at 1 and ends negative. The peak and terminal root are unique. On every compact interval [0,T], the expression converges uniformly to e^-t−t, because the tail expectation E[(J_T+1)1_{J_T>=k}] tends to zero and J_t is stochastically dominated by J_T. Integrating,

$$
(k+1)y_k(t)\longrightarrow H(t)=1-e^{-t}-t^2/2
$$

uniformly on compact intervals. Let ω be the unique positive solution ω=e^-ω, and r the unique strictly positive root 1−e^-r−r²/2=0. The derivative of H is strictly decreasing with unique positive root ω, and H increases from zero then decreases strictly to minus infinity. The peak times converge to ω by derivative sign brackets. The positive terminal roots converge to r by H sign brackets and uniqueness of y_k's positive terminal root. In particular,

$$
Y_k=\max y_k(t)\sim\frac{1-\omega-\omega^2/2}{k+1},\qquad
x_{1,\infty}^{(k)}\to e^{-r}.
$$

This proves the conjectured vanishing peak and supplies its first-order constant, the peak time and terminal time and fraction. The terminal fraction numerically near 0.3085 in the source is the exact transcendent expression above.

## 4. Poisson terminal ignorant limit, and zeta endpoints

For Poisson awareness, fix T>0. For 1<=i<floor(λ/4) and large λ, P(K<=i)<=p_i sum_{j>=0}(i/λ)^j <=(4/3)p_i, while p_{i+1}/p_i=λ/(i+1)>=4. Thus d_i>=0 for those i and d_0=λe^-λ. For all remaining indices d_i>=−1. Therefore, for each fixed t>0,

$$
y_\lambda(t)\ge \lambda e^{-\lambda}(1-e^{-t})
 -tP(J_t\ge\lfloor\lambda/4\rfloor)>0
$$

for large λ; the second term is superexponentially small in λ by the Poisson Chernoff bound (t fixed). The unique terminal root hence diverges, and the final ignorant fraction tends to zero, as numerically suggested in source Section 3.1.

For zeta awareness p_0=0 and p_i=i^-s/ζ(s), i>=1, s>1. All d_i<0 for i>=1 and d_0>0, so the peak and terminal root are unique. As s->infinity the pmf tends in total variation to the deterministic threshold 1 distribution. The coefficients a_i converge uniformly in i and the derivative profiles converge uniformly on all t; the integrated profiles converge uniformly on compacts. The limit profile is the ordinary Maki–Thompson one, 2(1−e^-t)−t, giving peak t=log 2, height 1−log 2, and terminal ignorant fraction e^-R with R the positive root 2(1−e^-R)=R. All these convergences follow by strict sign bracketing as above, rigorously establishing the source's numerical endpoint.

One further analytic endpoint is available at s down to 1. Define H_i^{(harm)}=Σ_{h=1}^i 1/h. The scaled derivative ζ(s)y_s'(t) converges locally uniformly to

$$
g(t)=e^{-t}+\sum_{i\ge1}\left(\frac1{i+1}-H_i^{(harm)}\right)e^{-t}t^i/i!.
$$

Indeed the coefficient at i>=1 is (i+1)^-s−Σ_{h=1}^i h^-s, converging pointwise and bounded in absolute value by i+1, permitting uniform dominated convergence on compact t intervals by Poisson tail domination. The coefficients form a strictly decreasing sequence starting at 1 and tending to −infinity, so g is continuous and strictly decreasing, with g(0)=1 and g eventually negative (indeed tends to minus infinity as t->infinity). Write G(t)=∫_0^t g(u)du, let τ be its unique positive maximizer and R_0 its unique strictly positive zero. Then peak times converge to τ, terminal roots converge to R_0, and as s down to 1,
$$
Y_s\sim G(\tau)/\zeta(s)\sim G(\tau)(s-1),\quad
x_{1,\infty}^{(s)}\to e^{-R_0}.
$$
The elementary zeta asymptotic follows by comparison of the defining decreasing sum with ∫_1^∞ x^-s dx. This endpoint uses only the exact source deterministic profiles and is not a claim about simultaneous finite population and changing-awareness scaling.

## 5. Scope

The deterministic equations themselves, the stochastic fluid-limit theorem and the fixed-threshold dynamics are credited to the source and its references. The new candidate answers are the global unique Poisson optimum with a reproducible exact integer certificate and strict <0.1 bound, the sharp uniform vanishing law and terminal fraction, and the analytic endpoint limits just derived. No claim of formal verification or external peer acceptance, final-version priority or further stochastic-process scaling is made.
