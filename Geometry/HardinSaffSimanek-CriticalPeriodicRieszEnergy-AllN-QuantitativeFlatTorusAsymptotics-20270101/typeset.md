# Critical periodic Riesz asymptotics with a quantitative remainder on every flat torus in dimensions 2, 8 and 24

## 1. Historical problem and theorem

Hardin, Saff and Simanek, *Periodic discrete energy for long-range potentials*, arXiv:1403.7505, §3.2 (actual p. 18 of the current arXiv PDF), conjectured that for the distinguished lattices in dimensions 2, 4, 8 and 24, the scaled lattice configurations minimize the periodic Riesz energy on a lattice fundamental torus at particle numbers \(N=m^d\) for every \(s>0\). Their Theorem 3.2 gives the dominant order \(N^2\log N\) at the critical exponent \(s=d\). Hardin–Saff–Simanek–Su, *Next order asymptotics for minimal discrete energy on a flat torus*, arXiv:1511.01552 (2017), addresses \(0<s<d\) and logarithmic energies. Dave Goel's December 2026 (latest revision v2) *Gruber's Hexagonal Conjecture Holds on Spheres and Fails on Disks*, Hexagon:2612.02883v2, Theorem 1.4(1), establishes the critical second term for the Euclidean chordal Riesz energy on extrinsically homogeneous compact submanifolds, with an \(o(N^2)\) remainder; its discussion following that theorem on p. 5 explicitly notes that the analytic periodic critical \(s=d\) case was addressed only to leading order by HSSS17. The analytic Ewald periodic kernel and its normalization, and the quantitative remainder here, are distinct. We give the critical second term with a quantitative remainder for all particle numbers and all fixed flat tori, using the new universal-optimality mechanism and a finite random-thinning identity. We also record the resulting quantitative estimates away from the critical point.

