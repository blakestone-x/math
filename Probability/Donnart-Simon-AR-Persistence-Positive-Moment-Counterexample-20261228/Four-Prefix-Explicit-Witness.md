# Positive autoregressive persistence is not always a Hausdorff moment sequence: symmetric atomless counterexample to Donnart–Simon Eq. (26) question

Independently internally audited result. The literal positive-feedback question is distinct from the negative-feedback infinite-divisibility conjecture.

## Source and scope

Titouan Donnart and Thomas Simon, *Persistence probabilities of autoregressive chains with continuous innovations*, arXiv:2604.05670v1, posted April 7 2026, current direct https://arxiv.org/pdf/2604.05670. Their Eq. (1) p1 sets Z_0=0, Z_n=θ Z_{n−1}+X_n for iid innovations. Eq. (2) p1 and following p2 define p_n(θ)=P(Z_1≥0,...,Z_n≥0), p_0=1 and φθ(z)=Σ_n p_n(θ)z^n. Their Proposition8 pp21–23 proves a Hausdorff moment representation for symmetric bi-exponential innovations and cites analogous explicit series for uniform innovations from Alsmeyer–Bostan–Raschel–Simon, Adv.Appl.Math.150 (2023) 102555, arXiv:2112.03016. Then physical p24 lines1735–1756 asks whether this phenomenon extends to continuous innovations when θ≠1: Eq. (26) identifies the conjectured representation φθ(z)=E[(1−zXθ)^−1] for Xθ∈[0,1]. They ask separately about θ=1 nonsymmetric/nonstable laws on p24 lines1757–1775, not addressed here. The question is exploratory rather than numbered conjecture; we refute its natural unrestricted continuous-law interpretation already for a bounded symmetric atomless law and fixed θ∈(0,1). No contradiction of the proved bi-exponential or uniform cases, no assertion regarding an extra log-concavity restriction (not imposed in the Eq26 question).

Direct literature search exact paper and operator/positive moment terminology found source and its cited prior, no matching positive-feedback counterexample. Live math repo exact 2604.05670 was empty at start. Critical prior gate: WRS public indexed archive https://worldresearchstate.com/research/browse/2026-12/55/ at search crawl lists WRS-P009297, Dec14 2026, *Negative autoregressive feedback: divisible persistence tails and nonmonotone finite-time survival*. Its direct paper https://worldresearchstate.com/research/papers/WRS-P009297/v/1/ is not accessible via the web tool. The title indicates overlap with negative-feedback work, not this positive-feedback Eq26 moment counterexample; however full contents cannot be assessed, so no first-priority claim or novelty certification. Preserve this attribution caveat. Positive Eq26 counterexample is self-contained exact math, no reliance on that paper or on another manuscript.

## Theorem

Set θ=1/5. Let X have the equally weighted mixture of the uniform distributions on the four intervals
                  [v−1/100,v+1/100],  v∈{−21,−5,5,21}.
This law is bounded, symmetric, absolutely continuous, nondegenerate, with both signs having probability1/2. Let (X_n) be iid and Z_n=θ Z_{n−1}+X_n, Z_0=0 as in the source. Then
               p_0=1,quad p_1=1/2,quad p_2=1/4,quad p_3=9/64,quad p_4=5/64.
In particular
               p_2 p_4−p_3²=−1/4096<0.                 (1)
Hence no random variable T supported on [0,1] satisfies p_n=E T^n for every n. More strongly, no nonnegative random variable with these finite moments does. The Stieltjes-transform representation in Eq.(26) is false in this model. The same holds with a symmetric infinitely differentiable compactly supported density by replacing each interval-uniform component by a smooth positive bump supported inside the same interval, leaving all finite-prefix sign probabilities used here exactly unchanged.

## Proof with exact finite state enumeration

First replace X_n temporarily by its latent center C_n∈V={−21,−5,5,21}, uniformly and independently. Define centered path z^0_0=0, z^0_j=(1/5)z^0_{j−1}+C_j. For j≥1 set integer Y_j=5^{j−1} z^0_j. Then Y_j=Y_{j−1}+5^{j−1} C_j, with Y_0=0 (for j=1 this reads Y_1=C_1). Thus for each latent word of length j, persistence positivity is precisely positivity of every prefix Y_i. We enumerate surviving prefix words by retaining multiplicities of integer states, not merging distinct words with the same state. At each step each surviving word has four extensions.

j=1 retained Y values:
 5,21. Count2; minimum absolute tested candidate Y_1=5.

j=2 retained:
 30,110,46,126. Count4; minimum absolute tested candidate Y_2=4.

j=3 retained:
 155,555,235,635,171,571,1,251,651. Count9; minimum absolute tested candidate Y_3=1.

j=4 retained:
 780,2780,1180,3180,860,2860,10,1260,3260,796,2796,1196,3196,626,2626,876,2876,26,1276,3276. Count20; minimum absolute tested candidate Y_4=10.

Each list is obtained by the exact recursion above, discarding negative values and checking all attempted extensions to get the indicated minimum absolute value. No zero values occur in these tested extensions. The exact BigInt replay is separately frozen. The minimum absolute z^0_j over all tested candidates and j≤4 is min(5,4/5,1/25,10/125)=1/25.

Now couple the actual continuous law to the latent variables as X_j=C_j+U_j, where U_j iid Uniform[−1/100,1/100] independent of the center labels. For any realizations,
 |Z_j−z^0_j| ≤ (1/100)Σ_{k=0}^{j−1}5^{−k} < 1/80.
Since 1/80<1/25, signs of every attempted prefix with preceding surviving latent word are unchanged. Induction: if the latent path first fails at step j≤4, its previous prefix survived and its tested negative value has magnitude≥1/25, so actual first fails at same step. If it survives through j, all tested positives remain positive. Thus events of survival through each n≤4 exactly coincide for the coupled processes, for every possible jitter. There is no need to bound the center path at later steps after absorbing failure or to appeal only to weak continuity. Counting latent words gives p_n=(1,2,4,9,20)_n/4^n exactly. This is (1).

If T is nonnegative, Cauchy–Schwarz for T and T² implies (E T³)^2≤E T² E T⁴. Our probabilities violate this. Any Eq26 representation for z near0 would imply coefficient-by-coefficient p_n=E T^n by the geometric expansion and dominated convergence for T∈[0,1]. Hence Eq26 fails. For a smooth model take any even probability bump density supported inside [−1/100,1/100] and use same independent jitter; same deterministic argument preserves every probability. Moreover continuity in θ at 1/5 holds uniformly over these finitely many latent words and compact jitter support, so the violation persists on some open θ-interval, although no sharp interval is asserted.

## Consequences

The source positive-feedback compound-geometric factorization can coexist with failure of Hausdorff moments: infinite divisibility of the tail law does not force the persistence sequence to be completely monotone. In particular the proposed general spectral expansion with all nonnegative moment weights is not automatic, even under symmetry, bounded support, and smooth density as above. This is independent of the separate negative-feedback ID conjecture (prior WRS title overlaps that direction). No claim of counterexample under log-concavity, no θ=1 claim, no priority settlement.

Independent cold audit receipts accompany this proof.