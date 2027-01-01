# The complete rational-affine-dependent Beatty rigidity theorem

## Exact finite prime-power defects for ordinary multiplicativity and full rigidity for complete multiplicativity

Blake Stone — January 1, 2027

## Abstract

We classify every pair of complex unimodular ordinary multiplicative functions whose values along two positive irrational Beatty slopes of irrational ratio agree up to a constant in absolute logarithmic mean, when the two slopes and 1 are rationally dependent. Writing the dependency in primitive form \(D\beta=A\alpha+B\), with \(D>0\) and nonzero integers \(A,B\), both functions are a common Archimedean twist times multiplicative periodic defects depending only on the gcd with \(|B|\). We give an explicit finite necessary-and-sufficient compatibility test for those defects, using the exact attainable Beatty residue pairs. In particular if either function is completely multiplicative then both are the same pure twist. Together with the companion independent-slope and rational-base results, this proves the natural repaired complete-multiplicative form of Kátai's general irrational-ratio Beatty rigidity conjecture, for all positive slopes with irrational ratio. The ordinary multiplicative form has genuine finite periodic counterexamples, which we classify exactly. The principal new device is a signed rational-affine carry construction with prescribed target branch, amplified across coprime prime moduli inside each fixed residue class; this handles negative as well as positive coefficients in the dependence relation.

## 1. The classification

Throughout \(f,g:\mathbb N\to\mathbb T\) are ordinary coprime-multiplicative functions normalized by \(f(1)=g(1)=1\). The constant-relation hypothesis is
\[
 \frac1{\log X}\sum_{n\le X}
 \frac{\left|g(\lfloor\beta n\rfloor)-C f(\lfloor\alpha n\rfloor)\right|}{n}
 \longrightarrow0 . \tag{1}
\]
Ignore finitely many indices where an argument is zero. As always \(|C|=1\) follows from (1).

Assume first that both positive slopes \(\alpha,\beta\) are irrational, their ratio is irrational, and \(1,\alpha,\beta\) are rationally dependent. There is then a primitive integer relation
\[
 D\beta=A\alpha+B,\qquad D>0,\qquad A B\ne0,\qquad \gcd(D,A,B)=1.
 \tag{2}
\]
Indeed each coefficient must be nonzero under these assumptions, and after clearing denominators the relation is unique up to overall sign. Let \(P=|B|\), and define the finite integer set
\[
 {\cal I}=\mathbb Z\cap(\min(A,0)-D,\max(A,0)).
 \tag{3}
\]
For residues \(u,v\in\mathbb Z/P\mathbb Z\), call \((u,v)\) allowed if
\[
 Dv-Au\equiv c\pmod P
       \quad\text{for some }c\in{\cal I}. \tag{4}
\]
For \(P=1\) there is a single residue, which is allowed. A \(P\)-defect is an ordinary unimodular multiplicative function \(h\) of the form
\[
 h(n)=\prod_{p^e\parallel P} h_p(\min(v_p(n),e)),\qquad
 h_p(0)=1,\quad |h_p(j)|=1\ (1\le j\le e).
 \tag{5}
\]
It is \(P\)-periodic, so its value on a residue \(u\) is well-defined; in particular the zero residue uses value \(h(P)\), not a value at the integer zero.

**Theorem 1.** Under the dependent irrational-slope hypotheses of (2), condition (1) holds if and only if there exist a real \(t\) and two \(P\)-defects \(h_f,h_g\) such that
\[
 f(n)=n^{it}h_f(n),\qquad g(n)=n^{it}h_g(n), \tag{6}
\]
and, for every allowed residue pair (4),
\[
 h_g(v)=C(\alpha/\beta)^{it}h_f(u). \tag{7}
\]
This is a finite necessary-and-sufficient system in the \(\sum_{p^e\parallel P}e\) local unit parameters of each function. Every such solution even satisfies the original pointwise absolute error tending to zero. If either \(f\) or \(g\) is completely multiplicative, (7) forces both defects to be one, so \(f=g=n^{it}\) and \(C=(\beta/\alpha)^{it}\).

