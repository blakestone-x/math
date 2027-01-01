# Moving planes are the exact obstructions to periodic strict enhancement: Fourier classification and genericity

Blake Stone — January 1, 2027

## Abstract

For spatially and temporally periodic incompressible currents with zero spatial mean, we identify the directions without speed enhancement exactly as those admitting an entire moving hyperplane tangent to the current at every time. This is a geometric consequence of the Cardaliaguet–Nolen–Souganidis traveling-BV-corrector theorem. It produces a classification of every such corrector by measures supported on the exceptional plane phases, a denominator bound and finiteness of nonenhanced directions when the velocities span the ambient space, and an exact finite Fourier-polynomial test for trigonometric currents. In particular, strict enhancement in every direction is open and dense among periodic currents, in the uniform topology relative to Lipschitz incompressible zero-mean currents and in every \(C^k\) topology for smooth currents. A finite number of arbitrarily small Fourier modes suffices to destroy all moving-plane obstructions simultaneously. This extends the geometric moving-plane examples of Burago's December 2026 work, rather than replacing the older corrector theorem or claiming the steady-current classification.

## 1. Framework and exact criterion

Fix \(n\ge2\) and let \(V:\mathbb R^n\times\mathbb R\to\mathbb R^n\) be Lipschitz and \(\mathbb Z^{n+1}\)-periodic, divergence-free in space, with zero spatial cell mean at each time:
\[
                   \operatorname{div}_x V=0,\qquad
          \int_{[0,1]^n}V(x,t)\,dx=0\quad(t\in\mathbb R).
\]
The fish trajectories satisfy \(\dot x=V(x,t)+u(t)\), \(|u|\le1\). Write \(\overline H(p)\) for the effective Hamiltonian of the corresponding G-equation in the convex-right-hand-side convention, namely the effective operator associated to \(u_t=|Du|-V\cdot Du\). Equivalently, if \(W\) is the asymptotic forward reachable shape, then \(\overline H(p)=h_W(-p)\). These facts and \(\overline H(p)\ge |p|\) follow from the classical Cardaliaguet–Nolen–Souganidis theorem [1]; the convention and the exact connection to the uniform fish travel coefficient are also stated in Burago [2, Section 2, Proposition 2]. A unit direction \(p\) will be called **nonenhanced** if \(\overline H(p)=1\). It is the physical direction of advance \(-p\) that is not enhanced in this convention.

For a unit \(p\) and phase \(b\in\mathbb R\), define the traveling plane
\[
                \Pi_{p,b}=\{(x,t):p\cdot x+t=b\}.           \tag{1}
\]
It describes spatial hyperplanes traveling at unit speed in direction \(-p\).

**Theorem A (exact moving-plane criterion).** For every unit \(p\),
\[
       \overline H(p)=1
       \quad\Longleftrightarrow\quad
       \exists\,b\in\mathbb R:\ V(x,b-p\cdot x)\cdot p=0
                                      \quad\forall x\in\mathbb R^n.   \tag{2}
\]
In particular \(\overline H(p)>1\) in every unit direction if and only if there is no such plane. By [2, Proposition 2], this is equivalent to the strict enhancement property posed in [3, Section 20(1)]: the existence of \(a<1,C<\infty\) such that any displacement \(v\) can be reached at every prescribed elapsed time \(T\ge a|v|+C\), uniformly over all initial spacetime positions. The companion bounded-distance theorem strengthens this by attaining the exact coefficient \(1/\min_{|p|=1}\overline H(p)\), but attainment is not needed for the equivalence here.

The key distinction is that (2) is a test on the original velocity field along one complete characteristic plane. It eliminates the existence quantifier over BV corrector functions in [1, Theorem 1.4]. Sections 2–5 derive the further arithmetic and generic consequences.

## 2. From the BV corrector to a moving plane

