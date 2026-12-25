# Sharp logarithmic asymptotics of powered Catalan numbers: effective Bell parameter e and maximum-label law

Reviewed mathematical manuscript, December 25, 2026; two independent internal mathematical audits passed. This gives the logarithmic asymptotics through error o(n/log n) for powered Catalan numbers A113227, solving that precision of the open asymptotic problem posed by Sergi Elizalde (2006, §7). It does not claim a multiplicative equivalent with ratio tending to one, nor the already-known exact enumeration/bijections. A maximum-label large deviation law is an additional consequence of the same proof, not a separate named resolution.

## 1. Statement and source

For n≥0 write p_n for OEIS A113227, the powered Catalan numbers, with p_0=p_1=1; initial sequence 1,1,2,6,23,105,549,... . They count length-n permutations avoiding the vincular pattern 1–23–4, and also the inversion sequences avoiding 110. Recent Beaton–Britt arXiv:2612.16039v2 Theorem1.5 identifies 23–1–4 avoiders with Callan's increasing ordered trees having increasing leaves, giving that same enumeration too (prior). Thus our result applies simultaneously to these classes.

The explicit source open problem is Sergi Elizalde, *Asymptotic enumeration of permutations avoiding generalized patterns*, Advances in Applied Mathematics 36 (2006),138–155, primary author copy https://math.dartmouth.edu/~sergi/papers/pp05_aam_elizalde.pdf, §7 first paragraph (physical PDF p12). Proposition6.1 gives lower EGF bound (1/2)∫_0^z exp(2e^y−2)dy−z/2 and upper C_exp(e^z−1), where C_exp is Catalan EGF; Corollary6.2 gives (p_n/n!)^(1/n)→0. They are prior, and imply coarse Bell-scale growth (lower and upper correspond roughly to Bell parameters 2 and 4). §7 leaves precise asymptotics open. We determine the effective parameter exactly, in a strong logarithmic sense.

Let W(x)>0 solve W exp W=x, let B_n be the ordinary Bell numbers, and all logs natural.

**Theorem 1.** As n→∞,

  log p_n = n W(n/e) + n/W(n/e) + o(n/log n).             (1)

Equivalently, with f_n(x)=n log x−x log x+2x for x>0,

  log p_n = max_(1≤x≤n) f_n(x) + o(n/log n).              (2)

In particular,

  log p_n = n log n − n loglog n − n
             + (n/log n)(loglog n+2) + o(n/log n),

  log(p_n/B_n) ∼ n/log n,                                (3)

  (p_n/n!)^(1/n) ∼ 1/log n.

More generally p_n has log-equivalence to the positive Bell polynomial B_n(e)=Σ_k S(n,k)e^k, meaning log p_n−log B_n(e)=o(n/log n). This is an exponential-order comparison at a scale strictly smaller than n; it is not p_n∼B_n(e). It refines the earlier coarse upper/lower bounds; no full multiplicative equivalent is claimed.

The proof is through the previously known succession rule, not a new bijection. Beaton, Bouvel, Guerrini and Rinaldi, *Enumerating five families of pattern-avoiding inversion sequences; and introducing the powered Catalan numbers*, TCS777 (2019),69–92, arXiv:1808.04114v2 https://arxiv.org/html/1808.04114v2 , §6 Proposition19 (rule displayed and proved), §7.1 and Eq(3), credits Callan and Corteel–Martinez–Savage–Weselcouch. Their pCat growth tree begins with one object carrying label 1 at level 1. A label i has j children carrying label j for every 1≤j≤i, and one child carrying label i+1. Therefore p_n is the sum of weights of all state paths of length n−1 starting at label 1, each increment +1 given weight 1 and each transition i→j≤i given weight j. Weight is product of multiplicities (distinct children). All levels and coefficients are exact. We use this rule alone.

For a uniform object of this growth tree at level n (equivalently a path sampled with probability proportional to its weight), let H_n be the maximum label encountered anywhere along its history (NOT necessarily its final label nor maximum value of a permutation). Write b_{n,h} for total weight of paths with maximum exactly h, 1≤h≤n.

