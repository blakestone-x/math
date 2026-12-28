**Read first:** the repeated-eigenvalue branch classification and reversibility threshold are prior Baake–Sumner, and the nonzero branch minimum inequality is prior TruReturing #1186 (plus the source's circulant alias example). The distinct proposed contribution is the complete positive finite entropy interval and unbounded compatible dissipation at the exact same sampled propagator with bounded rates. [Mandatory prior attribution](Mandatory-Priority-Editorial.md).

# Exact thermodynamic identification for the repeated-eigenvalue three-state propagator

Two independent mathematical audits passed; prior scope editorial included. No experimental, device or generic-inference claim.

## Source and prior scope

Bauer, Seifert and van der Meer, *Stroboscopic measurements in Markov networks: exact generator reconstruction vs. thermodynamic inference*, arXiv:2412.15642v2, https://arxiv.org/pdf/2412.15642, J. Phys. A 58 (2025) 125001, DOI 10.1088/1751-8121/adbc52. Direct latest PDF §3.2.2, Eqs. (30)–(33), constructs a three-state reversible uniform-rate generator and a distinct circulant irreversible generator with exactly the same sampled propagator once sampling is sufficiently slow. This exact equilibrium-versus-nonequilibrium ambiguity and its sufficient threshold are PRIOR, not a new construction. Section 3.3 explicitly confines finite generator enumeration and associated thermodynamic bounds to nondegenerate propagator spectra, and notes potential uncountably many generators in the degenerate case. Section 4.1 Eq. (36) is the sampled entropy lower bound. The result below solves the full compatible entropy-production set for precisely the author's displayed repeated-eigenvalue propagator family, including an infinite supremum despite bounded rates, exact strictly positive lower branch and necessity/equality. It does not purport to solve arbitrary degeneracies or challenge the authors' generic finite-enumeration theorem.

Additional context Cisneros–Fakhri–Horowitz arXiv:2305.16197v2, https://arxiv.org/pdf/2305.16197, Eqs. (2),(5)–(9), studies full-state stroboscopic entropy profile, with a fast-driven-transition perturbative ansatz. General Markov embedding and logarithm nonuniqueness are classical; see Casanellas–Fernández-Sánchez–Roca-Lacostena, arXiv:2005.00818, *The embedding problem for Markov matrices*, which summarizes prior three-state embedding classifications and generic finite logarithm families. We do not claim priority to the spectrum or existence of alternative Markov logarithms; the exact thermodynamic scalar image derived here is the proposed contribution.

Priority check before freezing: live github blakestone-x/math code searches exact 2412.15642 and 2305.16197 both zero. Direct WRS research library (13,749 papers, 13,943 versions) exact source IDs both zero; coarse-graining irreversibility zero; stroboscopic five, adjacent time-periodic Floquet and quantum recurrence/heat-cumulant topics, no matching homogeneous classical entropy identification title. Diderot 330 papers direct searches stroboscopic and irreversibility zero. Conventional exact author/title, matrix embedding, thermodynamic inference, repeated eigenvalue, unbounded entropy, alternate terms found the primary source's exact prior alias example and general embedding papers, but no exact unbounded-compatible entropy set theorem. Indexed Hexagon/Zenodo/Diderot exact source query no matching theorem. Priority provisional; specialized classical three-state logarithm literature may contain the underlying geometry; credit the exact source demonstration fully. No external contact.

## The theorem

Use column convention as the source. Fix a>0, h>0, and let Π=11^T/3. Suppose the exact lag-h transition matrix is

P=Π+e^{-ah}(I−Π).                                            (1)

Consider any real 3×3 rate matrix Q with column sums zero, nonnegative offdiagonal entries, and bidirectional support (Q_ij>0 iff Q_ji>0, i≠j), such that exp(hQ)=P. Its unique stationary probability is uniform. Define its continuous-time entropy-production rate

S(Q)= (1/3)∑_{i<j}(Q_ij−Q_ji) log(Q_ij/Q_ji),                 (2)

