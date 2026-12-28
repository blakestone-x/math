# All positive subunit moments of the cutpoint count: Lo–Menshikov–Wade Conjecture 1.5, source-derived

Internally audited companion, 28 December 2026. Two independent mathematical/source reviews and director reconstruction passed; **prior-derived, not a new general technique**. Same source, distinct one-dimensional question. Source Lo–Menshikov–Wade, *Cutpoints of non-homogeneous random walks*, ALEA19 (2022),493–510, DOI10.30757/ALEA.V19-19, direct published author PDF https://discovery.ucl.ac.uk/id/eprint/10183767/2/Lo_19-19.pdf, printed p496 Conj1.5, p501 Lemma4.4(a) Eq4.12, pp507–509 §6 Eqs6.5 and6.8 and final dyadic estimate; arXiv:2003.01684v2 same theorem numbering. The source asks finite α moments under Thm1.3 for α<1, interpreted in the usual sense of positive moments 0<α<1 (α=0 can use 0^0=1 convention; negative moments at possible zero count are not asserted). The source already supplies the two required dyadic-order estimates (one pointwise escape estimate and one clustering/occurrence bound); conditional Hölder and summing dyadic shells answer the conjecture. We also provide a self-contained careful strict-overshoot version of the source's clustering estimate to remove first-hit/last-departure ambiguity. Prior technique credited to source §6, James–Lyons–Peres 2008 §3 and Csáki–Földes–Révész 2010 §4 as explicitly cited there. Repo exact ID/title no hits at index 60ffefad9cbd8a7ab96dbc002f5973fdc2ad6ae3; indexed source/conjecture and WRS/Diderot searches no exact answer surfaced. This is primarily an extraction of existing source estimates, no first general cutoff-moment or clustering priority claim. Spherical cut annuli companion separate.

## Statement