The preceding rational-difference companion is an explicit simplification of this theorem when \(A=D\): integral difference \(q\) admits exactly common \(Q=|q|\)-defects, while nonintegral rational difference admits none. The general finite test is not asserted to have the same simplification when \(A\ne D\). For example, if \(\alpha+\beta=2\) and both are positive irrational, then \(D=1,A=-1,B=2,P=2\); their floor residues have opposite parity. The ordinary multiplicative parity defect \(h(n)=(-1)^{\mathbf1_{2\mid n}}\) satisfies (1) with \(f=g=h\) and \(C=-1\). Here the constant need not equal the twist ratio until complete multiplicativity is imposed.

The direct historical source is I. Kátai, *Some old and new problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI 10.71352/ac.55.133, §9 Conjecture 7 p.148, https://ac.inf.elte.hu/Vol_055_2023/doi/133_55.pdf . It asks for rigidity when \(\alpha/\beta\) is irrational, with a same-function relation, and explicitly asks for the \(\sqrt3\) case with base 1. The survey literally allows disk-valued functions and its logarithmic display is signed rather than absolute. The natural repaired unimodular absolute-logarithmic form is the hypothesis in the earlier Kátai–Phong complete-multiplicative \(\sqrt2\) theorem and in our companion all-irrational rational-base and independent-slope theorem. The literal unrepaired ordinary/signed/disk assertions have counterexamples, some elementary and others due to rational dependencies. Our result is an exact classification for the stated repaired condition, not a proof of the false literal conjecture.

## 2. Established Bohr transfer and folded shifted-gap rigidity

We recall the two precise lemmas established or imported in the preceding companion manuscripts, including the arguments needed here.

First, Frantzikinakis–Host, arXiv:1804.08556v3, Corollary 1.4, gives
\[
 \frac1{\log X}\sum_{m\le X}
 \frac{e(\vartheta m)\prod_i F_i(m+b_i)}m\longrightarrow0
\]
for complex disk-valued multiplicative functions, any fixed integer shifts (including coincidences), and irrational \(\vartheta\). The same holds with arbitrary fixed positive-integer affine slopes \(F_i(a_i m+b_i)\) for unit-modulus ordinary multiplicative factors, as proved in the companion: for complete factors multiply each form by a fixed integer to unify slopes and use the finite additive Fourier expansion of the resulting residue restriction. For ordinary factors use completely multiplicative proxies with identical prime values, restoring finitely many prime-power corrections modulo a fixed period after truncating valuations; the discrepancy outside primes up to \(Y\) has logarithmic upper proportion \(O(\sum_{p>Y}p^{-2})\) on fixed affine forms, while finite-prime valuation truncation errors tend to zero. Take limits with each cutoff fixed before increasing it. This yields the affine irrational-frequency cancellation.

Consequently if \(E(m)\) is a finite linear combination of products of such fixed affine factors and constants, and \({\cal B}=\{m:\{\vartheta m+c\}\in J\}\) with nonempty interval \(J\) on the circle and irrational \(\vartheta\), then
\[
 \frac1{\log X}\sum_{m\le X}
       \frac{E(m)(\mathbf1_{\cal B}(m)-|J|)}m\longrightarrow0 .
 \tag{8}
\]
Indeed approximate the interval indicator by trigonometric polynomials in torus \(L^1\); ordinary equidistribution and partial summation control the approximation error and the nonconstant frequencies vanish by the preceding cancellation. In particular if a squared unimodular affine-product difference has zero restricted logarithmic mean on a positive interval Bohr set, the unrestricted mean of that same squared difference is zero. We also use this statement within a fixed arithmetic progression by parameterizing the progression itself with a positive integer variable. This is the FH input and the established Bohr-correlation framework of Teräväinen–Walker, not a new general cancellation theorem.

