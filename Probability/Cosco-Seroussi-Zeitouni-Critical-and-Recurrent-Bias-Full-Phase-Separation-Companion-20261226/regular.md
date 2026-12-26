# Strict separation of critical polymer thresholds on the critical biased regular tree

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `c065c03d85134eacd224d46705456a53abe2a2339964608042aa9ef94e71a4c9`. No external review or settled priority. The underlying strong-disorder β_c=0 theorem was already independently audited and published in the parent packet. At finite support-edge λ=M the construction specifically uses a constant-M finite favorable pattern, not the strict-canopy hypothesis. No VSD claim outside stated λ≥m.

Exact internally cold-audited companion to the CSZ critical-bias strong-disorder theorem; priority provisional.

## 1. Model and result

Cosco–Seroussi–Zeitouni (CSZ), *Directed polymers on infinite graphs*, CMP 386 (2021), DOI 10.1007/s00220-021-04034-w, arXiv:2010.09503, §7 item4 leaves the critical bias λ=m of a supercritical Galton–Watson tree unresolved. Their §6.1 Theorem6.1(i) gives both strong and very strong disorder for every β>0 on the regular tree in the positive recurrent bias range λ>m. Their §1.3 defines the very-strong-disorder threshold \barβ_c via the limsup normalized quenched log partition function, and Proposition1.8 Eq(8) identifies that limsup with its expected value almost surely. Their Proposition1.9 establishes very strong disorder at sufficiently large β on bounded-degree graphs if the noise is unbounded above. These are credited, not claimed new.

**Theorem.** Let T be the rooted b-ary tree, b≥2 an integer, with the critical λ=b biased random walk. Let ω(n,v) be the source i.i.d. nondegenerate centered variance-one environment with finite Λ(β)=log E exp(βω) for all β>0. Then

    β_c=0 < \barβ_c.

More precisely, there is δ_b>0 such that whenever Λ(2β)−2Λ(β)<δ_b,

    lim_{N→∞} N^{-1} log W_N(v,β) = 0   almost surely

for every fixed vertex v, even though W_N(v,β)→0 if β>0. If the environment is unbounded above, then also \barβ_c<∞ by the source's Proposition1.9. Thus the critical null-recurrent bias on the regular tree exhibits a nonempty strong-but-not-very-strong phase for every nondegenerate noise distribution under the source assumptions.

In this companion, β_c=0 follows from our separate root-return pinning obstruction at critical bias; one may equally use that proof directly on T, since its reversible volume grows linearly. We establish the new \barβ_c>0 conclusion below. No assertion concerning the size of that threshold beyond positivity, equality cases, the full free-energy function, or all random Galton–Watson offspring laws is made.

## 2. A Doob transform of the root-killed critical walk

Write depth(v)=d(v,o). At a nonroot vertex, the critical walk moves to the parent with probability 1/2 and to each of the b children with probability 1/(2b). Kill at hitting the root. The harmonic h(v)=depth(v) is strictly positive in the killed subtree, zero at root. Indeed, at depth x≥1, the average of x−1 and x+1 is x, including the root boundary when x=1.

Define P^h(v,w)=P(v,w)h(w)/h(v) on the nonroot component containing v. This sums to one and is irreducible within that component: parent transitions remain positive for depth≥2 and all child transitions have positive weights. Its radial process Y_n on {1,2,...} has transition probabilities

    P^h(x,x+1)=(x+1)/(2x),   P^h(x,x−1)=(x−1)/(2x).

This is the discrete Bessel-three Doob transform of simple symmetric random walk killed at zero. Conditional on the entire radial path, at every outward move the new child letter is independent and uniform on {1,...,b}, and every inward move deletes the last child letter. This holds for every start depth x≥1. The choices of labels do not affect any radial transition.

