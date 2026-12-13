# Five-shell rank obstruction and a gap-free strengthening

**Independent verification, Cycle 19. PASS for the stated five shells and for the general theorem in Seven.tex.** The broader algebraic argument below also removes the upper spectral gap hypothesis. This reconstruction and its arithmetic replay are internal. No proof-assistant check is claimed.

I read the prior cycle's rank-six package, the current Seven.tex, and the short unrestricted-output.txt numerical log in the same inspection as Seven.tex before developing the reconstruction. I did not read either current checker or referee prose first. The new checker imports no project modules.

## Formal statement

Let $m\ge1$ be an integer and let $0<a<b<c<t<u$ be integers. Set
$$
 \mathcal E(t,u)=\{p\in\mathbb Z^m:\ |p|^2=t,\ 
 \exists h\in\mathbb Z^m\setminus\{0\},\
 |h|^2+2|p\cdot h|\le u-t\}.
$$
Assume that $a+b+c+u$ is odd and that
$$
 \forall p,q\in\mathcal E(t,u),\quad p\ne q\implies |p-q|^2>4b.
 \tag{1}
$$
For every integer $M\ge1$ and for each $s\in\{a,b,c,t,u\}$ let $v_{s,p}\in\mathbb C^M$ be a finite family extended by zero to $\mathbb Z^m$, satisfying $v_{s,-p}=\overline{v_{s,p}}$ and $v_{s,p}=0$ if $|p|^2\ne s$. Form $F_s(x)=\sum_p v_{s,p}e^{ip\cdot x}$ on the $2\pi$-periodic torus. If
$$
 \forall x\in\mathbb T^m,\ \forall s,s'\in\{a,b,c,t,u\},\
 F_s(x)\cdot F_{s'}(x)=\mathbf1_{s=s'},
$$
then $M\ge7$. The same conclusion holds for almost-everywhere orthonormality by continuity. Zero coefficients are permitted. No bound on the number of nonzero terms is assumed.

When $u=t+1$, $\mathcal E(t,t+1)$ is precisely the set of shell-$t$ vectors having at least one zero coordinate. The parity condition becomes $a+b+c+t$ even. For $m=3$ and $(a,b,c,t,u)=(32,33,441,2466,2467)$, the conditions are verified by the attached checker. The stronger general statement above is proved below independently of the extra radius condition in Seven.tex.

## Proof reduced to finite Fourier lemmas

Equip complex coefficient space with the complex bilinear extension of the real dot product. Outer products use transpose. The real coefficient space $V(F)$ is the span of real and imaginary parts of all coefficients. All uses of a coefficient identity can equivalently be written as identities in the finite Laurent-polynomial ring.

**L1. Completing one column bounds its radius.** Suppose $d-1$ real finite trigonometric columns in $\mathbb R^d$ are pointwise orthonormal and supported inside the squared radius $R$. Their signed exterior cofactor column $N$ is finite and completes an orthonormal matrix. Then $\operatorname{supp}N\subseteq\{q:|q|^2\le R\}$.

In fact the sum of the $d$ column outer products is the identity. If a coefficient $w_q\ne0$ of $N$ exceeded the radius, choose one of maximal norm. The coefficient at $2q$ of the outer-product identity is $w_q w_q^\top=0$, which is impossible since the diagonal contains a nonzero square. The unique-decomposition claim follows from
$|q+h|^2+|q-h|^2=2|q|^2+2|h|^2$.
The same maximal-mode argument for a *scalar* square also works. A vector dot square would be insufficient because a nonzero complex coefficient may be isotropic.

**L2. Pointwise orthogonality plus spacing.** If the separation of distinct frequencies of $F$ exceeds the diameter of the signed support of $G$, then the map $(p,q)\mapsto p+q$ on the two supports is injective. Thus $F\cdot G=0$ implies every complex coefficient pairing vanishes. Conjugate symmetry converts these pairings into $V(F)\perp V(G)$ over the reals.

**L3. A unit positive-shell map in at most three real dimensions is a single pair.** Every nonzero coefficient $v_p$ satisfies $v_p\cdot v_p=0$ by the unique doubled frequency of a sphere. Sort the signed support $p_1,\dots,p_n$ by strictly decreasing values of a real linear functional injective there. Then $p_n=-p_1$, $n$ is even, and $n\ge2$. For $1<k<n$, the only ordered summands of the coefficient at $p_1+p_k$ using an index at least $k$ are $(1,k),(k,1)$. All others have both indices smaller. By induction suppose the earlier coefficients all lie on the complex line of $v_{p_1}$. Their mutual pairings vanish. As $p_1+p_k\ne0$, the coefficient equation forces $v_{p_1}\cdot v_{p_k}=0$. Their span is totally isotropic in the nondegenerate complexification of a real space of dimension at most three, so has dimension at most one. This closes the induction. If $n\ge4$ then $v_{p_2}$ and $v_{p_{n-1}}=\overline{v_{p_2}}$ are on the same isotropic line, contradicting positivity of their pairing. Thus $n=2$, and expanding the unit condition gives orthonormal real cosine and sine coefficients spanning a plane.

**L4. A polynomial multiplier which creates no new frequency is constant.** For nonzero scalar Laurent polynomial $g$ and scalar polynomial $H$, if $\operatorname{supp}(gH)\subseteq\operatorname{supp} g$, then $H$ is constant. Otherwise choose a nonzero frequency $q$ of $H$ and a generic linear functional, injective separately on both supports and positive at $q$. The sum of the two unique maximizers is the unique leading monomial of the product with nonzero coefficient. It exceeds the maximum on $g$, impossible. For a fully discrete choice perturb an integer functional by a sufficiently small rational multiple of $(1,N,\ldots,N^{m-1})$ avoiding the finitely many integer roots from support differences, then clear denominators.

**L5. Scalar times unit vector.** Let $K$ be a real finite vector polynomial with $|K|=1$ and support of squared radius at most $c$. Let $g\ne0$ be a real scalar polynomial with squared radius at most $r$. If $-\Delta(gK)=u(gK)$, then $u\le c+r$. To see this, dot the eigen-equation with $K$ and use $K\cdot\partial_j K=0$ and $K\cdot(-\Delta K)=|\nabla K|^2$. Thus
$$
 g|\nabla K|^2=u g+\Delta g.
$$
By L4 the density $|\nabla K|^2$ is constant. Its normalized average is at most $c$ by Parseval and $|K|=1$. Every nonzero coefficient of $g$ at $p$ now forces $u-|p|^2=|\nabla K|^2\le c$. This proves L5, without dividing by $g$ or making any assertion about its zero set.

## Assembly

Assume $M\le6$ and append zero coordinates to embed in $\mathbb R^6$. Denote the ordered columns by $P,D,A,Q,B$. Complete with $N$ as in L1. Every frequency of $N$ has squared norm at most $u$. Since $|p|^2\equiv\sum_j p_j\pmod2$, the determinant expansion makes every such frequency have parity $a+b+c+t+u$, opposite to $t$ by hypothesis.

Fix $p$ in the signed support of $Q$. In the outer-product identity at $2p$, $QQ^\top$ contributes a nonzero outer product, and $P,D,A$ have smaller radii. Cancellation must therefore use a pair from $BB^\top$ or $NN^\top$. Neither column can contain $p$ itself, so that pair is $p+h,p-h$ for some nonzero integer $h$. Both have squared norm at most $u$. This gives $|h|^2+2|p\cdot h|\le u-t$ and hence $p\in\mathcal E(t,u)$.

By (1) and L2, $V(P),V(D)\subseteq V(Q)^\perp$. If $\dim V(Q)\ge3$, both lower maps lie in a space of dimension at most three. L3 makes each a single pair. The larger pair has separation $2\sqrt b>2\sqrt a$, so L2 makes the two planes orthogonal. Four dimensions cannot fit. Therefore $\dim V(Q)\le2$ and L3 gives a single pair $\{\pm p\}$. L2 now puts all lower columns in the fixed four-space $W=V(Q)^\perp$.

Complete $P,D,A$ inside $W$ by their cofactor $K$. By L1 its squared radius is at most $c$. The pointwise complement of the four columns $P,D,A,Q$ in $\mathbb R^6$ has orthonormal basis $JQ,K$, where $J$ is a fixed quarter-turn of $V(Q)$. Thus
$$
 B=f JQ+gK,\qquad f=B\cdot JQ,\quad g=B\cdot K,\quad f^2+g^2=1.
$$
In the complex coordinate of the fixed plane, $JQ=i e^{ip\cdot x}$. The projected field is $if e^{ip\cdot x}$, a translate of the scalar support. Every nonzero mode $q$ of the real scalar $f$ comes with $-q$, so $|p+q|^2=|p-q|^2=u$, whence $|q|^2=u-t$. This applies also to the zero-frequency test, ruling out a constant coefficient. A maximal mode of $g$ with squared radius greater than $u-t$ is impossible by the unique doubled coefficient in $g^2=1-f^2$. Moreover $g$ cannot vanish identically since $f^2=1$ would force $f$ constant, impossible. Since $gK$ is a fixed-space projection of $B$, L5 with $r=u-t$ yields $u\le c+u-t$, contradicting $c<t$. This completes the proof.

## Replay and review boundary

Run `python3 -B check_rank_general.py` in this directory. The arithmetic replay enumerates signed integer cubes, all possible midpoint offsets, all top-shell pair cancellations, lower cross-sum multiplicities and the translated top frequencies. It finds 24 possible signed $Q$ frequencies in the orbit of $(0,21,45)$, with minimum squared separation $882>132$. The original proof also passes by the independent bound $(6+6+21+1)^2=1156<2467$, omitting L4 and L5.

The most delicate original lemma is L3, where a generic ordering must cover the entire **signed** support, and the induction excludes the last index. Treating all frequencies as one hemisphere would invalidate it. The cofactor proof needs a pointwise orthonormal frame, more than horizontal average orthogonality. All five distinct, positive, pure-shell hypotheses matter. For any application to a physical budget the reduction to those five columns is a separate theorem. This proof establishes necessity of seven coordinates. Existence with seven is open here.
