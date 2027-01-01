# Exact finite monodromy interpolation under parity-time symmetry: arbitrary-order real Floquet exceptional points

## Abstract

For every prescribed period, finite conjugation-invariant list of complex energies, and collection of determinant-one monodromy Taylor jets, we identify the exact algebraic condition for realization by a smooth parity-time-symmetric periodic scalar Schrödinger potential. The condition is the sole involutive identity imposed by parity-time reversal. Every compatible jet is realized, both by a smooth potential vanishing near the two reflection-fixed points and, alternatively, by a trigonometric polynomial with real Fourier coefficients. In particular, at arbitrarily many prescribed real energies we can independently create Floquet eigenvalues of any prescribed algebraic multiplicity and geometric multiplicity one, at any prescribed real quasimomenta (including the periodic and antiperiodic endpoints). At the endpoints, geometric multiplicity two with arbitrary allowed finite Jordan degeneracy orders is also realized. The exact local real-to-nonreal bifurcation count follows from a real analytic coordinate. This extends the general complex monodromy-jet controllability theorem [1] to the genuinely restricted parity-time class, using matrix Hilbert 90 over a finite Artin algebra and the submersion of a real symmetric-space endpoint map. The earlier low-order constructions and the formulation of the high-order question in Borisov–Taimanov [2] are explicitly credited.

## 1. Setting and statement

Fix $T>0$ and consider the scalar problem
$$
-y''+q(x)y=zy,\qquad q(x+T)=q(x),\qquad q(T-x)=\overline{q(x)}.
\tag{1}
$$
The reflection is taken about the origin modulo the period, and both $0$ and $T/2$ are its fixed points. The physical fundamental matrix starts at $0$:
$$
U'(x,z)=\begin{pmatrix}0&1\\q(x)-z&0\end{pmatrix}U(x,z),
\qquad U(0,z)=I,\qquad M(z)=U(T,z).
\tag{2}
$$
Let $z_j$, $1\le j\le s$, be distinct, with a conjugation-invariant list of pairs $(z_j,N_j)$, where $N_j\ge0$ is the desired jet order. Thus each nonreal energy is paired with its conjugate, of the same order. Put
$$
\mathscr R=\mathbb C[z]\big/\big(\prod_j(z-z_j)^{N_j+1}\big),\quad
G=SL_2(\mathscr R),\quad S=\operatorname{diag}(1,-1).
$$
The coefficientwise conjugation $\overline{\phantom a}$ on this algebra is well-defined because the defining polynomial is real. Under the Chinese remainder isomorphism it conjugates coefficients and swaps the conjugate-energy factors; it does not conjugate the formal variable in the real factor. For a holomorphic germ matrix $F$, its conjugate means the class of $\overline{F(\bar z)}$. Define the involutive group automorphism
$$
\tau(B)=S\bar B S.
\tag{3}
$$

**Theorem 1.** A prescribed jet $g\in G$ is the class of $M$ for a smooth potential satisfying (1) if and only if
$$
\tau(g)=g^{-1}.
\tag{4}
$$
Moreover one may choose either of the following regularity conditions:

* $q$ is smooth and vanishes on neighborhoods of $0$ and $T/2$ modulo $T$;
* $q$ is a trigonometric polynomial $\sum_{n=-m}^m c_ne^{2\pi i n x/T}$ with every $c_n$ real (the coefficients for $n$ and $-n$ need not be equal).

No bound on the degree or size of the potential is imposed. These are alternative realizations, not simultaneous conditions.

The same conclusion holds on a non-conjugation-invariant finite list when all specified jets can be extended to a conjugation-invariant list satisfying (4): this is equivalent to the compatibility condition on those conjugate entries that are both present, and the corresponding single-entry condition at real energies. Missing entries are filled by (4).

The analytic source [2, pp. 2--3] notes that there are many known second-order threshold examples in the parity-time-symmetric class, but that higher orders have received little attention. Theorems 2--4 there give the general complex threshold criterion and constructions of orders at least two and three. The theorem above is an exact finite simultaneous interpolation of the whole compatible matrix, not only of the trace, and keeps the spatial parity-time restriction throughout.

## 2. The reflection relation and the half-period transfer