**Theorem 2.** Put a_n=n/log n. Uniformly for h/a_n in any fixed compact subinterval of (0,∞),

  log b_{n,h}=f_n(h)+o(a_n).                            (4)

Consequently H_n/a_n→1 in probability, and for every fixed t>0 and integer h_n∼t a_n,

  (1/n)log P(H_n=h_n) → −(t−1−log t).                    (5)

The convergence is uniform for t in compact subintervals of (0,∞). Moreover for every closed set C⊂(0,∞) bounded away from the endpoints 0 and ∞ and every open interval I therein, the corresponding upper/lower large-deviation bounds follow from (5) by summing at most n possible labels. We claim the pointwise/compact large-deviation law, not a Gaussian limit or terminal-label law.

## 2. Maximum-conditioned weighted generating functions

For h fixed let A_h be the h×h nonnegative transition matrix with (A_h)_{ij}=j for j≤i and (A_h)_{i,i+1}=1 for i<h, all other entries zero. Generating functions below are ordinary in walk length z, only finite h, so the analytic evaluations we use will be justified by explicit majorants.

For 1≤i≤h define G_i(z) to sum z^{length} times weight over all walks starting at i and staying in [1,h], ending anywhere, including length zero. Let F_i(z) sum weights times z^{length} over paths from i hitting h for the first time at their final step, with all earlier states <h; F_h(z)=1. The unique split at first hit gives for M_h(z)=Σ_{m≥0} b_{m+1,h} z^m:

  M_h(z)=F_1(z)G_h(z).                                   (6)

For λ=1/z, equations at any positive z where finite are

  λF_i=Σ_(j≤i) jF_j + F_(i+1)          (i<h), F_h=1,

  λG_i=λ+Σ_(j≤i) jG_j+1_(i<h)G_(i+1)  (i≤h).             (7)

At h≥2, the F recurrence implies

  F_2=(λ−1)F_1,

  F_(i+1)=(λ−i+1)F_i−λF_(i−1)      (2≤i<h).              (8)

This follows by using Σ_(j<i) jF_j=λF_(i−1)−F_i, not by assuming any spectral approximation.

## 3. Uniform upper bounds

For h sufficiently large set L=log h, λ=h+sqrt(h)L and μ=h+(1/2)sqrt(h)L. Define

  g_0=1,
  g_i=∏_(j=1)^i μ/(μ−j), 1≤i≤h.

All g_i>0, increasing. From (μ−i)g_i=μ g_(i−1) one verifies by induction

  Σ_(j≤i) j g_j = μ(g_i−1).

Also max_(i<h) g_(i+1)/g_i ≤ μ/(μ−h)=O(sqrt(h)/L). Since λ−μ=(1/2)sqrt(h)L, for all sufficiently large h,

  λ−μ ≥ max_(i<h) g_(i+1)/g_i,   λ≤2μ.

Consequently 2g is a supersolution of the G equation:

  λ+2Σ_(j≤i)j g_j+2 1_(i<h)g_(i+1)
   ≤ 2μ g_i+(λ−2μ)+2(λ−μ)g_i
   ≤ 2λg_i.

Starting with G_i^(0)=1 and recursively counting walks of length at most m, monotonicity bounds every partial sum by 2g_i; monotone convergence establishes finite G_i(1/λ)≤2g_i, hence F_i finite as subset of paths, and (7)–(8) apply. This also proves all generating-function operations without claiming a spectral theorem or analytic continuation.

For the suffix at height h,

  log G_h(1/λ) ≤ log 2 + h log μ − Σ_(j≤h) log(μ−j)
                  ≤ log 2 + h log μ − log((h−1)!) − log(μ−h)
                  = h + O(sqrt(h)log h + log h),           (9)

using Stirling's bound. Negative log(μ−h) only helps for large h.

For the prefix let r_i=F_(i+1)/F_i, positive because deterministic upward paths exist and the generating sums finite. By (8),

  r_1=λ−1,
  r_i=λ−i+1−λ/r_(i−1) (i≥2).