We will show that two independent transformed paths from the same tree vertex have a uniform summable collision bound, including uniformity over arbitrarily large x:

    sup_{v≠o} P^h_v⊗P^h_v(S_n=S'_n) ≤ C_b n^{-3/2},  n≥1.       (1)

## 3. Endpoint and drawup estimates for the radial process

For ordinary simple symmetric random walk on Z set p_n(j)=P(X_n=j|X_0=0), including its parity zeros. Two elementary bounds hold with an absolute constant C:

    sup_j p_n(j)≤C n^{-1/2},   sup_j |p_n(j+2)−p_n(j)|≤C/n.       (2)

For completeness, the first follows from the central binomial coefficient bound and the second from its Gaussian upper bound p_n(j)≤C n^{-1/2} exp(−c j²/n). This Gaussian bound follows from Stirling or the ratio of consecutive nonzero binomial probabilities: for j≥0 of the right parity,

    p_n(j+2)/p_n(j)=(n−j)/(n+j+2),

and summing logarithms of ratios gives the Gaussian decay (odd parity start j=1, harmless constant). Thus for 0≤j≤n with correct parity,

    |p_n(j+2)−p_n(j)| = p_n(j) 2(j+1)/(n+j+2) ≤ C/n

by optimizing (j+1)exp(−c j²/n). The wrong parity has both terms zero, the upper support endpoint is included by ratio zero, and negative j follows by reflection symmetry. This proves (2).

Given the Bessel walk with Y_0=x, let

    D_n = Y_n− min_{0≤i≤n} Y_i

be the nonnegative integer drawup. For every k≥0 we prove

    sup_{x,y≥1} P_x^h(Y_n=y, D_n≤k) ≤ C(k+1)^2/n,              (3)
    sup_{x≥1} P_x^h(D_n≤k) ≤ C(k+1)^2/√n.                      (4)

For y>k and x<y−k the event is impossible. Otherwise the event requires the ordinary pre-transform path stay strictly above a=y−k−1≥0. Reflection at a and the Doob likelihood ratio y/x yield

    P_x^h(Y_n=y,D_n≤k)
       = (y/x)[p_n(y−x)−p_n(y−x−2(k+1))]                   (5)

for y>k and x≥y−k. This is the standard killed kernel from reflection of paths from x to y hitting a: reflected endpoint is 2a−y=y−2k−2. The nonzero parity condition is preserved by the even shift. Since y≤x+k, the factor y/x≤k+1. Telescoping the difference in (5) in k+1 steps of size two and using (2) proves (3) for these y.

If 1≤y≤k (empty range if k=0), D_n≤k holds automatically since min Y≥1. Reflection at zero instead gives

    P_x^h(Y_n=y,D_n≤k)
       = (y/x)[p_n(y−x)−p_n(y+x)]

using symmetry of the ordinary kernel. The two arguments differ by 2x, so telescoping (2) bounds this by Cy/n. This proves (3) in the remaining range, uniformly without a lower bound on x growing with n.

To sum and prove (4), first the contribution 1≤y≤k is at most Ck²/n. For y>k with possible event, the nonnegative difference in (5) is summed over integer y from k+1 to x+k. Put j=y−x, so the upper summation endpoint is k. Subtracting the sum with its arguments shifted by 2(k+1) leaves at most the sum of the final 2(k+1) terms of the unshifted interval (or the entire interval when shorter); subtract the nonnegative initial terms. Thus by (2) the accumulated ordinary differences are at most C(k+1)/√n. Multiplying by the uniform y/x≤k+1 gives (4) after adding Ck²/n. All estimates hold with no parity assumption and even if k is larger than √n (then they need not be sharp).

## 4. Collision summability for the transformed tree walk

Consider independent radial paths from the same start depth x and the associated independent child choices. At an endpoint of depth y, the child letters after the minimum depth m=min_{i≤n}Y_i are independent uniform b-ary letters, conditional on the radial path. Indeed, for each surviving suffix letter take the last outward move across its level, which is uniquely determined by the radial path; the distinct surviving choices are independent. The length of this freshly sampled suffix is D_n=y−m. The prefix up to m is the starting vertex's ancestor at depth m.

Conditional on both radial paths, equality of tree vertices requires equality of radial endpoints, and if those endpoints agree it has probability at most b^{-max(D_n,D'_n)}. To see this, expose the entire child choices of the path with smaller drawup and then compare the independent uniform suffix of the other path; any fixed target suffix of length max(D_n,D'_n) has precisely that probability, or zero if their fixed prefixes disagree.

For each k≥0, let a_y=P_x^h(Y_n=y,D_n≤k). Then independence and (3)–(4) imply

    P_x^h⊗P_x^h(Y_n=Y'_n,D_n≤k,D'_n≤k)
       = Σ_y a_y² ≤ (sup_y a_y) Σ_y a_y
       ≤ C(k+1)^4 n^{-3/2}.                                  (6)

For an integer M≥0, the exact identity

    b^{-M}=(1−1/b) Σ_{k≥M} b^{-k}

allows us to sum (6), giving

    P_v^h⊗P_v^h(S_n=S'_n)
       ≤ (1−1/b) C n^{-3/2} Σ_{k≥0} b^{-k}(k+1)^4.

The sum is finite for b≥2, establishing (1). It is essential here to use both independent radial drawups, not merely one; the resulting exponent 3/2 is summable.

Set K_b=Σ_{n≥1} C_b n^{-3/2}<∞, using any constant from (1). The same-start expected count of strictly positive-time collisions is at most K_b, uniformly in the current common vertex. For any η≥0 with (e^η−1)K_b<1, the Markov property at ordered collision times gives

    E_v^{h,⊗2} exp(η Σ_{n≥1}1{S_n=S'_n})
       = E ∏_{n≥1}(1+(e^η−1)1{S_n=S'_n})
       ≤ Σ_{r≥0} ((e^η−1)K_b)^r
       = 1/[1−(e^η−1)K_b].                                  (7)

Expansion first to finite horizons and monotone convergence justify the infinite product; each coefficient is a sum over strictly increasing positive integer collision times. The uniform bound on the expected cumulative next-collision indicator from the current shared vertex yields K_b per step by conditioning and iterating, no independence of collision time increments needed.

## 5. Transfer to the original walk and free energy

For the transformed chain on any root-child component, its normalized partition martingale W_N^h has second moment

    E[(W_N^h(v,β))²]
       = E_v^{h,⊗2} exp((Λ(2β)−2Λ(β)) Σ_{n=1}^N 1{S_n=S'_n}).

This standard replica identity follows by integrating all independent noise sites; at collision sites the contribution is e^{Λ(2β)−2Λ(β)}. By (7), it is uniformly L² bounded for every β with Λ(2β)−2Λ(β)<δ_b, where e.g. δ_b=log(1+1/K_b)>0. The source's Proposition1.2 zero–one law for irreducible locally finite chains then gives W_N^h→W_infty^h>0 a.s., since uniform L² implies expectation one for the limit. The continuity of Λ at zero (dominated convergence on finite positive parameter, using e^{βω}≤1 when ω≤0) ensures a nonempty interval of such β>0.

The Doob transform density telescopes along every original path avoiding the root until time N:

    dP_v^h / dP_v on {τ_o>N} = depth(S_N)/depth(v).

Every transformed path avoids the root forever. Positivity of all environment weights therefore gives, for v≠o,

    W_N(v,β) ≥ E_v[∏_{n≤N} exp(βω(n,S_n)−Λ(β)); τ_o>N]
             = depth(v) E_v^h[(∏_{n≤N} exp(βω(n,S_n)−Λ(β))) /
                             depth(S_N)]
             ≥ depth(v)/(depth(v)+N) W_N^h(v,β).            (8)

The last inequality is pathwise because each step changes depth by one. On the full-measure event of positive transformed martingale limit, (8) gives liminf_N N^{-1}log W_N(v,β)≥0. The original W_N is a nonnegative mean-one martingale, so converges a.s. to a finite limit and limsup_N N^{-1}log W_N≤0. Thus the full limit is zero for every fixed v≠o. For the root, take any fixed child, with a positive first-step transition, and use the contribution from paths taking that step; the future noise is an independent time shift and the first-step finite positive weight gives the same zero limit. Countably many vertices allow simultaneous a.s. statements for any fixed β in the specified interval.

By the source's Eq(8) in Proposition1.8 this is inconsistent with very strong disorder, and the threshold \barβ_c is strictly positive. Together with the critical-bias strong-disorder theorem this proves the asserted separation at every b≥2.

## 6. Attribution and precise limitations

Primary source retrieved directly Dec26, 2026, §1.2 Proposition1.2, §1.3 Proposition1.8 Eqs7–8 and Proposition1.9; §6.1 Theorem6.1(i),(iii), and §7 item4. CSZ previously showed separation for certain positive recurrent *random* trees under their special offspring assumptions (Theorem6.1(iii)), and noncoincidence on general graphs elsewhere. We do not claim the first example of separation on graphs. The new statement here concerns all critical biased regular trees, which are null recurrent and have no positive weak-disorder phase. Their positive-recurrent deterministic regular tree result is explicitly opposite (\barβ_c=0). Standard Doob transform, random-walk reflection, replica second moment and geometric collision expansion are prior techniques; the specific uniform joint drawup and endpoint bound on the transformed labeled tree is the substantive calculation.

Conventional title/author/specific topic searches and live repo title check did not locate this exact critical regular-tree separation. The newer coincidence theorems by Junk–Lacoin, arXiv:2402.02562 and 2502.04113, concern their own spatial-homogeneity/random-walk settings and must not be conflated with this inhomogeneous rooted conductance walk; their precise assumptions should be checked by the independent priority audit before any claim of novelty. Cottini–Nitzschner arXiv:2510.24532 studies another separation setting, credit appropriately after exact comparison. No specialist archive exhaustiveness, no publication or outreach.