with a pair of simultaneous zero rates contributing zero. This is the source convention summing over directed edges after pairing, no extra factor 2. The units are entropy in Boltzmann units per time. Put ω=2π/h.

(i) If a≤√3 ω, the only admissible generator is the reversible Q0=−a(I−Π), so S(Q)=0.

(ii) If a>√3 ω, the compatible entropy set is exactly

{0} ∪ [ S_min, ∞ ),  S_min=(2ω/√3) log[(a+√3ω)/(a−√3ω)].    (3)

All values in the interval are realized by generators with all six directed offdiagonal rates strictly positive, on the same three states, with exactly the same P and hence the same entire stationary or initial-state-conditioned sampled path laws at multiples of h. Their total escape rate ∑_j(−Q_jj)=2a is fixed, their individual rates uniformly bounded. The lower endpoint is attained by circulant Q (the source's prior nonzero branch); the upper supremum is genuinely infinite in the source's finite individual-entropy class.

More exactly, each possible integer winding branch m≥1 has a nonreversible generator iff a>√3 mω, and its entropy image is [S_m,∞), with S_m identical to (3) after replacing ω by mω. The lower endpoint for branch m occurs precisely at the two opposite circulant orientations. At equality a=√3 mω there is a unidirectional limiting generator with infinite entropy if such generators are allowed, but it is excluded by the bidirectional support condition. No finite-entropy irreversible generator exists exactly at the first threshold.

## Proof

1. Every matrix commutes with its own exponential; thus Q commutes with P. The distinct eigenspaces of P are the span of 1 and the two-dimensional plane E=1^⊥. They are Q-invariant. Column conservation implies Q sends 1 to zero: it must send it to c1 and summation gives c=0. Consequently Q has both row and column sums zero, and the probability 1/3 is stationary. Irreducibility follows because exp(hQ)=P has every entry strictly positive (a finite generator with any unreachable pair gives zero there); stationary law is unique.

Restriction L=Q|E is a real 2×2 matrix whose exponential is e^{-ah}I. Its complex eigenvalues therefore have real part −a and imaginary parts integer multiples of ω. No nontrivial Jordan block can occur: in dimension two the exponential of a nontrivial Jordan block is e^{hλ}(I+hN), not scalar. If both eigenvalues are real, they equal −a and L=−aI, giving Q0. Otherwise they form −a±imω for some integer m≥1. This classification uses no assumption that Q is normal.

2. Define u=(1,−1,0)^T/√2, v=(1,1,−2)^T/√6, and R=uv^T−vu^T. On E, R is an orthogonal skew rotation with R²=−I_E. The skew part of Q is necessarily bR for a real b. In the original coordinates R has entries ±1/√3 off diagonal, with cyclic signs: R12=R23=R31=+1/√3, the opposite entries negative. In particular every reversible edge flow difference has common magnitude 2|b|/√3. For unordered edges define s_ij=(Q_ij+Q_ji)/2. The support and positivity conditions imply s_i≥|b|/√3; if b≠0 they imply strict inequality on all three edges because one directional nonzero entry then forces the other positive. Trace Q=−2a, so ∑s_i=a. On E write L=−aI_E+bR+H, where H is real symmetric traceless (trace L=−2a). In an orthonormal basis H has eigenvalues ±r and anticommutes with R, so

(bR+H)²=(r²−b²) I_E.

For nonreversible branch m this equals −m²ω²I_E. Thus b²=r²+m²ω², |b|≥mω. Therefore a=∑s_i>√3|b|≥√3mω. This proves necessity, including the equality endpoint. If only nonnegative offdiagonals without bidirectionality were allowed, equality forces all s_i=a/3 and r=0, the circulant with one zero per pair. Such generator is not in the source class with finite entropy.

3. For nonreversible branch m let c=|b|/√3>0. Because uniform π makes the edge entropy contributions independent of orientation, (2) reads

S(Q)=(2c/3)∑_{i=1}^3 f_c(s_i), f_c(s)=log[(s+c)/(s−c)], s>c.

Now f_c''(s)=4cs/(s²−c²)²>0. Jensen gives

S(Q)≥2c f_c(a/3).

For fixed a, the right side is strictly increasing in c∈(0,a/3): both factors positive strictly increasing (derivative of log ratio with respect to c equals 2(a/3)/((a/3)²−c²)). Since c≥mω/√3, this is S_m. Equality requires |b|=mω, r=0 and all s_i=a/3. Thus Q=−a(I−Π)±mωR, the two circulant orientations, both admissible when a>√3mω. S_1 is strictly less than S_m for m>1 available, making the least positive compatible entropy S_min.

4. Existence of every entropy S≥S_m. Write b_r=√(m²ω²+r²)>0 and H_r=r(uu^T−vv^T). Consider

Q_r=−a(I−Π)+b_r R+H_r, r≥0.                                (4)

Both row and column sums vanish. On E the anticommuting skew and symmetric traceless parts have squared sum −m²ω² I_E. Therefore for every t

exp(tQ_r)=Π+e^{-at}[cos(mωt)(I−Π)+sin(mωt)/(mω)(b_r R+H_r)].

At t=h, cos=1, sin=0, exactly (1) for all r. The three symmetric rates are s12=(a−2r)/3 and s13=s23=(a+r)/3: since u1u2−v1v2=−2/3 and u1u3−v1v3=u2u3−v2v3=+1/3. Skew magnitudes are b_r/√3. The increasing continuous function g(r)=2r+√3√(m²ω²+r²) has g(0)=√3mω<a, and tends to infinity, so there is a unique r*>0 with g(r*)=a. For 0≤r<r* all six offdiagonals strictly positive because the smallest s12 exceeds b_r/√3. Diagonals are negative with column sums zero. At r↑r*, one direction of edge12 approaches zero whereas its reverse tends to 2b_r*/√3>0. Its entropy contribution diverges to +∞; all contributions nonnegative. The function S(Q_r) is continuous on [0,r*) and equals S_m at r=0. Intermediate value theorem gives every S≥S_m, regardless of any need to prove monotonicity. Necessity step excludes any values outside the displayed union. All offdiagonals bounded by total escape 2a, and trace fixed. This proof produces actual finite, bidirectional matrices for each finite entropy value.

5. Every allowed Q has exp(khQ)=P^k for integer k≥0, identical Markov skeleton law independent of underlying continuous-time entropy. In particular a system mathematically compatible with exact fully observed discrete samples can have zero dissipation, or arbitrarily large strictly finite dissipation, while its sampled transition matrix is fixed. The sampled entropy at grid lags is exactly zero, not simply asymptotically small. The observation itself provides no finite upper bound on entropy here, despite known finite dimension, topology (complete directed triangle for every construction), stationary distribution, fixed total escape rate, and exact transition data. The reversible and nonreversible sampled ambiguity was already shown by the source; this strengthens it to full sharp set and infinite upper bound. It does not say that a genuinely finer or noncommensurate time lag would provide no information.

## Practical and mathematical limitations

The model uses exact idealized Markov snapshots without hidden states, stationary entropy definition and bidirectional rates. No claim is made that a given experiment has these rates, that microscopic entropy can actually diverge for fixed physical transition barriers, or that its temporal observations are this exact matrix. If additional independent bounds on each reverse rate are known, the compatible upper entropy may become finite. Within the theorem's mathematical model, imposing only upper escape rates does not repair nonidentifiability. A zero or extremely small sampled irreversibility is not, by itself, an upper certificate of continuous-time dissipation.

Minimum state count is three in this example (irreducible two-state CTMC is reversible). The threshold h a>2π√3 agrees exactly with the source's condition obtained by substituting a=3k in h>2π/(√3 k). Necessity, the critical endpoint, sharp minimum and continuum all finite positive values are proved here. The basic source example already has an explicit nonzero S_m; its status is unchanged. No claim of solving the source's separate cycle-affinity conjecture Eq. (38) or general repeated-spectrum inference.

End of frozen candidate.