Set ε_h=2λ/(λ−h)^2=O(1/log² h), <1/2 for large h. Inductively r_i≥(1−ε_h)(λ−i): true i=1, and if r_(i−1)≥(λ−i+1)/2, then

  r_i≥λ−i+1−2λ/(λ−i+1)
      ≥λ−i−ε_h(λ−i).

Indeed 2λ/(λ−i+1)≤ε_h(λ−i), since both denominator factors ≥λ−h. Thus

  F_1(1/λ)=1/(r_1…r_(h−1))
   ≤ (1−ε_h)^−(h−1) / (h−1)!,

  log F_1(1/λ) ≤ −log((h−1)!)+O(h/log² h).               (10)

Coefficient nonnegativity and (6),(9),(10) give

  log b_(n,h)
    ≤ (n−1)log λ + log F_1(1/λ)+log G_h(1/λ)
    ≤ n log h−h log h+2h
        + O(n log h/sqrt(h) + h/log² h + sqrt(h)log h + log h).
                                                                    (11)

The constants absolute for all sufficiently large h≤n. In particular the total error is o(a_n) uniformly for n^(1/2)≤h≤n: first ≤O(n^(3/4)log n), second ≤O(n/log² n), third ≤O(sqrt(n)log n). The h=1 case is trivially one path per level.

For small h≤sqrt(n) use cruder λ=4h, μ=2h. Then max ratio≤2, λ−μ=2h≥2, λ=2μ, so same G supersolution works for all h≥1 (for h=1 no ratio needed). g_i≤2^i, F_1≤G_1≤2g_1, or simply M_h≤G_1 since (6) enumerates subset of all walks. Thus b_(n,h)≤2g_1(4h)^(n−1) ≤4(4h)^(n−1), giving log b_(n,h)≤(n/2)log n+O(n). These heights are negligible against f_n(a_n)∼n log n. Therefore from sum p_n=Σ_h b_(n,h),

  log p_n ≤ max_(1≤x≤n) f_n(x)+o(a_n).                    (12)

This global split avoids an unjustified uniform saddle expansion at small heights.

## 4. Matching lower bound from monotone rise/fall paths

Fix h=h_n with h/a_n in a compact interval [t_−,t_+]⊂(0,∞). We count only walks with weakly increasing prefix from 1 to first h (up steps +1, arbitrary flats before h), a block of flats at h, and a weakly decreasing suffix with no flats at h (first step strictly down if present; afterward any weak decreases), ending anywhere. This representation is injective even for multiplicities: first arrival and final departure from h are unique, and each flat at h has exactly h distinct child choices.

Prefix OGF is z^(h−1)∏_(j<h)(1−jz)^−1. To see suffix OGF, temporarily permit flats at its initial label i and let D_i be OGF over all weakly decreasing walks starting i. It satisfies

  D_i=1+z Σ_(j≤i) jD_j, D_0=1,

hence D_i=D_(i−1)/(1−iz), and D_h=∏_(j≤h)(1−jz)^−1. Since flats at h can occur only initially, removing this optional initial block multiplies by (1−hz). Thus the product OGF excluding the flats at h is exactly

  Q_h(z)=z^(h−1) ∏_(j=1)^(h−1)(1−jz)^−2.               (13)

This is a finite-height subclass, not equality for all paths.