Let \(d\in\{2,8,24\}\), let A be respectively the density-one triangular lattice, E8, or Leech lattice, and let \(\Lambda\) be any full-rank covolume-one lattice in \(\mathbb R^d\). Write
\[
Z_\Lambda(s)=\sum_{v\in\Lambda\setminus\{0\}}|v|^{-s},
\qquad
F_\Lambda=\mathrm{FP}_{s=d} Z_\Lambda(s),
\qquad
\sigma=\frac{2\pi^{d/2}}{\Gamma(d/2)}=d\omega_d,
\]
where Z denotes meromorphic Epstein continuation, FP the Laurent constant, \(\omega_d\) the volume of the unit d-ball, and \(\psi=\Gamma'/\Gamma\). For \(\mathcal E_s^p(\Lambda,N)\) use exactly the minimal ordered-pair periodic Riesz energy on the unit torus from Hardin–Saff–Simanek Theorem 3.1 (23):
\[
 K_s^p(x,y)=\zeta_\Lambda(s;x-y)-\frac{2\pi^{d/2}}{\Gamma(s/2)(s-d)}.
\tag{1}
\]
At s=d its principal singularity cancels, defining the analytic value there. Here \(\zeta_\Lambda(s;x)=\sum_{v\in\Lambda}|x+v|^{-s}\) continued meromorphically for x∉Λ. For fixed s>0 we minimize over N distinct points modulo Λ. The periodic logarithmic energy \(\mathcal E_{\log}^p\) uses their potential \(\log|x|^{-2}\), equivalently \(2\partial_s K_s^p|_{s=0}\) by their Theorems 3.6–3.7.

**Theorem (critical and all-order quantitative periodic expansion).** Conditional in d=2 on Gaussian universal optimality from OpenAI family 090, and unconditionally in d=8,24 on Cohn–Kumar–Miller–Radchenko–Viazovska's published theorem, as \(N\to\infty\) over all integers,
\[
\begin{split}
\mathcal E_d^p(\Lambda,N)
={}&\omega_d N^2\log N+
N^2 F_A-N F_\Lambda+
N(N-1)\frac{\sigma}{2}\psi(d/2)+R_{d,\Lambda}(N),\\
&0\le R_{d,\Lambda}(N)\le C_{\Lambda,d} N^{2-1/d}.
\end{split}\tag{2}
\]
In particular the critical second coefficient in front of \(N^2\), with kernel normalization (1), is \(F_A+(\sigma/2)\psi(d/2)\), independent of the fixed torus shape. For d=2 this is \(F_A-\pi\gamma\), where γ is Euler's constant. The leading coefficient is \(\omega_d\), as in the original theorem.

For each fixed \(0<s<\infty,\ s\ne d\), put \(C_s=2\pi^{d/2}/[\Gamma(s/2)(s-d)]\). More generally,
\[
\mathcal E_s^p(\Lambda,N)
=N^{1+s/d} Z_A(s)-N Z_\Lambda(s)-N(N-1)C_s+R_{s,\Lambda}(N),
\quad
0\le R_{s,\Lambda}(N)\le C_{\Lambda,d,s} N^{1+(s-1)/d}.
\tag{3}
\]
For the logarithmic normalization just described,
\[
\begin{split}
\mathcal E_{\log}^p(\Lambda,N)
={}&\frac{2\pi^{d/2}}{d}N(N-1)-\frac2d N\log N
+2N(Z_A'(0)-Z_\Lambda'(0))+R_{\log,\Lambda}(N),\\
&0\le R_{\log,\Lambda}(N)\le C_{\Lambda,d}N^{1-1/d}(1+\log N).
\end{split}\tag{4}
\]
In all these formulas the remainders vanish in the compatible cases whenever \(N^{1/d}\Lambda\) is a period sublattice of an orthogonal image of A. In particular they vanish for \(\Lambda=A,N=m^d\), furnishing the exact finite energy formulas in the stated dimensions for the older §3.2 lattice configurations. The minimizer value in that compatible case follows from universal Gaussian optimality; no first result on compatible-period minimizer uniqueness is claimed.

The explicit new part emphasized here is the critical second term for every fixed flat torus and every N, with the stated power remainder; the quantitative all-N remainder at other orders uses the same finite thinning argument. No assertion about arbitrary nonflat compact manifolds, d=4, or a sharp lower bound of the error's order is made.

The source dependencies are:
- Hardin–Saff–Simanek arXiv:1403.7505 Theorem 3.1 and Eq. (23), §3.2, Theorems 3.6–3.7: https://arxiv.org/pdf/1403.7505 .
- Hardin–Saff–Simanek–Su arXiv:1511.01552, *Next order asymptotics for minimal discrete energy on a flat torus*: https://arxiv.org/abs/1511.01552 .
- Cohn, Kumar, Miller, Radchenko, Viazovska, *Universal optimality of the E8 and Leech lattices*, Annals of Mathematics 196 (2022), Theorem 1.4; https://arxiv.org/abs/1902.05438 . Its Gaussian universal optimality is used exactly.
- OpenAI, *Universal optimality of the triangular lattice*, September 23, 2026, Theorem 1.1 and Gaussian comparison (6.6), family 090, primary PDF https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf , formal scope https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/090.md . The input in d=2 is the stated Gaussian theorem; no independent proof or Lean kernel replay is offered.
- Petrache and Serfaty, *Crystallization for Coulomb and Riesz interactions as a consequence of the Cohn–Kumar conjecture*, Proc. Amer. Math. Soc. 148 (2020), Theorem 2 and Corollaries 3–4: prior implication for periodic interactions at subcritical Riesz exponents, explicitly cited by the OAI090 companion; the value inequality and compatible configurations are not the new claims here.
- Dave Goel, *Gruber's Hexagonal Conjecture Holds on Spheres and Fails on Disks*, Hexagon:2612.02883v2, https://hexagonmath.org/pdf/2612.02883v2 : Theorem 1.4(1) gives the critical chordal-energy expansion on every stated extrinsically homogeneous compact submanifold with an o(N²) remainder; its p. 5 discussion identifies the older HSSS17 periodic critical leading-only result. The present theorem instead uses the analytic periodic Ewald kernel with exact HSS normalization and quantitative O(N^{2−1/d}) error; no new manifold theorem is claimed.

## 2. A self-image-corrected Epstein function and its heat comparison

If \(L\subset\mathbb R^d\) is a full-rank lattice of covolume N and \(a_1,\ldots,a_N\) are distinct classes in \(\mathbb R^d/L\), their periodic lift \(\mathcal C=\cup_i(a_i+L)\) has density one. Define for \(\Re s>d\)
\[
 Z_{\mathcal C}(s)=\frac1N
  \sum_{i,j=1}^N\sum_{v\in L}' |a_i-a_j+v|^{-s},
\tag{5}
\]
where only the N terms \(i=j,v=0\) are excluded. In particular images of the same particle in other period cells are included. This self-image convention makes \(Z_{\mathcal C}\) invariant under choice of a larger period cell. For a lattice configuration of covolume one it is exactly that lattice's Epstein zeta. The analytic counterpart of (5), rather than an off-diagonal kernel without self images, permits comparison across different period lattices.

Put
\[
 \Theta_{\mathcal C}(t)=\frac1N\sum_{i,j=1}^N\sum_{v\in L}
              e^{-\pi t|a_i-a_j+v|^2},\qquad t>0.
\]
This is the Gaussian energy per particle with the diagonal origins restored, so the Gaussian universal optimality theorem gives \(\Theta_{\mathcal C}(t)\ge\Theta_A(t)\) for all t>0. The usual equivalence of the infinite centered-ball Gaussian energy and the period-cell Gaussian energy follows by counting each fixed displacement at asymptotic periodic frequency, then dominated convergence for the uniformly summable Gaussian tail over finitely many particle types. It is also explicitly used in the cited family 090 §8.

Poisson summation gives, writing \(L^*\) for the Euclidean dual,
\[
 \Theta_{\mathcal C}(t)=\frac{t^{-d/2}}{N^2}
 \sum_{w\in L^*}e^{-\pi |w|^2/t}
       \left|\sum_{i=1}^N e^{2\pi i w\cdot a_i}\right|^2.
\tag{6}
\]
The zero term is exactly \(t^{-d/2}\). All other terms have exponentially small sum as t↓0, times \(t^{-d/2}\), since L* is a fixed full-rank lattice. As t→∞, all off-origin terms of \(\Theta_{\mathcal{C}}\) decay exponentially because the finitely many cosets of L form a uniformly separated periodic set. Thus \(\Theta_{\mathcal C}(t)-1=O(e^{-ct})\) as t→∞, for fixed C, and \(\Theta_{\mathcal{C}}(t)-t^{-d/2}=O(t^{-d/2}e^{-c/t})\) as t↓0. Identical estimates hold for A. In particular their difference has exponential decay at both endpoints after the indicated power factor.

Mellin integration of the Gaussian shows, for \(\Re s>d\),
\[
 Z_{\mathcal{C}}(s)=\frac{\pi^{s/2}}{\Gamma(s/2)}
        \int_0^\infty(\Theta_{\mathcal{C}}(t)-1)t^{s/2-1}dt .
\]
The integral after subtracting the difference of the two coincident small-t backgrounds continues to all complex s; precisely
\[
 Z_{\mathcal{C}}(s)-Z_A(s)=\frac{\pi^{s/2}}{\Gamma(s/2)}
         \int_0^\infty(\Theta_{\mathcal{C}}(t)-\Theta_A(t))t^{s/2-1}dt.
\tag{7}
\]
The right side is entire (the integral is locally uniformly absolutely convergent for complex s, and \(1/\Gamma\) is entire). This is the meromorphic difference by uniqueness of analytic continuation, so the individual zetas have the same simple pole at d, residue σ. For explicit verification one may split the first Mellin integral at 1, subtract \(t^{-d/2}\) on (0,1), and add \(2/(s-d)\) before multiplying by the prefactor. The remainder is analytic in \(\Re s>0\). Subtracting also -1 gives the pole \(-2/s\) of the integral at zero; the prefactor has simple zero s/2 there, hence
\[
 Z_{\mathcal{C}}(0)=Z_A(0)=-1.
\tag{8}
\]
In particular every fixed density-one periodic C satisfies the three exact inequalities
\[
 \begin{cases}
 Z_{\mathcal{C}}(s)\ge Z_A(s),&s>0,\ s\ne d,\\
 F_{\mathcal{C}}\ge F_A,&s=d\text{ in finite part},\\
 Z_{\mathcal{C}}'(0)\ge Z_A'(0),&\text{logarithmic order}.
 \end{cases}
\tag{9}
\]
The first two follow from nonnegativity in the integral (7) and positivity of the prefactor for real s>0. Differentiating at zero, (8) and the simple zero \(1/\Gamma(s/2)=s/2+O(s^2)\) show that the last difference is half the integral of the nonnegative Gaussian difference against dt/t. This derives the critical lower bound directly and without a new screening theorem.

## 3. A uniformly small lattice strain for every particle number

Choose once and for all positive-orientation basis matrices Q,P of A,Λ, with determinant one. Let \(E=Q^{-1}P\). For sufficiently large fixed K>0 depending only on Q,P,d, let B_N be the integer matrix obtained by rounding each entry of
\((N^{1/d}+K)E\) to a nearest integer. Multilinearity of the determinant, with bounded entrywise rounding errors and the fixed E, gives
\[
 M=\det B_N=(N^{1/d}+K)^d+O_{\Lambda,A,d}((N^{1/d}+K)^{d-1}).
\]
Choose K larger than the uniform rounding-error coefficient divided by d, plus a fixed margin. Then for all sufficiently large N,
\[
 N\le M\le N+C N^{1-1/d};
\tag{10}
\]
M is a positive integer. This argument uses only elementary determinant bounds, not any special norm representation of N. The lattice with basis \(QB_N\) is a sublattice of A of index M, and its basis differs from \(N^{1/d}P\) by a uniformly bounded matrix. Set
\[
 L_N=N^{1/d}\Lambda,\qquad
 T_N=N^{1/d}P(QB_N)^{-1},\qquad
 A_N=T_N A .
\]
Since \((QB_N)^{-1}=O(N^{-1/d})\) in operator norm for these fixed lattice shapes, we have \(T_N=I+O(N^{-1/d})\). By construction \(L_N\subset A_N\), \([A_N:L_N]=M\), and \(A_N\) has covolume N/M. The M classes of \(A_N/L_N\) are a slightly overfilled, slightly strained exact lattice on the desired torus. We will keep only N of these M classes.

We use the following elementary local smoothness fact for Epstein functions of lattices. For fixed real \(s>0,\ s\ne d\), \(Z_B(s)\) is locally Lipschitz (indeed smooth) in a full-rank lattice basis B near any fixed basis; the same holds for \(F_B=\mathrm{FP}_{s=d} Z_B(s)\) and \(Z'_B(0)\). To verify with no uniform-in-s assumptions, let V be its covolume, write the lattice theta \(\Theta_B\), and in its Mellin integral subtract \(V^{-1}t^{-d/2}\) for t∈(0,1). Add the explicit pole term \(2/[V(s-d)]\). For t≥1, derivatives of the theta sum in basis entries are bounded uniformly near a reference invertible basis by \(C t e^{-ct}\) (differentiate each Gaussian; vector norms are comparable to integer norms). For t<1 use Poisson summation
\[
\Theta_B(t)-V^{-1}t^{-d/2}=V^{-1}t^{-d/2}(\Theta_{B^*}(1/t)-1).
\]
Its first basis derivatives are bounded by \(C t^{-d/2-1}e^{-c/t}\), uniformly in that neighborhood; the constant term -1 in the Mellin integral has no basis derivative. These bounds justify differentiation of the regularized integrals by dominated convergence for s near d or any positive s, and near zero after explicitly subtracting the -1 term on (0,1), whose integral is \(-2/s\). Differentiation in s adds harmless log t factors. The Laurent constant at d includes the differentiated prefactor multiplying the explicit simple pole, which is a smooth function of V, so it is also locally Lipschitz. The derivative at zero follows in the same way. Consequently
\[
 Z_{A_N}(s)=Z_A(s)+O(N^{-1/d}),\quad
 F_{A_N}=F_A+O(N^{-1/d}),\quad
 Z'_{A_N}(0)=Z'_A(0)+O(N^{-1/d})
\tag{11}
\]
in the respective orders under discussion.

## 4. Exact random-subset identity

Choose uniformly an N-element subset of the M distinct classes \(A_N/L_N\), and let \(\mathcal C\) be its periodic lift. It has density one. For \(\Re s>d\), the total ordered-pair off-diagonal energy of the M classes, excluding same-class images, is
\(M[Z_{A_N}(s)-Z_{L_N}(s)]\) by (5), since every particle sees the full lattice and its same-class images alone are \(L_N\setminus\{0\}\). Each ordered pair of distinct classes is retained with probability \(N(N-1)/(M(M-1))\). After adding the unchanged N self-image contributions and dividing by N we obtain the exact identity
\[
\mathbb E\,Z_{\mathcal{C}}(s)=
 a_N\,Z_{A_N}(s)+(1-a_N)\,Z_{L_N}(s),
\qquad a_N=\frac{N-1}{M-1}.
\tag{12}
\]
This is a finite expectation over subsets, so it commutes with meromorphic continuation, finite parts and derivatives. The pole check is useful: \(Z_{A_N}\) has residue \(\sigma M/N\), \(Z_{L_N}\) residue \(\sigma/N\), so their weighted residue is exactly σ, as required for density one.

By (10), \(1-a_N=O(N^{-1/d})\), and lattice scaling gives
\[
 Z_{L_N}(s)=N^{-s/d}Z_\Lambda(s),\quad
 F_{L_N}=N^{-1}\left(F_\Lambda-\frac{\sigma}{d}\log N\right),\quad
 Z'_{L_N}(0)=Z'_\Lambda(0)+\frac1d\log N .
\tag{13}
\]
The last identity uses \(Z_\Lambda(0)=-1\), which follows from the same Mellin argument for a lattice. Combining (11)–(13), at each fixed positive s≠d there is at least one N-subset for which \(Z_{\mathcal{C}}(s)\le Z_A(s)+O(N^{-1/d})\); at critical s=d there is one for which \(F_{\mathcal{C}}\le F_A+O(N^{-1/d})\); at log order there is one for which \(Z_{\mathcal{C}}'(0)\le Z_A'(0)+O(N^{-1/d}(1+\log N))\). The subsets can depend on the order; no single simultaneous minimizer is asserted. Each existence follows because a finite average is bounded above, and hence at least one outcome is no greater than the bound. The matching lower bound for every periodic C is (9).

Thus if we minimize over all distinct N classes modulo \(L_N\), we have the two-sided quantitative self-corrected values
\[
\begin{split}
0&\le\inf Z_{\mathcal{C}}(s)-Z_A(s)\le C N^{-1/d}\quad(s>0,s\ne d),\\
0&\le\inf F_{\mathcal{C}}-F_A\le C N^{-1/d},\\
0&\le\inf Z'_{\mathcal{C}}(0)-Z'_A(0)\le C N^{-1/d}(1+\log N).
\end{split}
\tag{14}
\]
In compatible cases \(L_N\subset UA\) for orthogonal U, choose the N classes of UA; their self-corrected zeta equals \(Z_A\) identically. This gives equality of the minima in (14). All lower comparisons in this proof use only the scalar Gaussian universal inequality, so no separate uniqueness claim or strict Fourier minorant is needed for the quantitative expansion.

## 5. Translation back to the original periodic kernel and exact coefficients

Take N points \(x_i\) on the unit torus modulo \(\Lambda\) and lift their rescaled classes \(y_i=N^{1/d}x_i\) modulo \(L_N\) to density one C. At \(\Re s>d\), the original periodic off-diagonal Epstein kernel sum is
\[
\sum_{i\ne j}\zeta_\Lambda(s;x_i-x_j)
=N^{s/d}\big(N Z_{\mathcal{C}}(s)-N Z_{L_N}(s)\big)
=N^{1+s/d} Z_{\mathcal{C}}(s)-N Z_\Lambda(s).
\tag{15}
\]
The same equality holds by meromorphic continuation, keeping self images on the left excluded, as in the source energy. Subtract the configuration-independent ordered-pair normalization in (1) to get the exact source-convention energy for the fixed configuration:
\[
 E_s^p(x_1,\ldots,x_N)=N^{1+s/d} Z_{\mathcal{C}}(s)-
 N Z_\Lambda(s)-N(N-1) C_s.
\tag{16}
\]
For s>0≠d, minimize (16) using the first line of (14), proving (3). The minimum exists since the period torus is compact and the kernel diverges positively at collisions, as is immediate from its Ewald form; an infimum suffices for every step above regardless.

At s=d, expand around s=d:
\[
 C_s=\frac{\sigma}{s-d}-\frac{\sigma}{2}\psi(d/2)+O(s-d),\qquad
 N^{1+s/d}=N^2\left(1+\frac{s-d}{d}\log N+O((s-d)^2)\right).
\]
Both \(Z_{\mathcal{C}}\) and \(Z_\Lambda\) have residue σ (density one, covolume one respectively). The coefficient of \(1/(s-d)\) in (16) vanishes exactly, as \(N^2-N-N(N-1)=0\). The remaining analytic value is
\[
 E_d^p(x_1,\ldots,x_N)
 =\frac{\sigma}{d} N^2\log N+
 N^2 F_{\mathcal{C}}-N F_\Lambda+N(N-1)\frac{\sigma}{2}\psi(d/2).
\tag{17}
\]
Since \(\sigma/d=\omega_d\), minimize using the second line of (14) to get (2). This includes the critical value of the analytic periodic kernel, not an energy with an independently chosen additive constant. The explicit normalization term is important.

For completeness differentiate (16) at zero and multiply by 2, which is exactly the source logarithmic potential \(-2\log|x|\). We have \(Z_{\mathcal{C}}(0)=Z_\Lambda(0)=-1\), and \(C_s'|_{s=0}=-\pi^{d/2}/d\) by \(1/\Gamma(s/2)=s/2+O(s^2)\). Thus
\[
 E_{\log}^p(x_1,\ldots,x_N)=
\frac{2\pi^{d/2}}d N(N-1)-
\frac2d N\log N+2N(Z_{\mathcal{C}}'(0)-Z_\Lambda'(0)).
\tag{18}
\]
Minimize using the third line of (14), proving (4). There is no differentiation of the minimal-energy function with respect to its order; we differentiated the exact fixed-configuration identity, and then optimized that logarithmic energy independently.

## 6. Scope and relation to exact finite optimality

The expansion theorem is for fixed flat torus shape as N varies; the rounding constants can depend on that shape. The universal Gaussian lower bound (9) itself is valid for every period shape, with no such uniformity restriction. The arithmetic question of when the density-one torus \(L_N\) is compatible with an orthogonal image of A can be analyzed separately; compatibility is sufficient for the exact finite value as above. In plane the full periodic Gaussian and completely monotone equality classification is already established by Faulhuber–Petersen, *Uniqueness of the hexagonal lattice's universal optimality*, arXiv:2611.06278, Theorem 1.2(B) and Corollary 1.5, explicitly using the OAI090 auxiliary function construction. Their result is credited, not claimed again. The remarkable Coulomb periodic rigidity and strained-lattice results of *Rigidity of the Abrikosov lattice*, arXiv:2612.10083, likewise address stronger geometric information in their specific potential regime.

The argument here addresses the analytic critical energy and the uniform-in-particle-number expansion by lattice rounding and the exact random-subset identity (12). Its proof of the critical second term is distinct from curved-manifold asymptotics, and the stated upper error orders are not claimed optimal. All assertions in dimensions eight and twenty-four follow from the published universal optimality theorem; those in dimension two are downstream of the explicitly cited OAI Gaussian theorem.
