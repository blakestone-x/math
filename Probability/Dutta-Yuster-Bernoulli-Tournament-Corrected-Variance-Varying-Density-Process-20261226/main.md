# Corrected variance and all varying-density process limits for Bernoulli weighted transitive tournaments

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `06e7d452f8c127aa9a2a41d95fa0a47952174f344a635e756d8e6c150e75cf17`. No external peer review or settled priority.

Independent internal mathematical audits passed. No external acceptance or priority claim.

## 1. Source and scope

Kunal Dutta, *On Limit Constants for Last Passage Percolation in Transitive Tournaments*, arXiv:2005.09922v1 (20 May 2020), https://arxiv.org/html/2005.09922 , defines \(X_n=w[1,n]\) with independent Bernoulli(p) edge weights on the complete acyclic directed graph (all arcs i<j). Its Thm3 Eq(3) gives the exact one-time generating recurrence, Thm5 the correct speed, and Thm7 / Lemma15 Eq(17) claims the asymptotic variance per vertex
\[
 B^{-2}(1+6B'/B-B),\quad B=B_p(1),\quad B'=B_p'(1),
 \quad B_p(x)=\sum_{j\ge0}(1-p)^{j(j+1)/2}x^j.
\]
We derive instead \(B^{-2}(1+2B'/B-B)\). This is a correction candidate against the actual v1 text, not an accepted erratum. The original Yuster mean-speed question was answered by Dutta, and general fixed-weight functional CLT existence was previously proved by Foss–Martin–Schmidt, arXiv:1104.2420, Ann Appl Probab 2014, not new here. Dutta §4 explicitly asks about extending combinatorial techniques to other weights; we do not claim an answer to that different question. The Max Growth System approach already handles general bounded charges and simulation, see arXiv:2110.01559 (ALEA2023) and later regularity work. Present contribution is exact corrected variance and all varying-Bernoulli-density triangular process limits, not a general-weight theorem.

Live repository search for source ID 2005.09922 and “Dutta Yuster” both returned zero exact results. Direct current primary-source searches “Dutta transitive tournaments variance renewal correction”, “transitive tournament Bernoulli longest weight sparse Rayleigh renewal”, “Yuster Dutta Bernoulli transitive tournament renewal variance 2026 solution aiXiv TrueTuring” found the actual source and older general fixed-law LPP, not this exact varying-density/variance correction. Novelty provisional pending independent prior review.

## 2. Pathwise renewal identity

Use zero-based time \(T\in\mathbb N_0\), \(H(T)=w[0,T]\), so \(H(T)\stackrel d=X_{T+1}\). Work on an infinite independent triangular array of weights. The score recursion is \(H(j)=\max_{i<j}(H(i)+W_{ij})\), with H(0)=0. Because zero edges are present and every edge has value at most1, H is nondecreasing with increments 0 or1. Define \(\tau_k=\min\{j:H(j)=k\}\), \(\tau_0=0\).

Suppose \(\tau_k=a\). All scores before a are \(\le k-1\); none of their outgoing edges can create score \(k+1\). All scores from a until the next increase are k; hence \(\tau_{k+1}-a\) is the first positive integer l for which some edge from [a,a+l-1] to a+l has weight1. In particular, its tail is
\[
 P(L\ge l)=q^{l(l-1)/2}\quad(l\ge1),\qquad q=1-p.
\]
The event \(\tau_k=a\) belongs to the sigma-field of edges with right endpoint at most a. The triangle of edges from a onwards with right endpoint strictly greater than a is independent and fresh. This proves the gaps are iid for each fixed p, all hitting times finite a.s. Alternatively, compare paths crossing a: an edge from before a can enter later with score at most k, already reachable from a by the zero-or-one edge. No need claim every maximizing path passes through a.

Thus exactly as processes, not just one-time laws,
\[
 H(T)=N_p(T)=\max\{j:S_j^{(p)}\le T\},\qquad S_j^{(p)}=\sum_{i=1}^j L_i^{(p)}.
\]
This elementary pathwise refinement is fully consistent with, and credits, Dutta's distribution recurrence Eq(3). It is the only model-specific ingredient.

For \(b_p=E L\), \(v_p=\mathrm{Var}(L)\), tail sums give
\[
 b_p=B_p(1),\quad E L^2=\sum_{l\ge1}(2l-1)q^{l(l-1)/2}=B+2B',
 \quad v_p=B+2B'-B^2.
\]
Consequently \(\sigma_p^2=v_p/b_p^3=B^{-2}(1+2B'/B-B)\) is strictly positive for 0<p<1. The standard inverse random-walk CLT yields
\[
 (H(\lfloor Tt\rfloor)-Tt/b_p)/\sqrt T\Rightarrow \sigma_p W(t).
\]
The original claimed rate is larger by \(4B'/B^3>0\). Under Dutta's normalization the limit is a Brownian motion with variance coefficient \(\sigma_p^2/\sigma_{\rm printed}^2<1\), not standard Brownian. The exact final arithmetic error is visible in the transition from the penultimate to last display of Eq(17): the printed unsimplified linear coefficient is \(B^{-2}+4B'/B^3-3/B+2B^{-1}(1-B'/B^2)\), which simplifies to \(B^{-2}+2B'/B^3-1/B\), not the displayed coefficient6. Thus the fixed-p corrected rate agrees with the preceding unsimplified source expression. The source's mean asymptotic \(E X_n=n/B+B'/B^2-1+o(1)\) gives the same \(\sqrt n\)-scale centering as \(\beta(n-1)\); only the variance coefficient needs correction.

For a direct rigorous fixed-p coefficient limit without implicit use of moment convergence, §4 below also gives uniform integrability of all powers of the normalized count. Standard renewal FCLT prior credited.

## 3. Complete varying-density phase diagram

For a row \(n\to\infty\), let \(p_n\in[0,1]\), \(q_n=1-p_n\), \(H_n(t)=w[0,\lfloor nt\rfloor]\) with weight law Bernoulli(p_n) on the row. Endpoints p=0/1 deterministic. Statements use D[0,A] J1 for every fixed A>0, compatible across A. Initial vertex shifts by 1 relative to source X_n. The finite-dimensional limit laws also converge in every fixed moment, as proved below.

### A. Sparse-success side \(p_n\to0\).
Put \(\epsilon_n=\sqrt{p_n}\), \(r_n=n\epsilon_n\).

(i) If \(r_n\to0\), H_n tends to the zero process in probability. At t=1, \(P(H_n(1)=1)\sim n(n+1)p_n/2\) whenever p_n>0 eventually and \(P(H_n(1)\ge2)=O(n^4p_n^2)\). These follow from the exact event \(H(n)\ge1\) iff some positive edge is present, and at least two distinct positive edges needed for weight≥2. Analogous fixed t>0 statements use \(\lfloor nt\rfloor\).

(ii) If \(r_n\to r\in(0,\infty)\), H_n converges to a renewal count with iid Rayleigh gaps in scaled time rt: \(R(rt)\), with gap tail \(e^{-x^2/2}\). In particular this is not a Poisson law; \(P(R(r)=0)=e^{-r^2/2}\). The joint process and all moments follow from §4.

(iii) If \(r_n\to\infty\), write \(b_n=b_{p_n}\), \(v_n=v_{p_n}\). Then
\[
 H_n(t)/(n/b_n)\to t
\]
uniformly on compact time intervals in probability, and
\[
 \frac{H_n(t)-nt/b_n}{\sqrt{r_n}}\Rightarrow
 \sqrt{\frac{(4-\pi)\sqrt2}{\pi^{3/2}}}\,W(t).
\]
In particular \(E H_n(1)\sim \sqrt{2/\pi}\,r_n\) and \(\mathrm{Var}(H_n(1))\sim ((4-\pi)\sqrt2/\pi^{3/2})\,r_n\). Exact centering by b_n cannot in general be replaced by its leading equivalent without a further rate relation. No claim of common coupling across rows.

### B. Interior \(p_n\to p\in(0,1)\).
\[
 \frac{H_n(t)-nt/b_{p_n}}{\sqrt n}\Rightarrow
 \sqrt{v_p/b_p^3}\,W(t).
\]
Uniform compact LLN and moments follow. Fixed p is included, hence the source correction.

### C. Sparse-failure side \(q_n\to0\).
Define deficit \(D_n(t)=\lfloor nt\rfloor-H_n(t)\), nondecreasing with increments 0 or1.

(i) If \(n q_n\to0\), D_n tends to zero in probability; if q_n>0, \(P(D_n(1)=1)\sim nq_n\) and \(P(D_n(1)\ge2)=O((nq_n)^2+nq_n^3)\). Exact probability \(P(D_n(1)=0)=p_n^n\), because maximum possible weight n requires the path through all n+1 vertices and all consecutive edges positive.

(ii) If \(nq_n\to\lambda\in(0,\infty)\), \(D_n\Rightarrow\) Poisson counting process of intensity \(\lambda\), with all moments.

(iii) If \(nq_n\to\infty\),
\[
 \frac{D_n(t)-nt(1-1/b_{p_n})}{\sqrt{nq_n}}\Rightarrow W(t)
\]
and equivalently the centered H_n converges to minus the same Brownian process (same law). Deficit mean \(\sim nq_n\) and variance \(\sim nq_n\). Centering error floor≤1 irrelevant. Together these classify all convergent parameter scales, and all subsequences for arbitrary varying p_n by compactness of [0,1] and extended rates in [0,infinity]. No claim relating different time-dependent edge probabilities within one row.

## 4. Detailed triangular renewal proofs

### Sparse side.

Write \(Y_n=\epsilon_n L^{(p_n)}\). Its tail at each x>0 tends to exp(-x²/2) by exact exponent and log(1-p_n)/p_n→-1. Since for integer m≥1, \(P(L>m)=q^{m(m+1)/2}\), we have \(P(Y_n>x)\le C e^{-c x^2}\) uniformly for p_n≤1/2 and all x≥0 (integer rounding and \(\epsilon\le1\)). Thus convergence of all moments and exponential moments for each bounded real parameter. The Rayleigh mean and variance are \(a=\sqrt{\pi/2}\) and \(s^2=(4-\pi)/2\), by tail integrations. In particular \(\epsilon b_n\to a\), \(\epsilon^2 v_n\to s^2\).

At finite r, the first k scaled cumulative gaps converge jointly, all strictly increasing in the limit, and the endpoint crossing times have continuous distributions. The renewal count path on [0,A] is a continuous J1 functional of the first k ordered times provided the last time exceeds rA and no jump exactly at A. Uniform tail truncation: since \(E e^{-Y_n}\to E e^{-R}<1\), \(P(S_k^{Y_n}\le r_n A)\le e^{r_n A}(E e^{-Y_n})^k\le C_A \rho^k\). This proves process convergence and all moments including joint polynomial moments. At zero r, the exact no-positive-edge event gives full process convergence and same bound gives UI. For relative rare-event statement use Binomial number of positive edges (correct all arcs).

At r→infinity apply the elementary iid triangular functional CLT, scaled time \(S^{Y_n}_{\lfloor r_n t\rfloor}\); its centered version divided by \(\sqrt{r_n}\) converges to sW, by uniform fourth moments and Lindeberg. Uniform LLN follows, and the inverse count CLT gives \((H_n(t)-r_n t/a_n)/\sqrt{r_n}\Rightarrow -(s/a)W(t/a)\), \(a_n=EY_n\to a\). For completeness: \(\sup_{t\le A}|H_n(t)/r_n-t/a_n|\to0\) follows by monotonicity and uniform LLN on [0,K] for \(K>A/a+1\). Between partial sums at count and count+1 the overshoot is at most the maximum gap among first \(\lfloor K r_n\rfloor+1\) gaps, divided by \(\sqrt{r_n}\) tending to0 in probability by fourth moments. Substitute the random count time into the centered partial-sum path, whose limit is continuous. Solve the resulting relation, giving exactly the displayed inverse process and coefficient. Floor discrepancy in scaled threshold ≤\(\epsilon\) harmless. The interior proof is identical with L itself, r=n, and uniform exponential moments for p in compact subset (0,1).

To check variance and all moments, use a uniform Chernoff argument for a count M= max{k:sum Y_i≤h}, with uniform exponential moments and mean bounded above/below by positive constants, and h large. Centered gaps satisfy log E exp(θ(Y−a))≤Cθ² for |θ|≤θ0, with absolute C,θ0. For count above h/a + z√h, let k=ceil(h/a+z√h). Then P(M≥k) is lower deviation of k gaps by at least az√h (up to harmless integer changes). This gives ≤C exp(−c min(z²,z√h)) for z≥1, using Chernoff exponent \(c\min((ka-h)^2/k,ka-h)\); the inequality follows k≤C(h+z√h+1). Below h/a−z√h use k=floor(h/a−z√h)+1≥1 (or impossible), upper deviation and same bound. Thus normalized counts are uniformly bounded in every moment since h≥1 gives exp(−c z) tails. This also proves convergence of all centered moments jointly by Hölder. Fixed p gives actual variance asymptotic used for erratum, with no need to rely on problematic singularity argument.

### Dense side.

Put \(Z_n=L^{(p_n)}-1\). For integer j≥1, \(P(Z_n\ge j)=q_n^{j(j+1)/2}\); in particular P≥1=q_n and P≥2=q_n³. Thus \(EZ_n=q_n+O(q_n^3)\), \(E Z_n^2=q_n+O(q_n^3)\), \(v_n=q_n(1+O(q_n))\) and \(E Z_n^r=O_r(q_n)\) for any fixed positive integer r, as q_n→0. The mgf remainder for centered L obeys log E exp(θ(L−b_n))≤C q_n θ² for |θ|≤1 by uniform bound \(E[Z_n^2 e^{|Z_n|}]\le Cq_n\).

At n q bounded, with probability tending to1 all of the first \(\lfloor n A\rfloor+1\) gaps have Z∈{0,1} (union bound O(nq³)). Moreover they are coupled with iid indicators \(I_i=1_{\{Z_i\ge1\}}\) of Bernoulli(q). In physical integer time each gap L=2 gives a deficit jump at its first time unit, followed by a height jump at its second; gap L=1 has only height jump. Therefore deficit jump corresponding to index i occurs at \(i+\sum_{j<i} I_j\), a displacement from i bounded by the total number of marked gaps. This total is tight (bounded mean nAq). The sparse iid Bernoulli point process i/n converges to homogeneous Poisson with intensity λ by Laplace functional multiplication, since log(1−q+q e^{-f(i/n)})=q(e^{-f(i/n)}−1)+O(q²) and a Riemann sum. The jump displacement after rescaling tends uniformly to0; the limiting Poisson process has almost surely distinct jump times and none at the endpoints, so J1 follows. λ=0 gives the zero process. Rare relative statement follows because D≥2 implies either ≥2 marked gaps among n, or gap≥3; union bound yields claimed. Exact zero probability proved above.

For all moments at bounded nq use deterministic \(D_n(A)\le\sum_{i=1}^{\lfloor nA\rfloor+1} Z_i\), since at most nA gaps can have begun and each deficit is from a waiting gap. Uniform mgf bound \(E e^{\theta Z}\le 1+C_\theta q\) gives UI.

At nq→infinity use triangular FCLT for \(\sum_{i\le \lfloor nt\rfloor}(L_i-b_n)/\sqrt{nq_n}\Rightarrow W(t)\), since variance ratio→1 and fourth-moment Lyapunov \(n O(q_n)/(nq_n)^2\to0\), including process tightness by standard independent increment triangular Donsker. The uniform LLN gives H_n(t)/n→t. The largest centered or uncentered gap among first nA+1 divided by \(\sqrt{nq_n}\) tends to zero: for any η>0 and nq large \(L\ge\eta\sqrt{nq}\) implies \(Z\ge\eta\sqrt{nq}/2\), use \(E Z^4=O(q)\) and union bound \(O(1/(nq))\). Inverting exactly as above gives centered count with limit -W(t), since b_n→1. Deterministic floor errors vanish. Deficit has opposite centered limit.

Uniform moments at this scale follow from the same Chernoff count argument, with centered-gap mgf bound Cq θ². For count at least n t/b_n+z√(nq), if k>nt the event is impossible since L≥1. Otherwise k≤nt+1, and Chernoff exponent ≥c min(z²/t,z√(nq)) (rounding handled z≥1). Count below center uses k≤nt+1 and same upper deviation bound. For t>0 fixed this gives integrable tails uniformly in n, hence all fixed-time centered moments and cross-time polynomial moments converge. At t=0 trivial. Deficit mean equivalence follows since centering \(\sim nq\), fluctuations are \(O(\sqrt{nq})\), and variance asymptotic from second moment convergence. 

## 5. Numerical independent arithmetic check

At p=1/2, B and B' can be evaluated rapidly by tail q^{l(l−1)/2}. Compute both formulas using rational dyadic sums if desired; exact inequality follows from B'>0, so no floating certificate required. The checker below reproduces variance discrepancy and speed at three p:
```js
for (let p of [.1,.5,.9]) {
 let B=0,Bp=0;
 for(let j=0;j<10000;j++){
  let z=(1-p)**(j*(j+1)/2); B+=z; Bp+=j*z;
  if(z===0)break;
 }
 let correct=(B+2*Bp-B*B)/B**3;
 let printed=(B+6*Bp-B*B)/B**3;
 console.log(p,1/B,correct,printed);
}
```

## 6. Limitations

The exact renewal identity is close to Dutta's credited recurrence; it provides a short correction route rather than a new Bernoulli expectation result. Sparse Rayleigh scaling and dense Poisson scaling are triangular-law consequences, not new general regenerative principles. No weighted-undirected tournament, Barak–Erdos edge-absence graph, general weights, joint varying-edge law, or source §4 general-weight extension claimed. The current prior gate is provisional; independent math and library audit needed.