We use the exact equality criterion of P. Cardaliaguet, J. Nolen and P. E. Souganidis [1, Theorem 1.4, arXiv:1003.4160, p. 4]. Applied to the coefficient \(-V\), it says that \(\overline H(p)=1\) is equivalent to existence of \(z\in BV_{\mathrm{loc}}(\mathbb R)\) such that
\[
 z'\ge-1\quad\text{in distributions},\qquad
 Z(x,t)=z(p\cdot x+t)\text{ is }\mathbb Z^{n+1}\text{-periodic},       \tag{3}
\]
and for every fixed \(t\),
\[
       \operatorname{div}_x\big((z(p\cdot x+t)+p\cdot x)V(x,t)\big)=0
                                  \quad\text{in distributions}.    \tag{4}
\]
The sign change of \(V\) has no effect on the zero in (4). This is the existing theorem, not derived anew here.

Let \(F(s)=s+z(s)\) and let
\[
                            \mu=DF=ds+Dz
\]
be its nonnegative locally finite Radon derivative measure. The periodicity in (3) means that \(z\) is invariant, as a locally integrable function, under translation by each \(p_i\) and by 1. Indeed, the spatial and time shifts of the pullback \(Z\) are precisely these shifts of its real argument; equality almost everywhere in spacetime transfers to equality almost everywhere in the real argument by Fubini in linear coordinates. In particular,
\[
                  \mu((b,b+1])=1\quad\text{for every }b       \tag{5}
\]
(using a monotone right-continuous representative of \(F\), or the distributional identity on the period circle). Thus \(\mu\) is not the zero measure.

Fix a time \(t\) and use spatial coordinates \(x=y+sp\), where \(y\in p^\perp\). Since \(p\) is unit, this is an orthogonal product decomposition with Lebesgue Jacobian one. The scalar function in (4) equals
\[
                 F(s+t)-t.
\]
Its distributional spatial gradient is the vector \(p\) times the product measure \(dy\otimes \mu(d(s+t))\). To see this directly, integrate a smooth compactly supported scalar test against the distributional derivatives in the \(y,s\) coordinates: the transverse derivatives vanish, and the \(s\) derivative is the ordinary one-dimensional derivative measure, followed by Fubini. Since \(V(\cdot,t)\) is Lipschitz, the BV product rule and \(\operatorname{div}_xV=0\) turn (4) into
\[
        (p\cdot V(y+sp,t))\ dy\otimes\mu(d(s+t))=0
                                  \quad\text{as a signed measure}.  \tag{6}
\]
The product rule here is legitimate for locally BV functions and Lipschitz multiplying fields; the latter are continuous, so their pointwise values on the derivative measure are unambiguous.

Let \(b\in\operatorname{supp}\mu\), which is nonempty by (5). For any \(t\) and \(y\in p^\perp\), we have
\[
                             p\cdot V(y+(b-t)p,t)=0.         \tag{7}
\]
Otherwise continuity gives a transverse open ball of positive \((n-1)\)-dimensional volume and a real interval about \(b\), on the product of which the scalar coefficient in (6) has fixed nonzero sign and magnitude bounded away from zero. The interval has positive \(\mu\)-mass since \(b\) is in its support. A nonnegative test supported there contradicts (6). The argument applies at every fixed time for which (4) holds, and the source gives it at all times; even an almost-everywhere statement would extend by continuity in \(t\). Thus (7) proves precisely the plane condition in (2).

## 3. Arithmetic of phases and the reverse implication

Let
\[
                       G_p=\mathbb Z+\sum_{i=1}^n p_i\mathbb Z
                                 \ \subset\mathbb R.
\]
This additive subgroup is either dense in \(\mathbb R\) or is \(h\mathbb Z\), \(h>0\). For completeness, any nonzero subgroup has infimum \(h\) of its positive elements. If \(h=0\), arbitrarily small positive multiples approximate every real number; if \(h>0\), two distinct positive elements tending to \(h\) would have difference less than \(h\), so \(h\) is attained and Euclidean division gives the subgroup \(h\mathbb Z\). Since \(1\in G_p\), the discrete case has \(h=1/q\) for a positive integer \(q\), and
\[
           p=a/q,\qquad a\in\mathbb Z^n,\qquad
                 \gcd(a_1,\ldots,a_n,q)=1,\quad
                 \sum_i a_i^2=q^2.                         \tag{8}
\]
Conversely a rational unit vector in this primitive form gives \(G_p=q^{-1}\mathbb Z\), by Bézout's identity.