Choose a fixed β∈(1/2,1) sufficiently close to 1 that 2(1−β)t_+<1. Let λ=h+h^β. The normalized coefficient tilt of Q_h at z=1/λ defines integer random length J with probability P(J=ℓ)=[z^ℓ]Q_h(z) λ^−ℓ / Q_h(1/λ). By (13), J=h−1+Σ_(j<h)(X_j+X'_j), where all variables independent geometric on {0,1,...} with ratio j/λ. Thus

  E J=h−1+2Σ_(j<h) j/(λ−j)
      ≤ h+2λ Σ_(j<h)1/(λ−j)
      ≤ h+2λ log(λ/(λ−h)) + O(λ/(λ−h))
      = 2(1−β)h log h + O(h+h^β log h).                 (14)

The integral comparison is uniform. Since h∼t n/log n in the compact interval, E J≤(1−c)n for some c>0 and all large n. Markov gives P(J≤n−1)≥c/2 for large n (no central limit needed). Each counted path of reduced length ℓ≤n−1 gives exactly h^(n−1−ℓ) distinct full paths by inserting that number of flats at h, and reduced paths cannot collide. Since λ>h,

  b_(n,h) ≥ h^(n−1) Σ_(ℓ≤n−1)[z^ℓ]Q_h(z) h^−ℓ
          ≥ h^(n−1) Q_h(1/λ) P(J≤n−1)
          ≥ (c/2) h^(n−1) Q_h(1/λ).                      (15)

Here evaluating at 1/λ is crucial: it avoids falsely requiring the typical tilted length at the singular point 1/h to fit.

Now

  log Q_h(1/λ)
    = (h−1)log λ −2Σ_(j<h)log(λ−j)
    = (h−1)log h −2log((h−1)!)+o(h)
    = −h log h+2h+o(h).                                  (16)

For the middle equality, log λ−log h=O(h^(β−1)), giving total O(h^β); and

  0≤Σ_(j<h)[log(λ−j)−log(h−j)]
      =Σ_(k=1)^(h−1)log(1+h^β/k)
      ≤h^β Σ_(k<h)1/k = O(h^β log h)=o(h).

Stirling completes (16). Combining (11),(15),(16) yields (4) uniformly. For t near 1 one may also take λ=h+sqrt(h)log h (with E J≈h log h−2h loglog h+O(h)); the displayed fixed β argument is simpler and provides compact uniformity.

## 5. Optimize and compare with Bell numbers

f'_n(x)=n/x−log x+1, f''_n(x)=−n/x²−1/x<0. Its unique maximizer for n sufficiently large is h*=n/W(n/e), because log h*−1=n/h*. It lies interior [1,n] and h*/a_n→1. Rounding to nearest integer changes f_n by O(log n/h*)=o(a_n), by f'' bound in a unit neighborhood. The uniform lower bound (4) at this height plus (12) proves (2). Since h*log h*=n+h*, f_n(h*)=n log h*−n+h*=nW(n/e)+h*, proving (1). Elementary expansion W(n/e)=log n−loglog n−1+(loglog n+1)/log n+o(1/log n) follows substitution into w+log w=log n−1; the derivative 1+1/w≥1 controls the approximation. This yields (3)'s expanded formula.

For ordinary Bell B_n, Dobiński's formula B_n=e^−1 Σ_(k≥0) k^n/k! (n≥1) and Stirling give

  log B_n = max_(x≥1)(n log x−x log x+x)+O(log n).        (17)

For completeness the maximizer h_1=n/W(n)∼a_n is interior, rounding costs O(log n/h_1). Terms k≤n² are at most exp(max f_1+O(log n)) and at most n² of them. For k≥n² the successive term ratio (1+1/k)^n/(k+1)≤exp(n/k)/(k+1)≤1/2 for large n, so tail bounded by twice its first term; its log≤max f_1+O(log n). The same proof for B_n(c)=e^−c Σ c^k k^n/k!, fixed c>0, adds (log c)x to f_1. At c=e, the objective is exactly f_n(x), proving logarithmic equivalence to Bell parameter e. Compare f_n=f_1+x: maximum difference between h_1 and h* (by evaluating each at the other's maximizer), both ~a_n. Therefore log(p_n/B_n)∼a_n. Division by Stirling n! gives root relation.

## 6. History maximum law

For h∼t a_n, t in fixed compact positive range,

  (f_n(h)−f_n(h*))/n → log t−t+1,

uniformly, by log h−log h*→log t, h log h/n→t, and h*/a_n→1. With (4),(2) this is (5). For concentration (which also requires controlling heights leaving compacts), use (11) uniform over sqrt(n)≤h≤n and small-height estimate. The concavity of f_n and monotonicity on each side of h* imply max over h outside [(1−ε)a_n,(1+ε)a_n] attained at nearest admissible boundary on each side. Both boundary f_n deficits are c_ε n+o(n) for 0<ε<1. Sum ≤n terms gives P(|H_n/a_n−1|>ε)≤exp(−c'_ε n), for some c'_ε>0 and sufficiently large n. This establishes the stated high-probability concentration. The local pointwise law is not a local CLT, and coarse exponent does not determine a multiplicative prefactor.

## 7. Checks, prior, scope

Direct conventional primary sources checked:
* Elizalde 2006 §6 Proposition6.1/Corollary6.2 and §7 primary PDF above: previous Bell-scale bounds, explicit precise asymptotic question for pattern 1–23–4. Our theorem is logarithmic refinement, not full multiplicative asymptotic nor first Bell-scale bound.
* Beaton et al. TCS2019 arXiv1808.04114v2 §6, §7: exact powered Catalan rule and prior enumerations. Callan and Corteel–Martinez–Savage–Weselcouch credited there. The recurrence is not new.
* Beaton–Britt arXiv2612.16039v2 Dec15 2026, Theorem1.5: 23–1–4 enumeration already solved, no novelty claim on that conjecture.
* Zixuan He WRS-P001909-v1 Dec3 binary valuation identity and insertion fibers for A113227; WRS-P007415-v1 Dec12 generation and streaming Callan tree for 23–1–4; direct independent prior search inspected full text, neither contains Bell/log-asymptotic claim. WRS-P002284 addresses 1–32–4, already proved Wilf-equivalent to 1–23–4 by Elizalde Proposition6.5; it is therefore the same counting sequence, not merely a neighboring pattern. Independent direct full-text recheck of P002284 found prior continued-fraction/Callan recurrence, nonrecursive enumeration and terminal-label formulas, but no Bell/log-growth asymptotic of (1)–(5). These earlier exact enumeration and terminal-label results are explicitly credited. Current direct independent WRS exact A113227 and 2612.16039 matches credited; Elizalde 1–23–4 asymptotic Bell and 1808.04114 targeted queries no matching result. Internal GitHub identifier A113227 zero before this candidate. Conventional “powered Catalan asymptotic Bell/log”, “1–23–4 log n asymptotic”, Lambert W, and Hexagon targeted indexed searches found old Elizalde bounds/recent enumeration, not (1)–(5). Priority provisional, not externally reviewed.

Finite diagnostic: stable log-space exact-recurrence evaluation (floating-point log-sum-exp, not proof) gave n=100: log p_n≈292.5444231775, (log p_n−f_n(h*))/a_n≈−0.41383; n=500 ≈2049.997842429, normalized residual −0.13667; n=1000 ≈4635.603074451, residual −0.08214; n=2000 ≈10373.544735273, residual −0.04865; n=2500 ≈13417.997766199, residual −0.04099. Ordinary Bell recurrence checked simultaneously; normalized log ratio to B_n at n=2500 ≈1.36455 (slow convergence expected from moving Lambert scales). An earlier ordinary normalized floating array underflowed tail states at large n; the log-space evaluation avoids that failure. Analytic proof uses no numerical estimate.

## 8. Verification provenance

Exact candidate v1: 16,484 UTF-8 bytes, SHA-256 c8d9250c130767c3b24f175e2e90173254a8feeb8353c12f9f81635648c43fc6. Independent Taranenko3 mathematical audit passed v1 (6,864 bytes, SHA-256 ec546c8bd9ebec1179f60197ac150fd8f2afcc3f4e669d1391bb7db20c4c25b6); mandatory same-sequence prior clarification confirmed independently by direct full-text screening and incorporated in v2. Exact attribution-corrected v2: 16,856 bytes, SHA-256 a4d2f36d321b957c9d6c1990bbfafd9978aae82c333b82d5aacdbd2603464fdb. Independent director mathematical audit passed that exact v2 (2,695-byte receipt). This v3 changes verification status only; all mathematical text and v2 prior attribution retained. Two internal AI mathematical audits, no formal or external expert verification. No multiplicative equivalent or first enumeration claim.
