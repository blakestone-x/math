# Random completion Conjecture 6.1: exact P4 case (first open odd path)

Complete proof candidate, independent audit requested. Primary Xiamiao Zhao, Yuanpei Wang, Junpeng Zhou, *Extremal Gain of Graph Copies under Random Completion*, arXiv:2612.25514v1 (3 Dec 2026), https://arxiv.org/html/2612.25514v1 §6 Conjecture 6.1 and §1 after Theorem 1.3 explicitly identify P4 (four vertices, three edges) as the first missing odd path. Targeted searches 22 Dec by title, conjecture number, P4, tree random completion, Hexagon found no matching later result. Novelty provisional. This does not settle all trees.

## Statement

For every completion probability p∈(0,1), put q=1−p, r=√q, rho=p sqrt(q)/(1−q^(3/2)) = r(1+r)/(1+r+r²), Lambda=p³/(1−q^(3/2))². For any [0,1]-valued symmetric graphon W, W_p=p+qW. Then

t(P4,W_p)−t(P4,W) <= Lambda,

with equality if and only if W is rho-regular (degree function constant rho almost everywhere). Thus Zhao–Wang–Zhou Conjecture 6.1 is fully resolved for the three-edge path, equivalently for every tree on at most four vertices (other trees already known). Their Lemma 2.3 equates graphon maximum with asymptotic normalized random-completion gain gamma. Equality characterization gives asymptotic regularity of all extremizing finite graph sequences by cut compactness and continuity, as their Theorem 1.3 argument. No assertion about exact finite extremizers.

## 1. Exact quadratic-energy gap identity

Notation d(x)=∫W(x,y)dy, e=∫d, V=Var(d), M_j=∫ d^j. Let T3=t(P4,W)=∫W(x,y)d(x)d(y) dxdy (integrate endpoints of path), so M2=t(P3,W). Write Q=1−q³>0 and B=p q²/Q = r⁴/(1+r²+r⁴).

Expand the three edges, recognizing two adjacent and one disjoint two-edge subsets:
Ψ=t(P4,W_p)−t(P4,W)
=p³+3p² q e+p q²(2M2+e²)−Q T3.

The constant-graphon polynomial is h(x)=(p+qx)³−x³=p³+3p² q x+3p q² x²−Q x³. Its unique maximum is at x=rho, value Lambda (primary Lemma 4.2, or differentiate). Factor
Lambda−h(e)=Q(e−rho)²(e+2rho−3B)
by h'(rho)=0 and matching cubic coefficient.

Since M2=e²+V, the exact gap is
(Lambda−Ψ)/Q = T3−e³−2B V+(e−rho)²(e+2rho−3B).       (1)

Also, with h=d−rho (rename function h distinct from polynomial above if desired), ∫h²=V+(e−rho)² and
⟨h,W h⟩=T3−2rho M2+rho² e.
Substitute/expand to obtain the alternative exact identity
(Lambda−Ψ)/Q = ⟨h,W h⟩ +(2rho−2B)V +(2rho−3B)(e−rho)².     (2)

For any real integrable h, W∈[0,1] gives
⟨h,W h⟩>=−2(∫h_+)(∫h_−)
=−(1/2)[(∫|h|)²−(∫h)²]>=−(1/2)Var(h)=−V/2,
where the first inequality drops same-sign pairs and bounds opposite-sign products by W≤1, last by Cauchy-Schwarz on probability space. Therefore (2) is nonnegative whenever 2rho−2B>=1/2 and 2rho−3B>=0.

## 2. All completion probabilities with sqrt(q)>=1/3

The identities
rho=r(1+r)/(1+r+r²), B=r⁴/(1+r²+r⁴)=rho*r³/(1+r³)
follow by factoring 1−r³,1−r⁶, or noting (1+r)(1+r²+r⁴)=(1+r+r²)(1+r³).
In particular 2rho−3B>0 for 0<r<1, as B/rho<1/2.
For r>=1/3,
2rho−2B=2rho/(1+r³)>1/2
because
4r(1+r)−(1+r+r²)(1+r³)=−1+3r+3r²−r³−r⁴−r⁵>0.
Indeed −1+3r>=0 and 3r²>r³+r⁴+r⁵ for r<1. Thus from (2) the gap is strictly positive unless V=0 and e=rho.

## 3. Tree path entropy bound (all graphons)

We need T3 >= e³+e² V. For e=0 trivial. If e>0, use stationary Markov path X0,X1,X2,X3 with initial distribution π(dx)=d(x)dx/e and transition W(x,y)dy/d(x) on d>0 (arbitrary on d=0, π-null and not reached). Symmetry gives stationarity. The joint density relative to four independent uniform coordinates is W01 W12 W23/[e d(x1)d(x2)] on positive-degree support; outside it, the product W factors is zero a.e. Thus
T3=e E[d(X1)d(X2)] ≥ e exp(2 E_π log d)
by Jensen for the exponential (d log d integrable with 0 log0=0).
The convex function x log x on [0,1] has second derivative 1/x>=1 on (0,1], so its first-order Taylor lower bound at e includes (x−e)²/2, valid at x=0 by continuity. Integrating gives
∫d log d >= e log e+V/2.
Consequently T3>=e³ exp(V/e)>= e³+e² V. This is the only additional input to cover high completion probabilities; no general tree domination assumption.

## 4. Remaining probabilities 0<r<1/3

Here rho=r/(1+r²/(1+r))>=9r/10 and B<=r⁴. Hence rho²>2B and e+2rho−3B>=2rho−3B>0.

If e>=sqrt(2B), by (1) and §3 the normalized gap is at least
(e²−2B)V + (e−rho)²(e+2rho−3B)>=0.
Equality forces e=rho by the positive last factor and then V=0 since rho²>2B.

If e<sqrt(2B)<=sqrt(2)r²<r/2, then |e−rho|>2r/5 and e+2rho−3B>=9r/5−3r⁴>3r/2, giving
(e−rho)²(e+2rho−3B)> (6/25)r³.
But V<=∫ d²<=e (as 0<=d<=1), so negative term in (1) is at most
2B V<=2r⁴ e<2sqrt(2)r⁶ < r³/9 < (6/25)r³,
where r³<1/27 and 2sqrt(2)<3. Also T3>=e³ by §3. Thus strict gap. This includes e=0.

All cases covered. Conversely if W rho-regular, W_p has degree p+q rho, and path densities are exactly cubes by successive leaf integration. Therefore the equality statement holds.

## 5. Implication for graph sequences and novelty scope

By the primary graphon compactness result (Lemma 2.3), this proves gamma_{P4}(p)=Lambda_3(p). All maximizing graphons rho-regular. For finite graph sequences, if gain tends to max, every cut-convergent subsequence has a rho-regular graphon limit because density expression is continuous. Degree functions converge in L1 to rho under such cut convergence (test sign of degree difference against all second-coordinate vertices); hence asymptotic rho-regularity. Conversely asymptotic degree regularity gives t(P4,W_n)→rho³ and t(P4,(W_n)_p)→(p+q rho)³ by telescoping leaf integration (or direct path formula). This is exactly the structural prediction of Conjecture 6.1 for P4.

The method uses exact cubic factoring and elementary quadratic-energy/entropy estimates, unlike primary dominating-graph argument which explicitly excludes P4. Prior semi-inducibility of individual colored paths (e.g. Deng arXiv:2607.27911, alternation results) does not determine this weighted sum. No external peer review or formal proof claim.