If the plane condition (2) holds at phase \(b\), then by spacetime periodicity it holds at every phase in \(b+G_p\). Indeed translation by \((k,\ell)\in\mathbb Z^n\times\mathbb Z\) changes the phase in (1) by \(p\cdot k+\ell\) and leaves \(V\) unchanged. If \(G_p\) is dense, continuity in the phase variable therefore implies \(V\cdot p\equiv0\) throughout spacetime. Then \(z=0\) satisfies (3)–(4), so [1] gives \(\overline H(p)=1\). If \(G_p=h\mathbb Z\), choose the nondecreasing function
\[
             F(s)=h\left\lfloor\frac{s-b}{h}\right\rfloor,
                     \qquad z(s)=F(s)-s.                    \tag{9}
\]
The function \(z\) is \(h\)-periodic and locally BV, with distributional derivative \(Dz=h\sum_{j\in\mathbb Z}\delta_{b+jh}-ds\ge-ds\). The pullback in (3) is periodic since every period shift in its real argument lies in \(G_p\). Its derivative measure is supported on the asserted tangent planes. Consequently (6) vanishes at all times, which is equivalent to (4), and again [1] gives equality. This proves Theorem A.

There is also a direct dynamical proof of sufficiency, precisely extending Burago [2, Lemma 4]. The signed quantity \(p\cdot\gamma(t)+t-b\) cannot cross from nonnegative to negative along an admissible trajectory if \(V\cdot p=0\) on the corresponding plane; the Lipschitz estimate and \(p\cdot u\ge-1\) give the scalar differential inequality used in that lemma. The plane family has arbitrarily nearby parallel members (dense case) or spacing \(h\le1\) (rational case), so every trajectory has advance in the direction \(-p\) at most \(T+1\). Hence \(h_W(-p)\le1\), giving equality by the general lower bound. The proof through (9) will also yield the full corrector classification.

### 3.1. Classification of all traveling BV witnesses

In the rational case (8), let
\[
 B_p=\{b\in\mathbb R/h\mathbb Z:
                 p\cdot V(x,b-p\cdot x)=0\ \forall x\}.
\]
This is a closed set of plane phases. The traveling correctors \(z\) satisfying (3)–(4), up to additive constant and equality almost everywhere, are in bijection with **all** nonnegative finite Borel measures on \(\mathbb R/h\mathbb Z\) of total mass \(h\) supported on \(B_p\).

Indeed the measure \(\mu=ds+Dz\) is \(h\)-periodic and has total mass \(h\) per period; the argument for (7) gives support in \(B_p\). Conversely extend any such circle measure periodically to the real line, take a right-continuous nondecreasing primitive \(F\), and put \(z=F-s\). Since the measure has mass \(h\) per period, the function \(z\) is \(h\)-periodic and \(Dz\ge-ds\). The plane support implies (6) and hence (4), so it is a valid witness. A given derivative measure determines the primitive up to additive constant.

In the dense case the period invariance in (3) makes \(z\) constant almost everywhere. For example, convolve with any smooth compactly supported mollifier; the result is smooth and invariant under the dense subgroup, hence constant. Letting the mollifier radius tend to zero in \(L^1_{\mathrm{loc}}\) shows that \(z\) is constant. The equality condition then reduces to \(V\cdot p\equiv0\). This is a precise version of the rationality remark following [1, Theorem 1.4]: we keep their existing observation that a nonconstant periodic traveling corrector forces a rational unit vector, and further identify all its possible derivative measures.

### 3.2. Quantitative denominator bounds

Write
\[
     \mathcal N=\{p\in\mathbb R^n:p\cdot V(x,t)=0
                                    \ \forall(x,t)\},
                  \qquad L_x=\sup_t\operatorname{Lip}_x V(\cdot,t).
\]
Every unit vector in \(\mathcal N\) is nonenhanced. Any other nonenhanced unit vector must be rational in primitive form (8). More quantitatively, if a plane family of spacing \(1/q\) exists, then for every \((x,t)\) move \(x\) along the direction \(p\) by at most \(1/(2q)\) to a member of that family at the same time. Therefore
\[
                      \|p\cdot V\|_\infty\le \frac{L_x}{2q}.       \tag{10}
\]
If the velocity values span \(\mathbb R^n\), then
\[
                  c=\min_{|p|=1}\|p\cdot V\|_\infty>0
\]
by compactness and continuity; thus every nonenhanced direction belongs to the finite list of primitive rational unit vectors satisfying
\[
                      1\le q\le L_x/(2c).                       \tag{11}
\]
No symmetry between \(p\) and \(-p\) is asserted: in time-dependent waters the orientation of the moving plane matters.

