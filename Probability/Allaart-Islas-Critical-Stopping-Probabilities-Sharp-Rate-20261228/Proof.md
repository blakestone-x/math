# Sharp square-root scale for Allaart's critical stopping probabilities

Two independent internal mathematical/source audits passed; external peer review and priority remain provisional. No first solution of the already-solved convergence conjecture and no assertion of the separate even-subsequence monotonicity conjecture.

## 1. Precise source and result

Pieter C. Allaart, *How to stop near the top in a random walk?*, RIMS Kôkyûroku 1682 (2010), 33–40, primary https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1682-05.pdf, Proposition2.1 and Lemma2.1, Conjectures2.1 and2.2 printed p.36. For Bernoulli steps +1 with probability p and −1 with q=1−p, maximize probability of stopping within one unit of the ultimate finite-horizon running maximum. Let p_n be the critical probability for stopping with n steps left at deficit one. Allaart proves stopping optimal iff p≤p_n, p1=1,p2=p3=1/2, p_n<1/2 for n≥4; Conj2.1 asks p_n→1/2 and Conj2.2 asks monotonicity of even subsequence from n=4. José Ángel Islas, *Convergence of the critical probabilities for stopping near the top of a random walk*, arXiv:2610.26670v2 (21 Oct 2026), https://arxiv.org/pdf/2610.26670, Theorem3.1 already proves Conj2.1; earlier Islas arXiv:1711.08857 establishes further oscillation inequalities. We explicitly credit the prior. No claim about exact monotonicity of even n.

We show, along the entire sequence,

    sqrt(n)(1/2−p_n) → c_* = d_*/2,

where d_*>0 is the unique solution

    φ(d_*)/d_* = 5−Φ(d_*),                                   (1)

with φ,Φ standard normal density and CDF. Numerical value c_*≈0.04450238 (illustrative; the exact definition is (1), not numerical approximation). This gives an exact first-order critical bias scale and constant, stronger than known convergence. No need for either parity subsequence to be monotone.

Source gate: current Islas v2 and original Allaart PDF directly read. Islas Proposition2.1 takes p fixed and Theorem3.1 only yields convergence, not rate. Direct exact searches on Allaart/Islas/critical probability/semibest/square-root, exact arXiv source and WRS/Left-to-Solve indexed searches located convergence and earlier oscillation, no exact constant. Live repo search Allaart critical probabilities yielded zero. This is provisional priority, not proof of absence; the 2015 Islas dissertation, DOI10.12794/metadc822812, https://digital.library.unt.edu/ark:/67531/metadc822812/m2/1/high_res_d/dissertation.pdf §2.2 printed p27 and pp28–30, expressly uses the same deterministic wait-to-three baseline in oscillation comparisons. Allaart's own Theorem2.1 proof pp36–37 already employs that baseline. These are prior mechanisms; the contribution is the exact scaled threshold using the uniform parity-free expansion and all-policy return defect.

## 2. Dynamic programming and a deterministic terminal baseline

Let Z_l=max{j,M_l}−S_l when starting at deficit j≥0 (S_0=0), so the deficit evolves as reflected random walk: j→max(j−1,0) with prob p, j→j+1 with q. With n steps remaining, the stopping success probability is U_n=P_p(M_n≤1) for deficit 0 or1, zero otherwise. Let V_n(j) be optimal win probability. At j≥2 continuing is optimal because stopping gives zero. At j=0 continuing one step and then stopping has value U_{n−1}≥U_n (the next deficit is 0 or1), so continuation is also optimal. These facts are in Allaart §2. Thus above any terminal horizon, it suffices to consider exercise only at deficit1.