Write $B(z)=U(T/2,z)$ and let $C(z)$ be the transfer from $T/2$ to $T$. For every solution $y(x,\bar z)$ on the first half, the function $v(t,z)=\overline{y(T-t,\bar z)}$ on the second half is a solution by (1), and
$$
(v(t,z),v'(t,z))^t=S\overline{(y(T-t,\bar z),y'(T-t,\bar z))^t}.
$$
Consequently
$$
C(z)=S\overline{B(\bar z)}^{-1}S,\qquad
M(z)=C(z)B(z)=\tau(B(z))^{-1}B(z).
\tag{5}
$$
This identity remains true in $\mathscr R$. Taking $\tau$ proves necessity of (4).

For sufficiency it is enough to show that every compatible $g$ is of the form (5) for a jet $B\in G$. The preceding general finite-jet interpolation theorem [1, Theorem 1] realizes every such $B$ as the half-period transfer from a smooth complex potential $b\in C_c^\infty(0,T/2)$, at the original energies and physical coordinates. Reflecting $b$ by (1) therefore gives a smooth full-period potential identically zero near both seams. The following elementary algebraic step solves the exact remaining obstruction.

## 3. Matrix Hilbert 90 over the finite jet algebra

Put $D=\operatorname{diag}(1,i)$, so $S\bar D=D$ and $S D=\bar D$. Then
$$
D^{-1}\tau(B)D=\overline{D^{-1}BD}.
$$
Conjugating $g,B$ by $D$ reduces the problem to solving
$$
\bar g g=I,\qquad \bar B g=B,\qquad \det B=1.
\tag{6}
$$

On row vectors $v\in\mathscr R^2$ define the real-linear semilinear involution $L(v)=\bar v g$. Indeed $L^2(v)=v\bar g g=v$, and $L(av)=\bar aL(v)$. Let $P(v)=(v+L(v))/2$. We first obtain a basis of two fixed rows in each conjugation orbit of the factors of $\mathscr R$.

For a real energy factor $\mathscr R_j=\mathbb C[w]/(w^{N_j+1})$ with coefficientwise conjugation, the involution modulo $(w)$ has a real fixed space $F\subset \mathbb C^2$ of dimension two: every vector uniquely decomposes as $v=(v+Lv)/2+i(v-Lv)/(2i)$, with both terms before the factor $i$ fixed. A real basis of $F$ is also a complex basis. Lift the two basis vectors as constant rows in the full factor and apply $P$; their reductions remain the original basis. The matrix of the lifted fixed rows is invertible in the local algebra because its determinant has nonzero constant term. 

For a pair of nonreal conjugate factors, write $\mathscr R_j\oplus\mathscr R_{\bar \jmath}$ and use the swapped conjugation. Choose any two independent standard-basis rows as the first components of fixed rows. If a row has first component $v_1$ in $\mathscr R_j$, choose $v_2=\overline{v_1}g_2$ in the conjugate factor, with $\bar v_1$ interpreted via the natural coefficient-conjugating isomorphism between the factors. The other fixed equation is $v_1=\bar v_2 g_1$, which follows from $\bar g_2 g_1=I$. The resulting row matrices are $I$ and $g_2$, both invertible. 

Combining the factor constructions produces an invertible $B_0$ satisfying $\bar B_0g=B_0$. Its determinant $\beta$ is a unit fixed by conjugation since $\det g=1$. Left-multiply $B_0$ by $\operatorname{diag}(\beta^{-1},1)$, fixed under conjugation, to obtain $B$ of determinant one still satisfying (6). Undo the conjugation by $D$. We have proved (5) is onto the compatible set, including nontrivial nilpotent jets and arbitrary conjugate complex-energy pairs. This completes the smooth part of Theorem 1.

## 4. Regularity of the compatible jet manifold and exact trigonometric realization

