# All finite negative-type microscopic weightings: exact existence, limit and pole order

**Source-version correction.** The current [Roff–Willerton arXiv:2607.05349v2](https://arxiv.org/html/2607.05349v2), Remark 3.3 (former v1 Conjecture 3.3), explicitly credits Kenta Kitamura's ten-point ChatGPT-assisted counterexample with finite nonzero concentration and the one-point property but no microscopic weighting, referencing Formal Conjectures. V1's derivative-converse Remark 3.4 is not retained under that numbering in v2. Accordingly the unrestricted conjecture is not open, and the analysis here refers to the historical v1 wording and the **restricted finite negative-type** theorem, with general counterexamples already prior.

Two independent internal mathematical audits passed after correction of the literal derivative converse. External review and priority remain provisional. Same-program companion to [Small-Scale-Magnitude.md](Small-Scale-Magnitude.md). Source E. Roff and S. Willerton, *The microscopic weighting on a metric space*, arXiv:2607.05349v1 (July 2026), https://arxiv.org/html/2607.05349v1, Conjecture3.3 lines305–309 explicitly asks whether a finite metric space has finite microscopic weighting iff its distance matrix has finite concentration; Remark3.4 lines310–312 asks if one-point property or finite derivative conversely ensures existence. Their Theorem4.11 proves strict negative type special case and explicit D^{-1} formula; Theorem3.8 invertible D case prior. Pendyala *Thirteen Results in Magnitude Theory*, arXiv:2610.13958v1, https://arxiv.org/html/2610.13958v1, Thms3.3–3.4 refutes both unrestricted conjecture and one-point converse with finite spaces containing branch P whose magnitude tends 0 (their Eq18), so those are NOT negative-type metric spaces by inclusion monotonicity and singleton magnitude1. Pendyala Thm3.1 first-order maximal energy prior; no new derivative claim.

The present theorem proves source Conjecture3.3 and the one-point converse affirmatively throughout the finite negative-type class, and disproves the literal derivative-limit converse even within negative type, including singular D and all affine degeneracies, and computes exact pole order and leading divergent weight vector whenever microscopic limit fails. No new claim unrestricted conjecture (already negatively resolved); no claim for all compact infinite spaces or signed indefinite metric. Mandatory prior clarifications: Nickolas–Wolf, Theorem 4.8, finite maximal energy iff spherical Schoenberg realization, and Pendyala Thm3.1 implies finite energy => one-point property, so neither direction newly credited here. The source's own Example3.6 P_C=P(2,4/3), explicitly negative type later in paper, already has finite small-scale limit >1 and no microscopic weighting; a finite limit of the meromorphic quotient forces analytic extension and finite ordinary derivative. Therefore the literal derivative-converse disproof is prior-derived, not claimed as first even inside negative type. Distinct new reverse implication one-point⇒finite concentration, restricted Conj3.3 proof and exact pole/weight formula. Gaussian/Schoenberg and flat-limit kernel literature Barthelmé–Usevich 1910.14067 and DOI10.1137/24M1677460 credited as prior, as in parent. Direct current repo prior Meckes first-variation packet distinct. Conventional source exact formula search and specialty direct review pending; no first claim or external acceptance.

Their revised Theorem 3.7 also gives a stronger positive existence criterion and a formula when concentration is nonzero and the compressed Hadamard square of the distance matrix is invertible on its kernel; this theorem and its overlapping cases are prior. The polynomial-grade argument here treats all finite negative-type spaces, including higher grade degeneracies, rather than claiming the generic or strictly negative-type cases as new.

## 1. Theorem and source concepts
Let X={1,...,n} be finite negative-type metric, D distance matrix, Z_t=(e^{-td(i,j)}), w(t)=Z_t^{-1}1. Microscopic weighting means finite componentwise limit of w(t) as t↓0. Source defines finite concentration iff a mass-one gauging g exists satisfying Dg=c·1, c any finite real. For a negative-type metric X choose Schoenberg squared-distance realization x_i∈R^r affinely spanning. Use parent's notation V_k evaluation span polynomials degree≤k, H_k=V_k∩V_{k−1}^⊥, P_k, K minimal full interpolation degree, G_k=((x_i·x_j)^k), G_0=11^T, q=(||x_i||²). For each nonempty H_k define
 m_k=min{m≥0:P_k q^{⊙m}≠0}, with m_k=∞ if none.
Define p=max(0,max_{k:H_k≠0,m_k<∞}(k−m_k)). Then p is exact common maximum pole order of the entries of w(t) at t=0. In particular
  0≤p≤floor(K/2),
and if p>0 at least one coordinate diverges like a nonzero constant times t^{-p}. Define the invertible linear operator
  A_0 = Σ_{k=0}^K (2^k/k!) P_k G_k
(rows projected, not columns).
For p as above, define b∈R^n by orthogonal components
  P_k b = P_k q^{⊙(k−p)}/(k−p)!  if k≥p,
          0                     if k<p.
Then
  lim_{t↓0} t^p w(t)=A_0^{-1} b ≠0.                            (1)
When p=0 the limit is the microscopic weighting; else formula is exact leading residue. Moreover t^p w(t) extends analytically around zero and equals A_0^{-1} b+O_X(t). This entirely determines pole order without symbolic series cancellation of an ill-conditioned inverse. Formula invariant as geometric output under translating/rotating realization.

Equivalent:
 (a) microscopic weighting exists;
 (b) one-point property lim_{t↓0}|tX|=1;
 (c) finite concentration of D in Roff–Willerton sense;
 (d) finite signed maximal energy;
 (e) Schoenberg realization cospherical;
 (f) q∈V_1;
 (g) p=0.
Thus full restricted affirmative Conjecture3.3 and the one-point converse in Remark3.4, but its literal ordinary derivative-limit converse is FALSE even in finite negative type. When n=1 trivial. For n≥2 cospherical, center affine span and radius R>0, concentration exactly 2R². Choosing coordinates centered at that sphere, q constant and b=1, microscopic vector uniquely solves
  Σ w_i=1,  P_k G_k w=0 for all 1≤k≤K.                         (2)
When H_1 spans all mass-zero, this reduces to prior strict-type formula. For noncospherical X, p≥1; all entries may not diverge but maximal pole exactly (1), and sum remains finite by parent's theorem, giving exact cancellations. The ordinary derivative limit lim_{t↓0} μ'_X(t) is finite for EVERY finite negative-type metric by analytic extension to its actual finite limit L, even noncospherical. The right difference quotient relative assigned μ(0)=1 instead diverges to +∞ when L>1, consistent with Pendyala's maximal energy formula. These are distinct statements.

## 2. Left-scaled polynomial filtration proof
By parent Gaussian factorization, Z_t=A_t E_t A_t where A_t=diag(e^{-tq_i}), E_t=Σ_{l≥0} (2t)^l/l! G_l, and y_t=(e^{tq_i}). Thus
  w(t)=A_t^{-1} E_t^{-1} y_t.
Let L_t=Σ t^{-k} P_k (invertible for t>0). Then
  w(t)=A_t^{-1}(L_t E_t)^{-1}(L_t y_t).
For row k and column j, P_k G_l P_j=0 for l<max(k,j), from homogeneous evaluation ranges and symmetry. Consequently block of L_t E_t is
  Σ_{l≥max(k,j)} (2^l/l!) t^{l−k} P_k G_l P_j,
nonnegative integer powers. Series absolutely convergent near zero, limit zero if j>k, else (2^k/k!) P_k G_k P_j. Summing over row k gives A_0 exactly. It is block lower triangular in graded decomposition H_0⊕...⊕H_K. Diagonal blocks (2^k/k!)T_k SPD on nonzero H_k, proved in parent by tensor Gram and annihilation of lower degree. Hence A_0 invertible despite not necessarily symmetric. L_t E_t extends analytically near zero and so does its inverse; E_t itself is singular at zero except singleton, which is why this left scaling is useful. A_t^{-1} analytic with A_0^{diag}=I; no hidden singular factor.

For every grade k,
  P_k L_t y_t = Σ_{m≥0} t^{m−k} P_k q^{⊙m}/m!.
Since q^{⊙m} has degree 2m, projections vanish if 2m<k; m_k≥ceil(k/2), and k−m_k≤floor(k/2). This proves bound p. If p=0, RHS finite analytically; k=0 term b_0=1 means nonzero. If p>0, t^p L_ty_t analytic with leading constant b (all k as in theorem); at least one block realizes maximum k−m_k=p, so b≠0. The inverse analytic invertible at zero preserves exact maximal pole order; t^p w(t) tends to A_0^{-1} b≠0. Both direction necessity and sufficiency, even with arbitrary multigrade leading cancellation, follow from invertibility. Equation(1). When p>0, sum of residue components is zero because magnitude limit finite from parent, or grade0 row of A_0 and P_0 b=0. The formula gives finite rational computation from D by parent's Gram anchor and rational projection operations, requiring only m≤k and finite n² matrices. Full m_k beyond k unnecessary for nonpositive order: compute p by detecting any nonzero P_k q^m for m<k, and compute b from m=k−p. If no poles, p=0 and formula always defined.

## 3. Equivalence to one-point, concentration and source corollaries
If q∈V_1, then q is evaluation of affine polynomial, q^{⊙m} degree≤m, so for m<k all P_k q^m vanish. Thus p=0, finite microscopic weights. Conversely if q∉V_1 then q∈V_2 but P_2q≠0. Thus m_2=1 (constant projection zero), and p≥1; no microscopic weights. Hence (a)⇔(f)⇔(g), and parent's nonnegative even-grade magnitude formula gives (b)⇔(f). Parent geometric identity gives (d)⇔(e)⇔(f).

For concentration equivalence, let q be affine and shift to actual sphere center c inside affine span. Any mass-one g with Σ g_i x_i=c exists by affine spanning; then
  (Dg)_i=||x_i||²+Σg_j||x_j||²−2 x_i·c=2R²
after sphere identity; explicit gauging, finite concentration. Conversely, if a mass-one g solves Dg=c0·1, negative type implies for any mass-one w, z=w−g mass zero,
  w^T D w = g^T D g+2 z^T Dg+z^T Dz ≤ c0,
so maximal energy finite. This establishes (c)⇔(d), c0=max energy=2R². Singleton gives c0=0. Prior RW theorem source finite microscopic weighting implies derivative μ'_X(0)=con(D); Pendyala's prior first derivative theorem also gives same. Conversely the finite right difference quotient relative assigned μ(0)=1 implies L=1, otherwise this quotient diverges to +∞. However RW Remark3.4 literally asks whether lim_{t↓0} μ'_X(t)≠∞ implies microscopic weights. This is FALSE even in negative type: the parent proves μ_X(t)=L+O_X(t) with analytic extension to L for every such X, so the ordinary derivative has a finite limit, yet the five-point nonspherical example L=35/34 has no microscopic weighting. This distinction was independently caught by Hypercube cold review and is essential. Pendyala defines extended derivative via the quotient relative assigned μ(0)=1; that definition is not the literal limit of derivatives in RW.

After shifting realization to sphere center, q_i=R² constant. For k≥1 all projective components P_k y_t=0 exactly, while grade0 tends 1, so b=1. Equation A_0 w=1 splits into grade0 Σ w_i=1, and other independent projected homogeneous moment equations (2), whose unique solution exists by triangular invertibility. For strict negative type r=n−1, K=1, H_1=1^⊥, equations mean total mass1 and first moment zero in centered coordinates, so D w=2R²·1 and D invertible (source prior), recovering sole gauging. For singular spherical X, (2) selects exact unique microscopic gauging among possibly many distance-matrix gaugings; no arbitrary minimum-norm assertion. The kernel flat-limit method handles all these additional higher-degree choices.

## 4. Example and scope
Parent five-point negative-type noncospherical example has two equilateral blocks of sizes2,3 with distances1 within each and7/12 between. Gram rank r=3 (CND mass-zero has exactly one null direction, using block constant equality), so K≤n−r=2; q nonaffine, hence p=1 exactly and divergent weights cancel while finite limit 35/34. Existing Roff–Yoshinaga Example3.4 five-point non-one-point and Willerton six-point prior credited, no first min-size claim. Spherical square with squared Euclidean vertex distances has r=2,K=2 and p=0 despite non-strict type; symmetry gives microscopic weights 1/4 each. This illustrates singular-but-finite scope beyond strict-only theorem. No new example priority asserted.

The affirmative restricted assertions do not contradict Pendyala's explicit unrestricted Conj3.3/Remark3.4 counterexamples, which are not negative type because both contain an isometric P branch with small-scale magnitude tending zero (impossible by singleton monotonicity). Distinct complete finite negative-type classification and exact pole law. No all-compact extension, no general indefinite metric classification, no new first overall named conjecture resolve. No public edits.