Put v_j(p)=V_3(j). These are polynomials on p≤1/2 near 1/2, from the elementary recursion and p2=p3=1/2, with v_j=0 for j≥5. Specifically v_0=1−p²q, v_1=1−p², v_2=p(1−p²)+qp², v_3=p², v_4=p³. To check: V_1(0)=V_1(1)=1,V_1(2)=p; then V_2(0)=1,V_2(1)=1−p²,V_2(2)=p,V_2(3)=p². For p=1/2 the vector is (7/8,3/4,1/2,1/4,1/8), whose sum is 5/2.

For n≥3 define

    H_n(j)=E_j[v_{Z_{n−3}}(p)],    B_n=U_n−H_n(1).

H is the feasible policy that never stops until 3 steps remain and then uses the optimal final-three policy. It is harmonic backwards for n>3. The deterministic terminal-three policy is directly prior, as credited in §1. Consequently, if B_n<0 for n>3, then continuing dominates immediate stopping at deficit1.

For a converse sufficient condition to stop, let δ=1/2−p>0. Starting at deficit1, the probability of ever returning to deficit1 after taking a step is exactly p+q(p/q)=2p=1−2δ: the first step goes to zero or two; from zero, a down-step eventually takes it to one a.s.; from two, standard biased gambler's ruin gives probability p/q to hit one. Consider an optimal policy after choosing to continue from (n,1), n>3, which exercises only at deficit1 before terminal horizon3. The stopped harmonic baseline H along the trajectory has expectation H_n(1), by bounded optional stopping at a time no later than n−3. If such a policy exercises early, its extra reward over H is exactly B_m at some m∈{4,...,n−1}. If it reaches terminal3 it has extra reward zero, since H_3=V_3. To exercise before terminal it must return to deficit1. Therefore the forced-continuation value W_n satisfies

    W_n ≤ H_n(1)+(1−2δ) max(0,max_{4≤m<n} B_m).              (2)

An empty maximum is zero. In particular

    B_n ≥ (1−2δ) max(0,max_{4≤m<n}B_m)

suffices for stopping to be optimal. This exact return-defect inequality is crucial: merely comparing deterministic wait policy to stopping does not prove optimality. It controls even/odd fluctuations without a monotonicity conjecture.

## 3. Parity-free second-order maximum asymptotics

We prove a uniform elementary estimate. Let l→∞, p=1/2−δ with d=2δ sqrt(l) in a fixed compact real interval (negative d allowed), and let a≥1 be a fixed integer. Put

    g(d)=2φ(d)+2d Φ(d).

Then

    P_p(M_l<a) = a g(d)/sqrt(l) − a² d g(d)/l + O(l^−3/2),   (3)

uniformly over d in that compact, for BOTH parities of l. The second-order coefficient has no parity term.

Here are details. For the lattice s≡l mod2 with s fixed, the binomial local estimate is

    P_p(S_l=s)= (2/sqrt(l))φ(d)−(2d s/l)φ(d)+O(l^−3/2).

And for any fixed integer k,

    F_p(k):=P_p(S_l≤k)=Φ(d)+(L_k/sqrt(l))φ(d)+O(1/l),        (4)

where L_k is one plus largest lattice integer ≤k, i.e. the midpoint continuity correction. Uniform proofs: write z=s/sqrt(l); Stirling for symmetric binomial gives pmf (2/sqrt(l))φ(z)[1+O((1+|z|^4)/l)] for |z|≤l^{1/8}, uniformly. Indeed log-binomial entropy expands −z²/2+O(z^4/l), and Stirling prefactor relative 1+O((1+z²)/l), with errors small in this window. Multiplying by (1−d/sqrt(l))^{(l+s)/2}(1+d/sqrt(l))^{(l−s)/2} changes it by exp[−d²/2−dz+O_D((1+|z|)/l)]. Thus the tilted pmf is (2/sqrt(l))φ(z+d)[1+O_D((1+|z|^4)/l)]; summed absolute error O_D(1/l) by Gaussian moments. Both true tilted law and comparison normal tails beyond window are exponentially small by Hoeffding and Gaussian bound. Midpoint Riemann sum of φ(z+d) through lattice point k has error O_D(1/l) since φ'' absolutely integrable (sum cell midpoint remainders, or integrate over each cell using its integral second derivative). Expansion at bounded endpoint L_k/sqrt(l) proves (4), and expansion of local pmf at fixed s proves first estimate.