Second, Klurman, arXiv:1603.08453v1, Proposition 5.5, states that an ordinary unimodular multiplicative function with vanishing logarithmic squared consecutive gap is identically \(n^{it}\). For any such ordinary \(G\) and positive integer \(P\) define its folded function
\[
 G_P(m)=G(Pm)/G(P).
 \tag{9}
\]
This is again ordinary multiplicative: writing \(e_p=v_p(P)\), its prime-power values are \(G_P(p^j)=G(p^{e_p+j})/G(p^{e_p})\), whose coprime product is exactly (9). If \(G_P\) has vanishing logarithmic squared consecutive gap, Klurman yields \(G_P(m)=m^{it}\) exactly. The displayed prime-power identity then shows \(G(n)=n^{it}h(n)\) with a \(P\)-defect \(h\) of form (5). We will obtain the consecutive-gap condition for this folded function directly, rather than require a gap condition at every residue of the original \(G\).

## 3. Prescribing the rational-affine target carry branch

We prove \(g(n)=n^{it_g}h_g(n)\) with a \(P\)-defect, by producing the folded gap for \(g_P\). The same argument will apply to \(f\) upon swapping the slopes.

Write
\[
 x=\lfloor\alpha n\rfloor,\quad u=\{\alpha n\},\quad
 m=\lfloor\beta n\rfloor,\quad v=\{\beta n\}.
\]
The exact relation (2) implies
\[
 Dm-Ax-Bn=Au-Dv=:c\in\mathbb Z. \tag{10}
\]
As the fractional parts lie strictly in \((0,1)\), every such \(c\) lies in \({\cal I}\).

Put \(g_0=\gcd(|A|,P)\); this symbol is a positive integer, not the function \(g\). Choose an integer \(c_*\) divisible by \(g_0\) and a nonempty open interval \(V_*\subset(0,1)\) such that
\[
 0<(Aw-c_*)/D<1\quad(w\in V_*).
 \tag{11}
\]
This is always possible. If \(A>0\), choose \(c_*=0\) and a sufficiently small positive open interval of \(w\). If \(A<0\), choose \(c_*=-g_0\), and take \(w\) strictly below and sufficiently close to \(g_0/|A|\), which belongs to \((0,1]\). Then \(Aw-c_*=g_0-|A|w\) is positive and less than \(D\); choose a nonempty open interval there. In both cases shrink to an interval whose closure lies inside the strict inequalities. The negative-\(A\) rule is important: taking the same zero branch in both signs would fail.

Fix a sufficiently large prime \(k\) not dividing \(ADBP\). Since \(\gcd(Ak,P)=g_0\), choose an integer \(x_0\), considered modulo \(PD\), satisfying
\[
 Akx_0+c_*\equiv0\pmod P.
\]
There is a residue \(r_*\bmod D\) such that
\[
 Akx_0+Br_*+c_*\equiv0\pmod{DP}. \tag{12}
\]
Indeed the expression \(Akx_0+c_*\) is divisible by \(P=|B|\); after division by \(P\), the coefficient \(B/P\) of \(r_*\) is \(+1\) or \(-1\), hence invertible modulo \(D\).