More generally let \(E=\mathcal N^\perp\) be the span of velocity values. If \(E\ne\{0\}\), the same compactness argument gives \(c_E=\min_{p\in E,|p|=1}\|p\cdot V\|_\infty>0\), and (10) implies
\[
              |\operatorname{proj}_E p|
                              \le L_x/(2c_E q).                 \tag{12}
\]
Consequently outside any fixed neighborhood of \(\mathcal N\cap S^{n-1}\) there are only finitely many nonenhanced directions. Every accumulation point of distinct non-null nonenhanced directions lies in the null-direction set. If \(V=0\), of course all directions are nonenhanced. These assertions are about the equality directions of the effective Hamiltonian, not about the size of \(\overline H(p)-1\) away from them.

## 4. Exact finite algebraic test for trigonometric currents

Suppose further that \(V\) is a real vector-valued trigonometric polynomial,
\[
 V(x,t)=\sum_{(k,\ell)\in\mathcal F}
                  v_{k,\ell}e^{2\pi i(k\cdot x+\ell t)},       \tag{13}
\]
where \(\mathcal F\subset\mathbb Z^n\times\mathbb Z\) is the finite **actual** Fourier support (zero coefficients omitted). Its constraints are \(v_{-k,-\ell}=\overline{v_{k,\ell}}\), \(k\cdot v_{k,\ell}=0\), and no nonzero coefficients with \(k=0\). In particular
\[
 p\in\mathcal N\quad\Longleftrightarrow\quad
                     p\cdot v_{k,\ell}=0\quad
                         \text{for every }(k,\ell)\in\mathcal F. \tag{14}
\]

For a fixed unit vector \(p\), restrict the scalar field \(p\cdot V\) to the moving plane by writing \(x=y+(b-t)p\), \(y\in p^\perp\):
\[
 \sum_{(k,\ell)\in\mathcal F}
      (p\cdot v_{k,\ell})e^{2\pi i b(k\cdot p)}
       e^{2\pi i\left(k_\perp\cdot y+(\ell-k\cdot p)t\right)},  \tag{15}
\]
where \(k_\perp=k-(k\cdot p)p\). On the real \(n\)-dimensional coordinate space \(p^\perp\times\mathbb R\), distinct frequency vectors give linearly independent exponentials. More explicitly, their coefficients can be recovered by multiplication by the conjugate frequency and taking the normalized integral over expanding cubes; every other fixed nonzero frequency averages to zero. Therefore (15) vanishes identically exactly when the combined coefficient in each class of equal projected frequencies vanishes.

Two indices lead to equal projected frequencies precisely when their difference is
\[
                         (sp,s),\qquad s\in\mathbb R.        \tag{16}
\]
Indeed equality of the transverse spatial projection is equivalent to the spatial difference being \(sp\), and equality of the temporal coefficient \(\ell-k\cdot p\) then forces the temporal difference to be \(s\). Since the indices are integral, a nonzero such difference makes \(s\) a nonzero integer, with \(p\) rational and \(|sp|=|s|\).