Biased reflection identity, with ρ=p/q, is

    P_p(M_l<a)=F_p(a−1)−ρ^a F_p(−a−1)
              =(1−ρ^a)F_p(−a−1)+P_p(−a≤S_l≤a−1).         (5)

Reflection after first hitting a maps paths ending s<a to paths ending 2a−s>a; weighting by p,q gives factor ρ^a times opposite-bias endpoint law, hence F_p(−a−1). This includes all lattice parity/endpoints.

The interval [−a,a−1] contains exactly a lattice sites. Their average sbar is −1 if parity of l equals parity of a, and zero otherwise. In F_p(−a−1), continuity endpoint L is −a−1 in the former case, −a in the latter. Consequently L−sbar=−a identically. Also

    1−ρ^a = 2a d/sqrt(l) − 2a² d²/l + O(l^−3/2).

Use (4) and the local estimates in (5): the leading coefficient is 2a φ(d)+2a dΦ(d)=a g(d). The order l^−1 coefficient is

    −2a² d² Φ(d) + 2a d φ(d)(L−sbar)
      = −2a² d² Φ(d)−2a²dφ(d)=−a² d g(d).

The errors are O(l^−3/2), since the CDF remainder O(1/l) is multiplied by O(1/sqrt(l)). This proves (3), including its exact second-order parity cancellation.

## 4. Reflected endpoint law and the terminal value expansion

For starting deficit zero, Z_l=M_l−S_l is distributed as the running maximum of the reversed negated increments (bias q). Thus its CDF at integer j≥0 equals P_q(M_l<j+1), and (3) with −d applies. For initial deficit one, Z_l=max(1,M_l)−S_l. The CDF differs from deficit-zero by subtracting precisely P_p(M_l=0,S_l=−j). This term is O_D(l^−3/2) for fixed j≥0. Indeed use reflection at level1 in the symmetric path counts: the difference of counts of endpoints −j and j+2 has ratio of binomial coefficients differing by O_j(1/l), times the common weight p^{(l−j)/2}q^{(l+j)/2}. The original endpoint probability is O_D(l^−1/2) by the local estimate, giving the stated bound. If parity incompatible both counts vanish. More explicitly when compatible, symmetric count at j+2 divided by count at j is (l−j)/(l+j+2)=1−O_j(1/l). Thus no order l^−1 initial-deficit correction.

Subtract consecutive CDF values for j=0,...,4 (CDF at −1 is zero). Formula (3) gives, for the actual starting deficit one,

    P_1(Z_l=j) = g(−d)/sqrt(l)+(2j+1)d g(−d)/l+O(l^−3/2).  (6)

Here j=0 follows from CDF alone. Summing against v_j(p) and putting l=n−3,

    H_n(1) = A(p) g(−d_n)/sqrt(n)
               + D(p) d_n g(−d_n)/n + O(n^−3/2),           (7)

where d_n=2δ sqrt(n), A(p)=Σ_{j=0}^4 v_j(p), D(p)=Σ_{j=0}^4(2j+1)v_j(p). Replacing l=n−3 by n changes the leading term by O(n^−3/2) and the second by smaller order, uniformly for d_n bounded, using smooth g and d_l−d_n=O_D(1/n). At p=.5, A(.5)=5/2 and D(.5)=(7+18+20+14+9)/8=17/2. The stopping term (3) with a=2 is

    U_n = 2g(d_n)/sqrt(n) −4 d_n g(d_n)/n + O(n^−3/2).      (8)

We need no explicit derivative of A, only its polynomial smoothness from below p=.5.

## 5. Smooth scaled gap and threshold comparison