Choose the base index residue \(n_0=0\bmod D\) (we may use the representative \(n_0=0\)). We seek base states with \(x\equiv x_0\bmod PD\), \(n\equiv n_0\bmod D\). There exists an open subinterval \(J\subset(0,1)\) on which the branch
\[
 c_0=D\left\lfloor (Ax_0+Bn_0+Au)/D\right\rfloor
                   -Ax_0-Bn_0 \tag{13}
\]
is constant and satisfies \(0<(Au-c_0)/D<1\). Its discontinuities are a finite set of endpoints of intervals. Only finitely many choices of \(x_0\bmod D,n_0\bmod D\) occur, so for each one fix in advance such a branch interval with compact closure in the strict domain. The length of the chosen intervals has a common positive lower bound independent of \(k\). Let \(J'\) be a smaller interior subinterval of \(J\) of uniformly positive length.

Choose consecutive shifts \(s\) in the residue class
\(
 s\equiv r_*-kn_0\bmod D
\)
such that \(-\alpha s/k\in J'\). For all sufficiently large \(k\), uniformly in the finitely many intervals chosen above, these contain a consecutive progression with step \(D\) and between \(c_1 k\) and \(k/2\) terms for a fixed \(c_1>0\) depending only on \(\alpha,A,D\) and those chosen intervals. This follows because the real interval of possible \(s\) has length \(k|J'|/\alpha\) and a fixed positive fraction of its integers lie in the required progression. If necessary shorten the progression to ensure the upper length bound. All such shifts are negative, because \(J'\subset(0,1)\).

For each selected \(s\) restrict the base fractional part \(u\) to the interval
\[
 I_{k,s}=\{(w-\alpha s)/k:w\in V_*\}\subset J. \tag{14}
\]
Its length is \(|V_*|/k>0\) for fixed \(k,s\), and the inclusion follows from the interior margin of \(J'\) for large \(k\). Then
\(k u+\alpha s=w\in V_*\subset(0,1)\), so
\[
 \lfloor\alpha(kn+s)\rfloor=kx .
 \tag{15}
\]
Also \(v=(Au-c_0)/D\) by (10), (13). The target \(\beta\)-carry becomes
\[
 k v+\beta s=(Aw+Bs-kc_0)/D
     = j(s)+(Aw-c_*)/D,\qquad
 j(s)=\frac{Bs+c_*-kc_0}{D}. \tag{16}
\]
The number \(j(s)\) is an integer. To verify, \(c_0\equiv-Ax_0-Bn_0\bmod D\) by (13); hence the numerator in (16) is congruent to
\(B(s+kn_0)+Akx_0+c_*\equiv Br_*+Akx_0+c_*\equiv0\bmod D\)
by the chosen residue of \(s\) and (12). By (11), the residual in (16) is strictly between zero and one. We conclude
\[
 \lfloor\beta(kn+s)\rfloor=km+j(s),\qquad
 D(km+j(s))=Akx+B(kn+s)+c_* . \tag{17}
\]
The last equality follows either from multiplying (16) and (10), or directly from the target fractional branch. By \(x\equiv x_0\bmod PD\), \(n\equiv n_0\bmod D\), and (12), the right side is divisible by \(DP\). Thus
\[
 P\mid km+j(s),\qquad j(s+D)-j(s)=B. \tag{18}
\]
We have constructed an entire progression of shifted dilations whose first argument has no carry, while the second argument lies **on the multiples of \(P\)** and its carry increments by the signed \(B\). The branch construction is valid at either sign of \(A\) and \(B\).

## 4. Bohr transfer on one fixed arithmetic progression of the base labels

Let
\[
 M=|A|PD,\qquad m_0=(Ax_0+Bn_0+c_0)/D.
 \tag{19}
\]
The latter is an integer by (13), and may be used as a residue representative even if it is negative. Importantly \(M\) is fixed independently of the prime \(k\); only the representative \(m_0\), the selected branch and the shifts may depend on \(k\).

If \(m\equiv m_0\bmod M\), \(n\equiv n_0\bmod M\), then
\[
 Dm-Bn-c_0\equiv Ax_0\pmod M.
\]
Consequently the integer \(x=(Dm-Bn-c_0)/A\) is well-defined and satisfies \(x\equiv x_0\bmod PD\). If also \(v=\beta n-m\) lies in the nonempty open interval
\[
 J_{k,s}^{(\beta)}
  =\{(Au-c_0)/D:u\in I_{k,s}\}\subset(0,1),
 \tag{20}
\]
then \(m=\lfloor\beta n\rfloor\) and \(\alpha n=x+(Dv+c_0)/A\), so \(x=\lfloor\alpha n\rfloor\) and \(u\in I_{k,s}\). This works as well for \(A<0\), when the endpoints of the interval (20) are in reverse order.

For every residue \(h\bmod k\) of the variable \(l\) in \(m=m_0+M l\), we now choose \(n\equiv n_0\bmod M\) meeting (20) and satisfying \(k\nmid x\) on a positive Bohr set of \(l\) in that residue. Fix \(l=kL+h\), so \(m\) has a fixed residue modulo \(k\). Since \(k\) is prime not dividing \(A B\), the congruence \(x=(Dm-Bn-c_0)/A\not\equiv0\bmod k\) forbids exactly one residue of \(n\bmod k\). Choose any other residue. By \(k\nmid M\), combine this with \(n\equiv n_0\bmod M\) into a residue \(n\equiv r\bmod Mk\).

Here is the exact inverse Beatty construction. Choose a nonnegative integer \(j\) for which \((j\beta,(j+1)\beta)\) meets \(J_{k,s}^{(\beta)}\) in a nonempty interval. Such a \(j\) exists because the open consecutive intervals cover \((0,\infty)\) except for their endpoints. Put
\[
 n=\lfloor m/\beta\rfloor+1+j .
\]
Then \(\beta n-m=\beta(j+1-\{m/\beta\})\); there exists a nonempty open interval \(J_1\subset(0,1)\) of \(\{m/\beta\}\) making this quantity belong to (20). Choose \(r_1\in\{0,\ldots,Mk-1\}\) with \(r_1+1+j\equiv r\bmod Mk\). The condition
\[
 \{m/(\beta Mk)\}\in(r_1+J_1)/(Mk) \tag{21}
\]
enforces \(\lfloor m/\beta\rfloor\equiv r_1\bmod Mk\) and \(\{m/\beta\}\in J_1\). Since \(m=m_0+M(kL+h)\), it is a positive-length interval Bohr constraint on \(\{L/\beta+c_1'\}\), with irrational frequency \(1/\beta\). Hence this set of \(L\) has positive ordinary and logarithmic density, and all its chosen \(n\) meet the desired requirements. The construction also covers \(\beta<1\), since we used an arbitrary inverse offset \(j\), not just the first inverse candidate.

On this set \(n\asymp L\) for fixed \(k,s,h\) and the mapping from \(L\) to \(n\) is injective, since \(\lfloor\beta n\rfloor=m=m_0+M(kL+h)\) identifies \(L\). Let \(d(n)\) denote the nonnegative absolute error in (1). The logarithmic means of \(d(n)\) and \(d(kn+s)\) both vanish, the latter because the map \(n\mapsto kn+s\) is injective with comparable weights at fixed \(k,s\). Since \(k\nmid x\), ordinary multiplicativity and (15),(17) yield
\[
 |g(km+j(s))-f(k)g(m)|\le d(kn+s)+d(n).
 \tag{22}
\]
The unit bound converts this to a vanishing logarithmic squared mean on (21), as above by comparison of weights and injection. The squared error is a finite linear combination of constants and fixed affine products in \(L\), with positive integer coefficients of \(L\). Therefore (8) removes the Bohr restriction and gives zero unrestricted mean over \(L\). Doing this separately for each \(h\bmod k\), and summing the finitely many nonnegative means, establishes
\[
 \frac1{\log X}\sum_{l\le X}
  \frac{|g(k(m_0+Ml)+j(s))-f(k)g(m_0+Ml)|^2}{l}
        \longrightarrow0 . \tag{23}
\]
This holds for every selected \(s\). The auxiliary \(k\)-residue restrictions have all been removed, leaving only the fixed modulus \(M\). The residue \(m_0\) in that modulus may change with \(k\), without affecting any later inference.

## 5. A full folded gap by Chinese-remainder amplification

For two consecutive selected shifts \(s,s+D\), (23) and the squared triangle bound yield the zero logarithmic squared mean over \(l\) of
\[
 g(k(m_0+Ml)+j(s)+B)-g(k(m_0+Ml)+j(s)).
\]
By (18) both arguments are multiples of \(P\). Let \(K_0=M/P=|A|D\), a fixed positive integer. Their first argument divided by \(P\) is
\[
 kK_0l+b_{k,s},\qquad b_{k,s}=(km_0+j(s))/P\in\mathbb Z ,
\]
and the second divided argument differs by \(B/P=\pm1\). Since \(g_P(m)=g(Pm)/g(P)\) is unimodular, we have proved zero logarithmic squared mean of its consecutive gap on the residue class \(b_{k,s}\bmod kK_0\) if \(B>0\), and \(b_{k,s}-1\bmod kK_0\) if \(B<0\), after translating the gap to positive length one. Comparability of weights under the affine variable change justifies this statement precisely.

As \(s\) runs through the selected progression except its last term, the integers \(b_{k,s}\) run through a consecutive integer interval in either ascending or descending order by (18), of length at least \(c_2 k\) for a fixed \(c_2>0\), and less than \(k\) for large \(k\). Thus the good classes are distinct modulo \(kK_0\). More strongly, for each fixed residue \(r\bmod K_0\), the interval includes at least \(c_3 k\) representatives congruent to \(r\bmod K_0\), where \(c_3>0\) depends only on \(K_0,c_2\) and the sufficiently large lower bound on \(k\). This follows by splitting a consecutive interval into cycles of \(K_0\) integers. The same holds after the possible translation by \(-1\).

Fix \(r\bmod K_0\) and parameterize all positive integers in that residue by \(m=K_0 L+r\). Since \(k\nmid K_0\), the good subclasses modulo \(kK_0\) correspond to at least \(c_3 k\) distinct residues of \(L\bmod k\); each has zero logarithmic squared mean of the folded consecutive gap along \(m=K_0L+r\). For any finite list of distinct sufficiently large allowed primes, the complementary \(L\)'s that avoid all these good classes have natural and logarithmic density at most \((1-c_3)^j\), where \(j\) is the number of primes, by the Chinese remainder theorem. The sum on the union of good classes has zero limiting mean by nonnegativity and the established zero means for finitely many fixed classes. The folded squared difference is bounded by four. Thus the limsup of the full logarithmic squared mean along this fixed \(r\) is at most \(4(1-c_3)^j\). Take \(j\to\infty\) AFTER the averaging limit, keeping each finite list fixed. It is zero.

There are only \(K_0\) fixed residues. Summing them yields
\[
 \frac1{\log X}\sum_{m\le X}
       \frac{|g_P(m+1)-g_P(m)|^2}{m}\longrightarrow0. \tag{24}
\]
All constants in the residue proportions are uniform over large primes because the finitely many branch intervals were selected once, and \(K_0\) does not change. The argument uses CRT after all individual Bohr limits, not a growing-modulus analytic estimate.

By §2, \(g(n)=n^{it_g}h_g(n)\) with a \(P\)-defect. Swapping the slopes and the functions replaces (2) by
\(A\alpha=D\beta-B\) if \(A>0\), or \((-A)\alpha=(-D)\beta+B\) if \(A<0\). In both cases the left coefficient is positive, the two other coefficients nonzero, and the absolute constant remains \(P\). The signed carry argument applies verbatim, giving \(f(n)=n^{it_f}h_f(n)\) with a \(P\)-defect. This is the full analytic rigidity step for arbitrary rational-affine dependence.

## 6. Exact attainable residue pairs and twist identification

The allowed-pair condition (4) is necessary for every actual floor pair modulo \(P\) by (10),(3). We show conversely that every allowed pair occurs on a set of positive ordinary and logarithmic density; in fact it contains an explicit subset of this kind.

Let \(u_0,v_0\) be integer representatives of any pair satisfying (4). Choose \(c\in{\cal I}\) with \(Dv_0-Au_0\equiv c\bmod P\). Then
\(
 n_1=(Dv_0-Au_0-c)/B
\)
is an integer. It may be negative, which is irrelevant for its congruence class. Because \(c\) lies strictly in the interval (3), there exist a nonempty open interval \(J\subset(0,1)\) such that \((Au-c)/D\in(0,1)\) for every \(u\in J\): the image of the connected open square \((0,1)^2\) under \((u,v)\mapsto Au-Dv\) is exactly that interval, and the strict solution admits a neighborhood. Restrict
\[
 n\equiv n_1\pmod{DP},\qquad
 \lfloor\alpha n\rfloor\equiv u_0\pmod{DP},\qquad
 \{\alpha n\}\in J. \tag{25}
\]
On the first progression, the sequence \(\{\alpha n/(DP)\}\) is an irrational rotation as its progression parameter varies. The latter two conditions specify a nonempty interval in this circle, so (25) has positive ordinary and logarithmic density. The relation (2) now gives
\[
 \beta n=(A\lfloor\alpha n\rfloor+Bn+c)/D
                   +(A\{\alpha n\}-c)/D .
\]
The first term is an integer congruent to \(v_0\bmod P\), by (25) and the definition of \(n_1\), and the second belongs to \((0,1)\). Thus \(\lfloor\beta n\rfloor\equiv v_0\bmod P\), proving the claimed attainment. We only need the explicit positive-density subset (25), not a limiting correlation on the entire allowed-pair event.

In particular every individual residue of either slope belongs to at least one allowed pair: each marginal floor residue alone has positive density by the irrational rotation of \(\{\alpha n/P\}\) or \(\{\beta n/P\}\), and every pair of actual residues is allowed.

On the subset (25), divide the relation (1) by the unit \(f(\lfloor\alpha n\rfloor)\). The ratio is within a term tending pointwise to zero of
\[
 A_{u_0,v_0}\,n^{i(t_g-t_f)},\qquad
 A_{u_0,v_0}=\beta^{it_g}\alpha^{-it_f}
                    h_g(v_0)\overline{h_f(u_0)}\in\mathbb T .
\]
Therefore the logarithmic mean of
\(\lvert A_{u_0,v_0}n^{i(t_g-t_f)}-C\rvert^2\)
restricted to this positive-density subset is zero. If \(\omega=t_g-t_f\ne0\), partial summation shows the restricted logarithmic mean of \(n^{i\omega}\) is zero: the subset has partial count \(d_0X+o(X)\), \(d_0>0\), and the density part integrates against \(X^{i\omega-1}\) to a bounded quantity before division by \(\log X\); the error is \(o(\log X)\) by its derivative bound. Expanding the squared mean would then give \(2d_0>0\), contradiction. Hence \(t_f=t_g=t\).

For every allowed pair use its positive-density subset again. The residual ratio is now constant in the limit; the vanishing mean forces (7). Conversely if (6),(7) hold, every actual floor residue pair is allowed, so its defect ratio is the same constant \(C(\alpha/\beta)^{it}\). The remaining twist ratio tends to \((\beta/\alpha)^{it}\), and the original pointwise error tends to zero. This proves the if-and-only-if statement.

If \(f\) is completely multiplicative, so is \(h_f\). For each \(p^e\parallel P\), (5) gives \(h_f(p^e)=h_f(p^{e+1})\); complete multiplicativity and unit modulus force \(h_f(p)=1\). All powers of primes outside \(P\) already have value one. Thus \(h_f=1\). Every residue \(v\) appears in an allowed pair, and (7) forces \(h_g(v)\) to be a common constant. Normalization \(h_g(1)=1\) makes that constant one. This proves the complete-multiplicative assertion, including the case where only one of the two functions was complete. The argument is symmetric if \(g\) is the complete one.

## 7. Consequence for the corrected general irrational-ratio conjecture

Our preceding all-irrational rational-base and independent-slope companion proves the following two facts under hypothesis (1), using the FH irrational-frequency input and Klurman's theorem: (i) if one slope is rational and the other irrational, then the function on the irrational slope is a pure Archimedean twist, and in the same-function assertion this identifies the common function; (ii) if \(1,\alpha,\beta\) are rationally independent, then both functions are pure common twists. The rational-base result includes the explicit requested \(\sqrt3\) case and all positive irrational slopes over base 1. The preceding rational-difference theorem handles the dependent \(A=D\) family and is also subsumed by Theorem 1.

Combining these already-proved companion results with Theorem 1 covers all positive slopes with irrational ratio, because they cannot both be rational, and if both are irrational and not rationally independent with 1 the relation (2) holds. In particular:

**Corollary (full corrected complete-multiplicative Kátai assertion).** Let \(f:\mathbb N\to\mathbb T\) be completely multiplicative, \(\alpha,\beta>0\), \(\alpha/\beta\notin\mathbb Q\), and suppose (1) holds with \(g=f\). Then \(f(n)=n^{it}\) for some real \(t\), and \(C=(\beta/\alpha)^{it}\). Conversely these functions satisfy the pointwise relation. The same conclusion throughout the rational-affine-dependent case applies to two functions when either one is completely multiplicative. Ordinary multiplicativity in the full general conjecture has the exact finite-defect obstructions of Theorem 1; they cannot be silently removed.

The corrected corollary is specifically the natural unimodular absolute-logarithmic version. The original disk-valued and signed-logarithmic assertions remain false, as do its unrestricted ordinary-multiplicative pure-twist predictions; our companion manuscripts give their literal counterexamples. Here we prove the entire complete-multiplicative corrected conjecture, and the full dependent ordinary-multiplicative classification (with explicit finite tests), not the false literal one.

## References and attribution

- I. Kátai, *Some old and new problems on arithmetical functions*, Annales Univ. Sci. Budapest., Sect. Comp. 55 (2023), 133–150, DOI10.71352/ac.55.133, §9 Conjecture 7 p.148, primary above. The signed logarithmic and disk-valued formulations are explicitly distinguished.
- I. Kátai and B. M. Phong, *On the multiplicative group generated by \(\{\lfloor\sqrt2 n\rfloor/n:n\in\mathbb N\}\) V*, Notes Number Theory Discrete Math. 29(2) (2023), 348–353, DOI10.7546/nntdm.2023.29.2.348-353. Established complete-multiplicative square-root-of-two case under the absolute logarithmic condition.
- N. Frantzikinakis and B. Host, *Furstenberg systems of bounded multiplicative functions and applications*, arXiv:1804.08556v3, Corollary 1.4, complex irrational-frequency logarithmic cancellation for arbitrary integer shifts. Established input.
- O. Klurman, *Correlations of multiplicative functions and applications*, arXiv:1603.08453v1, Proposition 5.5 p.35, established ordinary unimodular consecutive logarithmic gap rigidity.
- J. Teräväinen and A. Walker, *On a Bohr set analogue of Chowla's conjecture*, arXiv:2303.12574v1, published Math. Z. 2025, Bohr-set correlations and explicit dependent parity example. The general Bohr transfer framework and example are credited.
- I. Kátai and B. M. Phong, *Multiplicative functions with small increments*, Annales Univ. Sci. Budapest., Sect. Comp. 46 (2017), 105–114, Theorem B, related fixed-shift completely multiplicative rigidity with zeros at primes dividing the shift. We use a folded unimodular consequence of Klurman instead, with the proof supplied in §2.
- A. Goel, Hexagon 2612.03286v3, Theorem 1.4, complex varying-function bounded pretentious-distance inverse theorem for rationally independent slopes. Hexagon 2612.02548v1, ordinary real-valued Beatty correlations. These are current adjacent results and not claimed as new.
- Companion manuscripts (January 1, 2027), *Beatty rigidity for arbitrary irrational slopes over a rational base*, and *Exact Beatty rigidity for irrational slopes with rational difference*. The established companion results are credited and the final corollary combines these precise scope pieces.

Current exact-source and broad historical/semantic searches located the older special \(\sqrt2\) theorem and the recent Beatty correlation and inverse approaches, not the complete fixed-function rational-affine-dependent classification, its finite defect criterion, or the full repaired arbitrary irrational-ratio theorem. The exact FH, Klurman and older special-case inputs are distinguished from the new shifted-dilation target-branch construction and CRT amplification. The main classification is unconditional given these established results; it does not require the recent OpenAI proof announcements or any additional conjecture.

### Exact companion references

- [Rational-base and independent-slope rigidity](https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Number-Theory/KataiPhong-BeattyRigidity-AllIrrationalRationalBase-IndependentSlopes-20270101).
- [Rational-difference exact classification](https://github.com/blakestone-x/math/tree/c3cb177fd5acc6de1cc728296f4606c0c2ecf178/Number-Theory/KataiPhong-BeattyRigidity-RationalDifference-ExactOrdinaryPeriodicDefects-20270101).
