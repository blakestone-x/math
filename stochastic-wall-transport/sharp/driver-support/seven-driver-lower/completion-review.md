# Independent review of the completion argument

**Verdict by claim.** PASS for the exact five-shell obstruction. PASS separately for the completion lemma, chord corollary, second-largest-shell theorem and spacing theorem for arbitrary $k\ge4$. These are mathematical reviews, not external review or formal machine verification.

Reviewed versions

- Seven.tex, SHA-256 6adbde5a21e868c5265f64790583679acc8f711505d0c209374bb3938590f186
- Completion.tex, SHA-256 28796b6a5e53cb9fcf0a009e78779c16babea54268457f5ae73c3f44cba09e4e

## 1. Completion and saturation

For integers $m,k\ge1$, take $k$ real, pure-shell, trigonometric-polynomial fields in $\mathbb R^{k+1}$, pointwise orthonormal, on distinct positive shells. Select the unique largest shell $T$ and denote its column by $B$. The determinant-minor vector $N$ is a finite Fourier field. Laplace expansion with a repeated column gives $N\perp F_j$ and the Cauchy–Binet identity gives $|N|^2=\det(F^\top F)=1$. Consequently $\sum_j F_jF_j^\top+NN^\top=I$.

The strict radius bound and the comparison at top doubled frequencies are separate steps. First, a hypothetical frequency $q$ of $N$ of maximal squared norm $>T$ gives a contradiction at $2q$. In any decomposition $2q=(q+h)+(q-h)$ with both vectors bounded by $|q|$, averaging squared norms gives $|h|^2=0$. The surviving outer product is nonzero. Second, at every $|p|^2=T$, the same calculation after the radius bound gives
$$
 n_p n_p^\top=-b_p b_p^\top,\qquad n_p=\widehat N(p),\quad b_p=\widehat B(p).
$$
This uses the complex **bilinear** outer product. If $b_p=0$, all diagonal entries force $n_p=0$. Otherwise choose $j$ with $(b_p)_j\ne0$. Comparing the $jj$ entry gives $(n_p)_j=\epsilon i(b_p)_j$ for some $\epsilon=\pm1$. Comparing the $j\ell$ entries for every $\ell$ gives $(n_p)_\ell=\epsilon i(b_p)_\ell$ with the same sign for this $p$. The sign may vary across frequencies. Reality forces opposite signs at $p$ and $-p$.

The **Hermitian** norm now gives
$\sum_{|p|^2=T}\|n_p\|^2=\sum_{|p|^2=T}\|b_p\|^2=1$.
Parseval uses normalized Haar measure and every term is nonnegative. Since $N$ also has unit norm, every other coefficient vanishes. This argument is insensitive to isotropic complex coefficients. Replacing the matrix identity by a scalar norm identity would fail here.

## 2. Chord condition

For $k\ge2$, order $Q$ as the second-largest shell $t$. If $p$ is in its support, $QQ^\top$ at $2p$ contributes a nonzero outer product. All smaller terms vanish there. A nonzero cancelling term in one of $BB^\top,NN^\top$ supplies an ordered pair of top frequencies $p+h,p-h$. Because $p$ and the two frequencies are integral, $h$ is integral. Adding and subtracting the squared norms gives $|h|^2=T-t>0$ and $p\cdot h=0$. No assertion of uniqueness of this pair is used. The chord condition therefore holds independently of all shell parities.

## 3. The fixed-plane contradiction

The signed-support induction in the small-span lemma and the orthogonality via unique cross sums are checked independently in RANK-RECONSTRUCTION.md. If $\dim\operatorname{coef}(Q)\le3$, it is exactly two. The single nonzero antipodal pair has separation $2\sqrt t$, larger than every lower support diameter. All $k-2$ lower fields therefore take values in the same fixed $(k-1)$-dimensional orthogonal complement $W$. For $k=2$ take its fixed unit vector $K$ and $c=0$. For $k\ge3$ apply completion in $W$ to those $k-2$ lower fields, with unique largest lower shell $c<t$. In particular completion for $k=3$ uses just one input vector in a plane. In all cases $-\Delta K=cK$ and $|K|=1$.

Choose the quarter-turn $J$ and oriented basis of the plane of $Q$ consistently so that $Q=e^{ip\cdot x}$ and $JQ=i e^{ip\cdot x}$. The relative change of basis between the orthonormal pairs $(JQ,K)$ and $(B,N)$ has continuous determinant in $\{\pm1\}$. The torus is connected, so one global sign change of $N$ puts it in $\mathrm{SO}(2)$. If $f=B\cdot JQ$, $g=B\cdot K$, then
$$
 B=fJQ+gK,\qquad N=-gJQ+fK,\qquad f^2+g^2=1.
$$
These are finite real polynomials, even at zeros of either component. Projection to the fixed plane and its identification with $\mathbb C$ preserve shell support. The translated supports of $f$ and $g$ must lie on the top sphere. Both signs of each scalar mode occur, so $|p+q|^2=|p-q|^2=T$ implies $|q|^2=T-t$ for either scalar. These eigen-equations remain true for the zero scalar. Projection to $W$ makes $fK,gK$ shell-$T$ eigenfields.

The product rule yields
$$
 \begin{aligned}
 f(-\Delta)(fK)+g(-\Delta)(gK)
 &= [f(-\Delta f)+g(-\Delta g)]K
 -2(f\nabla f+g\nabla g)\cdot\nabla K
 -(f^2+g^2)\Delta K\\
 &=(T-t)K-\Delta K.
 \end{aligned}
$$
The left side equals $TK$. Therefore $(t-c)K=0$, impossible. This proves the asserted lower bound of four real coefficient directions on the second-largest shell. No spectral gap, parity or uniform support cardinality has been used.

## 4. Fixed span of the lowest fields

For $k\ge4$ there is at least one field among the $d=k-3$ lowest. Their joint real coefficient span has dimension at least $d$ since their values are orthonormal. Equality would make a square orthogonal matrix in that fixed span. Its column outer products would sum to the identity. The largest of these $d$ distinct positive shells has a nonzero coefficient whose doubled-frequency outer product has no possible cancellation in the sum. This contradiction gives dimension at least $d+1=k-2$, including $k=4$. The spacing hypothesis uses the diameter $2\sqrt{s_{k-3}}$ of a ball containing each of the $d$ supports. It makes every one of their fixed spaces orthogonal to the coefficient space of $Q$. Thus the latter has dimension at most $(k+1)-(k-2)=3$, impossible.

## 5. Checks and comparison with hostile review

The companion arithmetic checker enumerates all top-shell pairs via direct complement lookup independently of the parity argument. It finds exactly 24 signed shell-2466 midpoints and verifies squared minimum separation 882. The two lower cross-sum lists have no multiplicity. This matches the hostile review and corrects the discarded exploratory minimum of 1152. The latter value is the squared distance from swapping 21 and 45. Moving 21 to the zero coordinate gives the smaller value 882. The draft's weaker bound by one coordinate of size at least 21 is valid.

Only the short numerical log was seen with the original theorem before reconstruction. I compared the hostile report and its code after verifying both drafts. The hostile review's alternative shortest-distance proof of the small-span lemma is valid. Its extension without a gap uses a Laurent-unit identity and a scalar-product differentiation. The independent proof in RANK-RECONSTRUCTION.md uses support preservation of multiplication instead. The stronger completion argument here eliminates the need for both of these additional proofs and also removes the parity hypothesis.

**Scope.** No transfer from a stochastic wall-transport optimizer to a pointwise five-column pure-shell frame was checked as part of this review. No sufficiency claim at seven coordinates follows.