For t=nδ² bounded in a compact subset of (0,∞) and δ→0+, combine (7)–(8), expand A(.5−δ)=5/2−δ A'(.5)+O(δ²) and D(.5−δ)=D(.5)+O(δ). This gives

    B_n = δ b(t)+δ² b_1(t)+O(δ³),                           (9)

uniformly such t, where

    b(t)=[2g(d)−(5/2)g(−d)]/sqrt(t),
    b_1(t)= A'(.5) g(−d)/sqrt(t)
                −[4d g(d)+D(.5)d g(−d)]/t,   d=2sqrt(t).

The functions smooth on (0,∞), including b_1, and the second-order expansion is common to even and odd n. Simplify

    b(t)=2[5−Φ(d)−φ(d)/d].

As d increases from zero to infinity, b grows strictly from −∞ to 8, since the derivative of the bracket with respect to d is φ(d)/d²>0. Its unique positive zero t_*=d_*²/4 gives exactly (1).

Fix c>0 and set δ=c/sqrt(n), so t=c². If c<c_*, then b(t)<0, hence B_n<0 for large n by (9). Thus continuing is strictly better than stopping at p=.5−c/sqrt(n), and p>p_n by Allaart Proposition2.1. It follows that liminf sqrt(n)(.5−p_n)≥c_*.

For c>c_*, fix t=c² so B_n=δ b(t)+O(δ²)>0. We claim

    max(0,max_{4≤m<n} B_m) ≤ B_n+O(δ³).                    (10)

All B_m here are computed at the SAME p=.5−δ, not individually moving bias. First choose η∈(0,t_*) sufficiently small. For all large m with mδ²≤η, d_m≤2sqrt(η), leading coefficient 2g(d_m)−(5/2)g(−d_m) is uniformly strictly negative. By (7)–(8) the O(1/m) remainder is uniform in these d_m and δ, including A(p)−5/2=O(δ)=O(1/sqrt(m)); hence B_m<0 for all sufficiently large m in this range. For the finitely many smaller m≥4, at p=.5 the terminal-three policy is optimal because Allaart Lemma2.1 gives p_m<.5, so exercise strictly suboptimal at every horizon≥4 (and state0/≥2 always permits continuing). Backward induction gives H_m(1)=W_m>U_m, hence B_m<0 at p=.5. Continuity gives B_m<0 for all sufficiently small δ, uniformly over this finite list. Thus no positive gap originates in mδ²≤η.

For η≤mδ²≤t, let σ=mδ². On [η,t], b'(σ)>0 with strictly positive minimum, and b_1' bounded. Therefore for sufficiently small δ the function σ↦δ b(σ)+δ² b_1(σ) is strictly increasing on this compact interval. The two uniform O(δ³) remainders in (9) show B_m≤B_n+O(δ³), uniformly all such m. This proves (10). Notice why just first-order error O(δ²) would not suffice: the return defect in (2) is of order δ².

Finally applying (2) and (10),

    W_n−U_n ≤ (1−2δ)(B_n+O(δ³))−B_n
              = −2δ B_n+O(δ³)
              = −2δ² b(t)+O(δ³)<0

for sufficiently large n. Hence stopping strictly optimal at p=.5−c/sqrt(n), so p≤p_n. This gives limsup sqrt(n)(.5−p_n)≤c_*. Both sides yield the announced exact first-order rate. The two inequalities hold for the full sequence, with no need to establish monotonicity of p_{2m}.

## 6. Scope and prior

The source's fixed-bias convergence theorem is due to Islas and not newly claimed. The exact scaled threshold is obtained by feasible terminal-three baseline, a return-defect bound on ALL rival early stopping policies, and parity-free second-order lattice reflection. Numerical backward induction is not used as proof, and the root equation has unique solution by the strict derivative. Separate Conj2.2 is not asserted. No theorem for general increments or larger allowed distance from maximum. Direct priority search provisional and external peer review pending.