Under precisely the conditions of source Theorem1.3, for every 0<α<1,
```
 E[(#C)^α | F0] ≤ C_0 + C_1/(1−α)            (1)
```
almost surely, constants finite depending on fixed chain parameters but not initial distribution or α. Thus E(#C)^α<∞ for every possibly random finite initial state allowed in the source, with no E X0 assumption. Moreover, uniformly over all such initial laws,
```
 P(#C ≥ t | F0) ≤ C log(2+t)/t, t≥1.          (2)
```
The source's Proposition1.4 shows examples satisfying its two theorem regimes with infinite first moment, so the universal exponent threshold 1 cannot be improved. We do not claim exact tail order, or the more general sharp phase-transition Problem1.6.

Here C is the ordinary cutpoint set, not strong cutpoints: r∈C if the path visits r, all previous values≤r, and after that visit all values>r. Every such r is a separating state-point (may also define separators s by existence of time n0 with all prior≤s and all later>s regardless of whether visited). Conditions (M), (B), (V) and (1.7) as in source: irreducible time-homogeneous chain on unbounded uniformly locally finite X⊂R+, bounded jumps B, positive limiting lower conditional second increment moment, and large x drift nonnegative with 2x μ1(x)−μ2(x)≤D/log x. In (M), if s_i enumerates state space, from s_i the next state s_(i+1) can be first entered above s_i within m0 steps with probability≥δ0, uniformly large i. Irreducibility implies limsup X_n=∞ a.s. Let K be a uniform bound on number of states in any interval of a fixed length when used below; different fixed lengths give different finite K. All conditional estimates apply to arbitrary initial law, as the source permits.

## 1. Direct moment derivation from source estimates

The source Lemma4.4(a) Eq4.12 states for large r and starts X_n≤r+C, probability of never entering [0,r] from time n onwards is ≤K_C/(r log r). Under Thm1.3 the condition (4.11) is exactly (1.7), and constant C may be any fixed jump offset. Apply at first crossing >r: if r≥X0 it is finite and overshoot≤B, and if r is separating, it cannot return to ≤r. Thus
```
 P(r separating | F0) ≤ 1_{X0≤r} K/(r log r), r≥r0>1. (3)
```
In particular this bounds any fixed cutpoint. In dyadic half-open shells J_k=[2^k,2^{k+1}), let C_k=#(C∩J_k). Local finite state density gives #states≤K'2^k, so for all k≥k0 deterministic,
```
 E[C_k|F0] ≤ K''/k.                              (4)
```
The source §6 Eq6.5, Eq6.8 combined and final estimate p509 state
```
 P(C_k>0|F0) ≤ K'''/k² whenever 2^k>2X0 and k≥k0. (5)
```
We use precisely those conditional estimates, not just a.s. finiteness. Section2 below supplies a version of the source clustering proof (5) using strict overshoot if needed: its notation η is strict > in published Eq4.8, first ≥ in local §6 and the arXiv Eq4.8; a weak first hit of an ordinary cutpoint does not alone mean no later dip before its last departure. Our proof avoids relying on that ambiguity and proves (5) with separating state-points in place of cutpoints.

Now conditional Hölder:
```
 E[C_k^α|F0] ≤ E[C_k|F0]^α P(C_k>0|F0)^{1−α}
             ≤ C k^{α−2}
```
on {2^k>2X0}, uniformly 0<α<1. For shells with 2^{k+1}≤X0 no cutpoints can occur below X0 (half-open upper endpoint). Thus among k≥k0 with 2^k≤2X0, at most two dyadic shells can be nonempty (since 2^k lies in (X0/2,2X0]). On these exceptional shells use (4) and conditional Jensen, bounded by a constant independent X0,α. All k<k0 jointly contain only a deterministic finite number K0 of possible states, including zero. Since (Σ a_i)^α≤Σ a_i^α for nonnegative a_i, apply monotone truncation and sum k^{α−2}≤1+1/(1−α). This proves (1) uniformly in initial law.

For (2), write total count as small radii through shell k0 and shells k≤K, plus shells k>K. In the first group, conditional expectation ≤C(1+log(2+K)) by (4). For late shells k>K, those with 2^k>2X0 have event upper probability summing CΣ_{k>K}k^-2≤C/K. At most two other potentially occupied shells, whose individual probability of occupancy≤E[C_k|F0]≤C/K. All statements conditional on F0, so selection depends only on known initial state. Markov's inequality for first group yields C log(2+K)/t + C/K as upper bound for total≥t (if late group absent, first group contains all). Take K=max(k0,ceil t). This proves (2). The log loss is not claimed sharp.

## 2. Strict-overshoot reconstruction of the source clustering estimate

For completeness prove (5) without using any questionable first-hit wording in source §6. This is the same dyadic clustering mechanism, not a novel method. Work with the larger count of separating **state-points** r∈X, and write E_x={some separating state-point in [x,2x]}, x large and x>2X0. Put M_x=Lebesgue measure of all separating points in [x/2,2x], as in Eq6.1. From (3) and Fubini,
```
 E[M_x | F0]≤C/log x.                            (6)
```
Conditional Fubini is valid for path-measurable separator indicators (union over integer separation times), and bound applies to all real r. We will show E[M_x|F0]≥c log x P(E_x|F0), giving (5) immediately.

On E_x select R_x the rightmost separating **state-point** in [x,2x], existing because state space uniformly locally finite. Fix one possible r∈X∩[x,2x]. Define σ_r=first strict crossing X>r, finite by limsup. Its overshoot z∈X∩(r,r+B], and all earlier X≤r. The event R_x=r, after σ_r, is determined by the future and overshoot z alone: future must stay >r and have no separator in the state set (r,2x]. This latter condition includes a possible separation at the crossing itself; equivalently append a single preceding value r to the future starting from z, since the entire actual past≤r and thus ≤every candidate separator greater than r. This yields a well-defined function h_r(z)∈[0,1] for the future probability by Markov property. Hence P(R_x=r|F0)=E[h_r(X_{σ_r})|F0].

Let W_r=X∩[r−B,r], Z_r=X∩(r,r+B], and p(w,z) one-step transition. All crossings into >r have predecessor w∈W_r, no other predecessors possible. There is a deterministic C such that conditional expected number of visits to W_r before σ_r is≤C, uniformly in r large and start X0≤r. Indeed from each such w, use condition (M) repeatedly to enter successive states up to first state above r. There are at most K fixed many states in W_r and each entry takes≤m0 steps with conditional probability≥δ0. Thus from any visit to W_r before crossing, probability of crossing in the next H=K m0 fixed steps is ≥δ0^K>0. Group band visits into attempts separated by H+1 time steps: first available visit starts each attempt, count at most H+1 visits before next attempt, and each surviving attempt has conditional probability at most 1−δ0^K of being followed by another. Geometric summation gives the uniform expected visit bound. Consequently by summing over the possible crossing time and its predecessor state,
```
 P(R_x=r|F0)
 = Σ_{w∈W_r,z∈Z_r} E[#pre-cross visits to w|F0] p(w,z) h_r(z)
 ≤ C Σ_{w,z} p(w,z) h_r(z).                      (7)
```

For lower clustering, choose y at regularly spaced integers (e.g. every second integer) between x/2+1 and r−C_* where C_* is a sufficiently large deterministic constant. Such y exceed X0. After first entrance ≥y (overshoot≤B), use a fixed number of positive increments each >ε, provided by source Lemma4.1 (holds under (B),(V) and nonnegative drift). Choose this number large so final radius≥y+1+δ with fixed δ>0, and at most y+C_2. These increments give a strictly increasing path crossing the interval (y,y+1). Conditional probability of this block is at least a fixed c>0, uniformly y large.

Next, for any w∈W_r, force exact first entrance into [w,∞) at w without returning to ≤y+1, with probability ≥c/(r−y), conditional on this block. This is source Lemma6.1 with its prose convention first **≥**, and can be checked directly: stop from the positive-margin start in (y+1,w−B) at ≤y+1 or ≥w−B. Bounded stopped submartingale X and finite exit (by limsup) give probability ≥δ/(w−y−1) of upper exit. Overshoot lands in [w−B,w]. Now successively apply (M) to the finitely many states in [w−B,w] until exact w; each has uniform probability ≥δ0 and at most m0 steps, visiting no states greater than the current state before entering its successor. Total steps uniformly bounded; by B, all intermediate values remain above y+1 if C_* sufficiently large. The concatenation does not reach >r before arriving w. This proves the exact first-hit estimate for arbitrary real lower level y+1, without any lattice arithmetic requirement. The initial block ends below w−B by the fixed margin C_*.

From w take one step to z>r. This is the first strict crossing of r. Then require the future event h_r(z). For each fixed y, different pairs (w,z) in this construction are disjoint events, because they specify the actual predecessor and overshoot at the first crossing of r. Markov property and the preceding lower bounds give
```
 P((y,y+1) entirely separating, R_x=r | F0)
 ≥ [c/(r−y)] Σ_{w∈W_r,z∈Z_r} p(w,z)h_r(z).       (8)
```
Indeed before the initial first ≥y all values<y; the strictly positive block crosses this interval without returning; after crossing >y+1 the path stays >y+1 until first >r, and the future then stays >r>y+1. Every point of (y,y+1) is therefore separating. A possibly unvisited r is still a state-point separator, so no need to require a first hit r itself or a final visit to r.

The chosen unit intervals are disjoint inside [x/2,2x]. Summing (8) over y and using Σ_y 1/(r−y)≥c log x uniformly r∈[x,2x] yields
```
 E[M_x 1_{R_x=r} | F0]
 ≥ c log x Σ_{w,z} p(w,z)h_r(z)
 ≥ c' log x P(R_x=r|F0)
```
by (7). Sum over possible r (R_x unique) and use (6) to obtain P(E_x|F0)≤C/log² x. Since ordinary cutpoints ⊂ separating state-points, (5) follows. This is the source Eq6.5+6.8 conclusion, with a local clarification of strict overshoot, credited clustering strategy. It also yields the same moment upper bound for the count of separating state-points if desired (pointwise expectation from (3), all separating points below X0 impossible).

No reliance on random initial finite mean. Source Eq4.12 has denominator log x, so use only large x; finitely many small states absorbed. No sharpened first-moment upper (which can be infinite, by source Proposition1.4) or inverse-moment claim. The positive-subunit conjecture is fully answered from the original paper's estimates, not a new independent broad phase theorem.