Write
$$
\mathcal P=\{g\in G:\tau(g)=g^{-1}\},\qquad
F(B)=\tau(B)^{-1}B.
$$
The finite-dimensional complex Lie group $G$ has Lie algebra $\mathfrak g=\mathfrak{sl}_2(\mathscr R)$. Its exponential is a complex analytic local chart at the identity, and $\tau$ acts as a real-linear conjugate-linear involution on $\mathfrak g$, also denoted $\tau$. At $g\in\mathcal P$ put
$$
\sigma_g(X)=\operatorname{Ad}_{g^{-1}}\tau(X).
$$
This is again a conjugate-linear involution: its square equals $\operatorname{Ad}_{g^{-1}\tau(g^{-1})}=I$ using $\tau(g)=g^{-1}$. Near $g$, write $g'=g\exp X$ uniquely for small $X$. Substituting into $\tau(g')=(g')^{-1}$ and taking the local logarithm shows exactly
$$
X\in \mathfrak p_g:=\{X\in\mathfrak g:\sigma_g(X)=-X\}.
\tag{7}
$$
It follows that $\mathcal P$ is a real analytic embedded submanifold of $G$ near every point, of real dimension $\dim_{\mathbb C}\mathfrak g$. There is no component restriction needed: section 3 proved algebraically that every point is in the image of $F$.

At any $B$ with $F(B)=g$, use right variation $B(s)=B\exp(sX)$ for real $s$. Then
$$
F(B(s))=\exp(-s\tau(X))g\exp(sX),\qquad
g^{-1}\frac{d}{ds}F(B(s))\bigg|_{s=0}=X-\sigma_g(X).
\tag{8}
$$
Its image is precisely $\mathfrak p_g$, since it is twice the identity on that real subspace. This explicitly proves $F$ is a submersion at every $B$.

The previous controllability construction [1, §7, first paragraph of the proof of the analytic realization] gives more than a smooth half-period control with prescribed endpoint $B$: it gives an affine family of smooth potentials
$$
b_a=b_0+\sum_{\ell=1}^{n} a_\ell b_\ell,\qquad 
a\in\mathbb C^n,\quad n=\dim_{\mathbb C}\mathfrak g,
$$
all vanishing near both endpoints of the fixed interval $[0,T/2]$, whose endpoint is $B$ at a parameter $a_*$ and whose complex endpoint differential is invertible there. This exact submersion refinement follows from the local inverse amplitude family and fixed initial/final padding used in [1]. In particular parameter real and imaginary parts are free real coordinates. Reflecting this complex half-period family produces a real-affine family of smooth parity-time-symmetric potentials on $[0,T]$. Equations (5) and (8) imply that the full-period matrix endpoint is a real submersion onto $\mathcal P$ at $a_*$. Select a real affine slice of dimension $n$ on which its differential is invertible, using a linear right inverse of that differential. In real parameters $u\in\mathbb R^n$, centered at zero, this family is
$$
q_u=q_0+\sum_{\ell=1}^n u_\ell q_\ell,
\tag{9}
$$
where every fixed $q_\ell$ satisfies (1), and the endpoint at zero is $g$.

The Fourier coefficient of any such periodic smooth scalar function is real:
$$
\overline{c_k}=\frac1T\int_0^T\overline{q(x)}e^{2\pi i k x/T}\,dx
=\frac1T\int_0^T q(T-x)e^{2\pi i k x/T}\,dx=c_k.
$$
Hence the symmetric Fourier truncations of the fixed functions in (9) preserve (1). Denote the corresponding family by $q_{u,m}$. All functions and amplitude derivatives converge uniformly on the period on compact real parameter sets. The solutions of the finite jet matrix ODE and their parameter derivatives converge uniformly with these coefficients: the solution integral equations yield the result by a uniform Gronwall estimate, and the derivative equation is the same linear system with inhomogeneous term $(\partial_{u_\ell}A)U$. On a fixed compact parameter neighborhood, its coefficients, derivatives and solutions are uniformly bounded because the jet algebra is finite-dimensional. The endpoint maps consequently converge in $C^1$.

Each truncated endpoint lies in the same compatible set by (5), so compose these maps with the real analytic coordinate chart (7) near $g$. Call the coordinate maps $f$ and $f_m$, with $f(0)=0$ and $A=f'(0)$ invertible as a real linear operator. Choose a small closed Euclidean ball about zero within the coordinate domains. After reducing the radius and taking $m$ large, one has
$$
\sup_{\|u\|\le r}\|I-A^{-1}f_m'(u)\|\le 1/2,\qquad
\|A^{-1}f_m(0)\|\le r/2.
$$
The map $u\mapsto u-A^{-1}f_m(u)$ carries this ball into itself and contracts distances by $1/2$, by integrating the derivative on line segments. Its fixed point gives $f_m(u)=0$ exactly, so the trigonometric polynomial has the prescribed jet $g$. This proves the analytic part of Theorem 1, without approximating the target jet or imposing nonexistent holomorphic freedom on a real constraint.

## 5. Arbitrary real Floquet exceptional-point orders

Let $\Delta(z)=\operatorname{tr}M(z)$. Equation (4) implies $\Delta(z)=\overline{\Delta(\bar z)}$ for every parity-time-symmetric potential, because trace equals the trace of the inverse for determinant-one two-by-two matrices. On real energies the Taylor coefficients are therefore real. Conversely Theorem 1 realizes arbitrary finite real Taylor jets of $\Delta$ at real energies, and arbitrary compatible complex trace jets at conjugate nonreal energies. To see this, in the conjugated group of Section 3 choose, for any desired trace jet $d$ fixed by the algebra conjugation,
$$
C=\begin{pmatrix}d/2&i\\i(1-d^2/4)&d/2\end{pmatrix}.
\tag{10}
$$
It has determinant one, $\operatorname{tr}C=d$, and $\bar C=C^{-1}$. The physical matrix is $g=DCD^{-1}$, which satisfies (4). At every energy the off-diagonal entry is nonzero, so when the Floquet multiplier is repeated the matrix is not scalar.

For a unit modulus multiplier $\mu=e^{i\theta}$, $\theta\in\mathbb R$, let $H_\theta$ be the differential operator on $[0,T]$ with boundary conditions
$$
y(T)=\mu y(0),\quad y'(T)=\mu y'(0).
$$
It has compact resolvent on the finite interval. Its characteristic determinant is
$$
\det(M(z)-\mu I)=\mu(2\cos\theta-\Delta(z)).
\tag{11}
$$
The order of a zero of this determinant is its algebraic eigenvalue multiplicity. This follows from variation of constants: the forcing equation solves the interior ODE with initial coordinates and a particular solution, and the boundary equations reduce to the analytic two-dimensional pencil $M(z)-\mu I$. Equivalently, its root chains correspond to the Taylor coefficients of solutions of the ODE with polynomial initial coordinates satisfying the boundary equations to the requisite order. Finite analytic Smith reduction of the pencil gives the sum of the lengths of the resulting chains as the determinant order. This standard regular boundary-value fact is also used in [1, §§5–6]. The geometric multiplicity is $\dim\ker(M(z)-\mu I)$ at the energy. For $\mu\ne\pm1$ the two eigenvalues of $M$ are distinct, so the geometric multiplicity is one. For $\mu=\pm1$ the nonzero off-diagonal entry in (10) ensures the same.

**Corollary 2.** Fix any finite list of distinct real energies $E_j$, any real Floquet phases $\theta_j$, any positive integers $m_j$, and any nonzero real numbers $a_j$. There is a single smooth parity-time-symmetric potential of period $T$ (alternatively a trigonometric polynomial with real coefficients) for which
$$
\Delta(E_j+w)=2\cos\theta_j+a_jw^{m_j}+O(w^{m_j+1}).
\tag{12}
$$
At the energy $E_j$ the operator $H_{\theta_j}$ has algebraic multiplicity exactly $m_j$ and geometric multiplicity one. For $m_j\ge2$ this is an exceptional point of that order, i.e. one Jordan chain of length $m_j$. This conclusion applies to $\theta_j=0,\pi$ and arbitrary interior phases alike.

Indeed prescribe (10) in the product of the real local jet factors with $N_j=m_j$ and the trace jets in (12). The full controllability conclusion and (11) give the result.

The same method at a nonreal energy $z_j$ permits both arbitrary complex nonzero $a_j$ and arbitrary positive $m_j$, with conjugate data at $\bar z_j$ and the same value $2\cos\theta_j$. The conjugate-pair requirement is intrinsic to (1), not an additional restriction on the choice of the independent data.

For the repeated-multiplier case $\mu=\pm1$ one can instead produce geometric multiplicity two. Let $w=z-E_j$ be real formal variable at a real energy, and prescribe $m\ge2p$ and $p\ge1$. The conjugated matrix jet
$$
C=\mu\exp\!\left(i(w^p E+b w^{m-p} F)\right),\qquad
E=\begin{pmatrix}0&1\\0&0\end{pmatrix},\quad
F=\begin{pmatrix}0&0\\1&0\end{pmatrix},
\tag{13}
$$
with any nonzero real $b$, satisfies $\bar C=C^{-1}$ and has $C(0)=\mu I$. The square of the exponent equals $-b w^mI$. Hence its trace is $2\mu-\mu b w^m+O(w^{2m})$, and the least order of any entry of $C-\mu I$ is precisely $p$. The same least order holds for $g-\mu I$. The two analytic Smith invariant factors of $M-\mu I$ consequently have orders $p$ and $m-p$ (the least entry order and the determinant order determine them). The boundary eigenvalue has exactly two Jordan chains of those lengths, including equal-length chains when $m=2p$. This explicitly realizes all positive two-chain lengths, up to interchange. It imposes no geometric multiplicity two condition on nonexceptional Floquet phases, where that would be impossible. In the nonreal-energy version of (13) the coefficient at the conjugate factor is filled using (4), and the same orders hold at both.

All constructions can be combined simultaneously: each local target is independent on real factors or paired as specified on nonreal factors, and Theorem 1 realizes their product.

## 6. Exact local real-to-complex bifurcation counts

At a real exceptional point of (12), choose a sufficiently small complex neighborhood of $w=0$. Since $\Delta$ is real under conjugation,
$$
\Delta(E_j+w)-2\cos\theta_j=a_jw^{m_j}h(w),\qquad h(0)=1,\quad h(\bar w)=\overline{h(w)}.
$$
The analytic branch $h^{1/m_j}$ near 1 is nonzero and real positive on a short real interval. The real analytic inverse coordinate $s=w h(w)^{1/m_j}$ is biholomorphic near zero, with derivative 1 there. It preserves the nearby real axis in both directions. The characteristic equation at every nearby real phase $\theta$ becomes exactly
$$
s^{m_j}=\frac{2\cos\theta-2\cos\theta_j}{a_j}.
\tag{14}
$$
For sufficiently small phase differences with nonzero right side, all $m_j$ roots are distinct and lie in the coordinate disk, and they exhaust the spectrum in a fixed sufficiently small neighborhood of $E_j$ (by the characteristic determinant, or Rouché's theorem on the fixed boundary). They are algebraically simple. If $m_j$ is odd, exactly one of them is real. If $m_j$ is even, exactly two are real when the right side is positive, and none when it is negative. The remaining roots occur in nonreal conjugate pairs.

At an interior phase, $0<\theta_j<\pi$, the right side changes sign transversely since $-2\sin\theta_j/a_j\ne0$. Thus for every even order there is an exact local two-real-to-zero-real transition (or the reverse, determined by $a_j$), along with the other nonreal roots. An interior phase in $(-\pi,0)$ or a phase differing by a multiple of $2\pi$ is interpreted by the same formula. At endpoints $\theta_j=0,\pi$ the first nonvanishing term is $-\cos(\theta_j)(\theta-\theta_j)^2/a_j$, and the sign is the same on both sides. Either even-order scenario is available by choosing the sign of $a_j$. The local leading root scale is $|\theta-\theta_j|^{1/m_j}$ at nonexceptional phases and $|\theta-\theta_j|^{2/m_j}$ at the endpoints, with nonzero coefficients from (14). These are exact local Floquet spectral statements, not a claim about eigenvalues of a whole-line $L^2$ operator or all bands globally.

For an independently prescribed small *real trace perturbation* at a fixed phase, the same real-root count can be engineered within the finite-jet endpoint family. More specifically, in (10) replace the trace jet in (12) by $2\cos\theta_j+\delta+a_jw^{m_j}$ with real parameter $\delta$. The local smooth real inverse endpoint family (9), whose derivative is invertible at the canonical matrix target, realizes the perturbed matrix jets for small $\delta$. This provides a real analytic family of smooth parity-time potentials. Near the chosen energy its exact determinant has constant term proportional to $\delta$, no powers $w,\dots,w^{m_j-1}$, and the same nonzero degree-$m_j$ coefficient. Factoring the higher terms and taking the same local analytic root coordinate, now depending on $\delta$, gives $s^{m_j}=-\delta/a_j$ and the exact root count as above. Thus the local splitting can also be parameterized by actual small parity-time-symmetric potential perturbations at fixed boundary phase, without varying the phase. This construction uses the local right inverse furnished by the real submersion argument and does not assume all nearby potential families unfold generically.

## 7. Scope and sources

The matrix identity (5) itself is classical and supplies the usual reality of the Hill discriminant for a parity-time-symmetric periodic potential; Jones [3, Eqs. (9)--(13)] writes out the corresponding half-period component formulas at real energies, which are the real-axis form of (5). The new assertion is the exact sufficiency of its full finite jet compatibility condition, at arbitrary prescribed period, using half-period controllability plus the finite-algebra solution (6). The unrestricted complex half-period controllability and its affine-family submersion are imported in full from the previously independently audited theorem [1]. The argument here does not re-prove those results or claim that unrestricted complex control alone preserves parity-time symmetry. The proof of (6)--(8) is needed to handle all compatible matrices exactly and to perform the symmetry-preserving analytic approximation.

The classic fact that real-valued periodic Schrödinger potentials have only the familiar restricted multiplicities is not contradicted: all constructed Fourier coefficients are real, but unless the coefficients match at opposite frequencies the potential itself is complex. No fixed amplitude, variation or Fourier-degree budget is claimed. Nor is a prescribed global spectrum claimed.

Borisov--Taimanov [2], published November 28, 2026, explicitly discuss the higher-order degeneration question and give a general necessary-and-sufficient analytic chain criterion and broad classes of lower-order complex potentials. Their examples and classical parity-time second-order thresholds are prior. The result here realizes every finite compatible full matrix jet, including simultaneously arbitrarily high parity-time-symmetric thresholds at prescribed real energies and phases, without requiring a preselected function solving the chain criterion. The classical relation between determinant degeneracy and Jordan chains, and the real-root normal form in Section 6 once a jet is prescribed, are not new independent principles.

References:

[1] *Exact simultaneous finite monodromy-jet controllability for complex Hill operators*, independently audited preceding manuscript, Theorem 1 and §7, immutable repository snapshot https://github.com/blakestone-x/math/blob/974d75620b5d26e49c9ad2f90d969a074f3c2ed3/Mathematical-Physics/WeikardChenLin-HillOperators-ArbitraryFiniteMonodromyJetControllability-FixedPeriod-SimultaneousSpectralMultiplicities-20270101/paper.md .

[2] D. I. Borisov and I. A. Taimanov, *Nonclassical thresholds in the essential spectrum of a one-dimensional periodic Schrödinger operator*, Journal of Inverse and Ill-posed Problems (2026), DOI 10.1515/jiip-2026-0194, https://www.degruyterbrill.com/document/doi/10.1515/jiip-2026-0194/html . Direct source, especially higher-order motivation on pp. 2--3 and Theorems 2--4.

[3] H. F. Jones, *The Floquet method for PT-symmetric periodic potentials*, Acta Polytechnica 54 (2014), 122--123, https://doi.org/10.14311/AP.2014.54.0122 . Actual full paper, Eqs. (9)--(13) derive the half-period component formulas, real off-diagonal monodromy entries and conjugate diagonal entries at real energy. These are precisely the real-axis necessity in (4)--(5), not the compatible-jet sufficiency proved here.

[4] I. Mandal and E. J. Bergholtz, *Symmetry and higher-order exceptional points*, Physical Review Letters 127 (2021), 186601, https://doi.org/10.1103/PhysRevLett.127.186601 . Related finite-dimensional symmetry and high-order exceptional-point mechanisms (including third-order PT symmetry); no finite-dimensional first high-order EP claim is made.

## Review scope

Direct current searches for parity-time-symmetric periodic Schrödinger arbitrary-order exceptional points, finite monodromy-jet interpolation and prescribed discriminants returned the earlier complex Borisov--Taimanov criterion and low-order constructions, finite-dimensional matrix exceptional points, special Mathieu/QES potentials, classical parity-time secular reality and Floquet theory, but no matching full compatible finite jet theorem. Cached WRS (14,045 records) and AIRR (5,212 records) broad same-phrase and spectral-operator cross-alias search returned zero relevant exact records. The exact symbolic auxiliary diagnostic `BorisovTaimanov-PTSymmetricHill-ExactJetHilbert90SmithOrdersDiagnostic-20270101.py` gave PASS for 24 trace/involution targets, 100 two-chain truncated determinant and entry-order cases, and 9 fixed-row Hilbert-90 examples. This is an algebraic cross-check only. Two independent cold mathematical reconstructions checked the exact reflected transfer, fixed-row Hilbert 90 over real local and conjugate-pair factors, determinant normalization, compatible manifold and real submersion, symmetry-preserving Fourier contraction, trace/Smith multiplicity and real analytic root splitting. The final live WRS index (14,045 records) and AIRR index (5,298 records) had no matching PT-periodic full compatible finite-jet theorem under broad monodromy, interpolation, Floquet and exceptional-point aliases. The fresh recursively enumerated own repository tree at f3996246 returned no matching PT monodromy or Borisov–Taimanov result; the unrestricted complex monodromy theorem [1] is an explicitly credited, mathematically essential prior result. Direct actual Borisov–Taimanov and Jones primary texts and their precise earlier contributions are credited above.