**Finite candidate list.** If \(p\notin\mathcal N\), there is an index with \(p\cdot v_{k,\ell}\ne0\). Its term in (15) cannot vanish if its projected-frequency class is a singleton. Hence if \(p\notin\mathcal N\) is nonenhanced, there exist two distinct actual Fourier-support indices with difference (16). Thus every non-null nonenhanced direction belongs to the finite list
\[
 \mathcal D=
      \left\{\frac{k-k'}{\ell-\ell'}:
      (k,\ell),(k',\ell')\in\mathcal F,\
      \ell\ne\ell',\ |k-k'|^2=(\ell-\ell')^2\right\}.          \tag{17}
\]
The temporal difference is signed; no extraneous replacement by its absolute value is made. This matters because the planes always travel in direction \(-p\).

**Exact phase test for a candidate.** Write any \(p\in\mathcal D\) in primitive form (8). Equality (16) for integral indices is then equivalent to a difference \(j(a,q)\) with \(j\in\mathbb Z\). To check this, \(s\) is integer and each \(sa_i/q\) is integer, so by the primitive gcd condition \(q\) divides \(s\); the reverse implication is direct. Partition \(\mathcal F\) into classes modulo the subgroup \(\mathbb Z(a,q)\). For each nonempty class \(C\), choose a representative \((k_C,\ell_C)\) and form the complex Laurent polynomial
\[
       P_C(z)=\sum_{\substack{j\in\mathbb Z:\\
                      (k_C+ja,\ell_C+jq)\in\mathcal F}}
                  (p\cdot v_{k_C+ja,\ell_C+jq})\,z^j.       \tag{18}
\]
Because \(a\cdot p=q\), the combined class coefficient in (15) is exactly
\[
                         e^{2\pi i b(k_C\cdot p)}
                                    P_C(e^{2\pi i q b}).
\]
Thus (2) holds if and only if all the finitely many Laurent polynomials (18) have a common zero on the unit circle \(\{|z|=1\}\); identically-zero polynomials impose no condition. The choice of representatives merely multiplies each polynomial by a monomial and cannot change that test. Every unit-circle value can be realized by choosing \(b\) real.

Together (14), (17), (18) give the **exact** set of nonenhanced directions for every trigonometric current. In particular the non-null equality directions are finite even without a uniform lower bound on \(\|p\cdot V\|_\infty\) over the entire sphere. For algebraic Fourier coefficients, this is a finite exact algebraic decision procedure: clear Laurent denominators by multiplying by powers of \(z\), compute polynomial common zeros (or express all real and imaginary parts as algebraic equations in \(\Re z,\Im z\)), and check the extra equation \((\Re z)^2+(\Im z)^2=1\). For arbitrary real coefficients it is a finite mathematical test, not a claim about computability of arbitrary real input.

## 5. Strict enhancement is open and dense, with explicit separating perturbations

Let \(\mathscr V\) be the class of Lipschitz, spatially and temporally unit-periodic, divergence-free, zero-spatial-mean currents. Its uniform topology is relative to this class. For a current \(V\) define the barrier gap
\[
 \mathfrak b(V)=\inf_{|p|=1,\ b\in[0,1]}
                  \sup_{x\in\mathbb R^n}|p\cdot V(x,b-p\cdot x)|. \tag{19}
\]
The restriction \(b\in[0,1]\) loses nothing by temporal periodicity. For every fixed \(x\), the inner expression is continuous in \((p,b)\). Taking its supremum makes the result lower semicontinuous; hence the infimum over the compact parameter set is attained. In particular
\[
        \mathfrak b(V)>0
          \quad\Longleftrightarrow\quad
        \overline H(p)>1\text{ for every unit }p              \tag{20}
\]
by Theorem A. Moreover (19) obeys
\[
                       |\mathfrak b(V)-\mathfrak b(U)|
                                    \le\|V-U\|_\infty,        \tag{21}
\]
since each inner supremum obeys the same inequality, uniformly in parameters. This proves openness in the uniform topology without needing any quantitative continuity of the effective Hamiltonian. It even specifies an explicit permissible uniform perturbation radius \(\mathfrak b(V)\). The gap is a geometric measure of absence of barriers; we do not assert an explicit inequality between it and the numerical speed gain.

We now prove density, and a concrete method to remove all obstructions from a trigonometric current. Given \(V\in\mathscr V\) and a uniform error tolerance \(\varepsilon>0\), approximate \(V\) uniformly by a real trigonometric polynomial \(P\) with the same divergence and mean conditions. One may convolve with a product Fejér kernel in the spatial and temporal period variables. This preserves zero spatial mean and spatial divergence, and converges uniformly to the continuous \(V\). If \(V\) is \(C^k\), the same procedure commutes with its derivatives through order \(k\), giving \(C^k\)-approximation; for a smooth current it works in any prescribed finite collection of \(C^k\) seminorms.

For each coordinate \(j=1,\ldots,n\) choose a nonzero integral spatial frequency \(k_j\) orthogonal to the coordinate vector \(e_j\); for example \(k_j=e_{j+1}\) with cyclic indexing, possible since \(n\ge2\). Choose positive integral temporal frequencies \(L_j\) successively so large and so widely separated that every new frequency \((k_j,L_j)\) and its conjugate partner \((-k_j,-L_j)\) has **no distinct frequency in the final support with a difference of equal spatial and temporal length**. Precisely, we require for each new signed index \((K,L)\) and each other index \((K',L')\) in the original support or new signed indices,
\[
                              |L-L'|>|K-K'|.                \tag{22}
\]
This is possible inductively: spatial frequencies form a fixed finite bounded list, and one may take \(L_j>2R+\max |L'|\) for all previously used signed temporal indices, where \(R\ge1\) is the maximum Euclidean norm of all spatial frequencies in the finite list. The difference from its own negative partner also satisfies (22) since \(L_j>R\ge |k_j|\); future choices satisfy (22) with all earlier signed indices. Thus the new indices are distinct from all existing indices, as well as from one another.

Set
\[
 \widetilde V(x,t)=P(x,t)+
             \sum_{j=1}^n \eta_j e_j
                           \cos(2\pi(k_j\cdot x+L_jt)),
                                      \qquad \eta_j>0 .      \tag{23}
\]
Each summand is real, periodic, divergence-free since \(e_j\cdot k_j=0\), and has zero spatial mean since \(k_j\ne0\). The positive amplitudes can be arbitrarily small, ensuring any chosen uniform or \(C^k\) perturbation bound.

Fix any unit direction \(p\) and any real phase \(b\). One coordinate satisfies \(|p_j|\ge1/\sqrt n\). In the restriction (15) of \(\widetilde V\) to the plane \(\Pi_{p,b}\), the term corresponding to \((k_j,L_j)\) has nonzero coefficient
\[
                     \tfrac12 \eta_j p_j e^{2\pi i b(k_j\cdot p)}.
\]
It is a singleton projected-frequency class by (22), since coincidence would require a nonzero difference (16), which has equal spatial and temporal lengths. No other frequency can cancel it. In fact, by the coefficient-recovery average following (15), the supremum of the absolute value of the restriction is at least the absolute value of this coefficient. Therefore
\[
                         \mathfrak b(\widetilde V)
                                   \ge\frac{\min_j\eta_j}{2\sqrt n}>0. \tag{24}
\]
Every moving-plane obstruction has been destroyed simultaneously. This yields density in the stated uniform and smooth topologies, and (21) shows these explicit perturbations remain strictly enhancing under every further perturbation of uniform norm less than the right-hand side of (24).

Consequently strict enhancement of the fish in **every** spatial direction is an open dense property among spatially and temporally periodic incompressible zero-mean currents in the above senses. The result concerns these spaces of flows, not general aperiodic or stochastic environments and not genericity of arbitrary turbulent dynamical systems.

### 5.1. Uniform gain on quantitatively barrier-free Lipschitz classes

The companion bounded-distance theorem also shows that finite-time support speeds approximate the effective support uniformly in the standard bounded periodic classes. Indeed fix \(n\), \(M_0\), and a global Lipschitz bound \(L_0\) on \(V\). All currents in this class have the same period cell and a uniform mean-drift rate bounded by \(C_nM_0/\ell\) on cubes of side \(\ell\ge1\); this follows from the cell decomposition and zero mean. Burago–Ivanov–Novikov [4, Theorem 1.2 and the following Remark] thus give common exact-time controllability bounds, depending on dimension, uniform speed and mean-drift rate. The companion theorem has a common lattice covering radius and these same bounds, so its inner and outer shape constants are uniform. In particular there is \(C_0\) such that for all \(T\ge1\),
\[
 \left|\overline H_V(p)
  -T^{-1}\sup\{-p\cdot x:x\text{ reachable at }T
                           \text{ from }(0,0)\}\right|
                                  \le C_0/T \quad(|p|=1).    \tag{25}
\]
For two currents \(V,U\) in the class at uniform distance \(\delta\), running identical controls over interval \([0,T]\) leads, by Grönwall, to endpoint errors at most \(\delta T e^{L_0T}\). Thus their effective Hamiltonians differ uniformly on the sphere by at most \(2C_0/T+\delta e^{L_0T}\). In particular the effective Hamiltonian depends continuously on the current in the uniform norm of this class.

For any fixed \(\eta>0\), the subclass \(\mathfrak b(V)\ge\eta\) is compact in the uniform topology by Arzelà–Ascoli on the spacetime torus, the closed velocity and Lipschitz bounds, distributional preservation of incompressibility, preservation of zero spatial mean, and (21). On this subclass (20) gives positive strict gain for each \(V,p\), and (25) proves continuity jointly in \(V,p\) (continuity in \(p\) also follows directly from the bounded support of the effective shape). Compactness therefore gives a common \(\kappa=\kappa(n,M_0,L_0,\eta)>0\) with
\[
         \overline H_V(p)\ge1+\kappa\quad\text{for every unit }p.
\]
The exact travel coefficient \(1/\min_p\overline H_V(p)\) is at most \(1/(1+\kappa)\), uniformly strictly less than one on this class, with common additive buffer by the companion theorem. This is the time-dependent version of uniform enhancement under a quantitative **moving-plane** separation, not merely directional nondegeneracy at each time; the latter is known insufficient by Burago's translating example [2, Theorem 6].

## 6. Sources and precise scope

[1] P. Cardaliaguet, J. Nolen and P. E. Souganidis, *Homogenization and enhancement for the G-equation*, Arch. Ration. Mech. Anal. **199** (2011), 527–561, https://arxiv.org/pdf/1003.4160 . Theorem 1.4 (p. 4 of the arXiv manuscript) gives the full equivalence with a traveling BV corrector used as (3)–(4), and its following remarks already identify rationality of nonconstant periodic correctors, frozen-field invariance, and a translating product-stream-function example with a step corrector. Theorem 1.3 gives the steady exact equality criterion. These are the essential antecedents; our claims concern the plane criterion, its measure/denominator consequences, finite Fourier classification, and open dense all-direction enhancement.

[2] D. Burago, *When does turbulence strictly help a feeble fish?*, arXiv:2612.10915v1, Dec. 7, 2026, https://arxiv.org/pdf/2612.10915 . Proposition 2 identifies the infimal periodic travel coefficient and strict enhancement criterion; Lemma 4 gives the moving-hyperplane obstruction; Theorem 6 completely classifies the speed and direction of nonenhancement for certain translating cellular patterns. His Theorem 1 is a much more general steady-current characterization without periodicity. We use and credit these results, and derive the full periodic geometric/Fourier criterion and genericity rather than reasserting any steady or special cellular case.

[3] D. Burago, D. Chen, J. Lu and H. Qiu, *Some open problems of geometric origin*, Groups Geom. Dyn. **20** (2026), 1245–1270, DOI 10.4171/GGD/1020, https://ems.press/content/serial-article-files/54803 . Section 20(1), p. 1263, is the feeble-fish strict-enhancement question. The present result addresses the all-directions unit-space-time-periodic case; it does not give an unrestricted time-dependent answer.

[4] D. Burago, S. Ivanov and A. Novikov, *Feeble fish in time-dependent waters and homogenization of the G-equation*, Comm. Pure Appl. Math. **73** (2020), 1453–1489, https://arxiv.org/pdf/1712.08395 . Theorem 1.2 and the following Remark give the common large-distance exact-time steering bounds used in Section 5.1. The companion manuscript, *A bounded-distance theorem for periodic spacetime control: optimal fish travel and linear-rate G-equation homogenization* (January 1, 2027), https://github.com/blakestone-x/math/blob/0c62d3df793ead7259f33d79d5f9bc5edd19f7c5/Analysis/Burago-PeriodicSpaceTimeControl-UniformReachableCone-ExactOptimalFishTravel-GEquationLinearRate-20270101/paper.md ,, provides the uniform additive reachable-shape bound and attainment at the optimal travel coefficient; the generic openness and density in Sections 2–5 do not rely upon that companion.

The classification and genericity above concern spatially and temporally unit-periodic incompressible zero-mean currents; no unrestricted nonperiodic enhancement claim is made.
