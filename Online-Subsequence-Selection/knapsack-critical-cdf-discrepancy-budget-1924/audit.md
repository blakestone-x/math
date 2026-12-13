# Independent review: exact signed CDF-error budget

**PASS** on both the fixed signed interval theorem and the intrinsic minimum theorem. Internal mathematical review, not external peer review or kernel verification.

Exact SHA-256: theorem.md e77536aebc5385a4735e17afc38a37c6611ee5b9848230d5a7b8fcc032a23ad2, verify.py 7ebcc7ce9490c723bb29c2e6fa8271c767c183c9b02e31a8dfde912fc094f0ab, replay.txt 4ae8fe14abfb7b0db41c360b62e8007fed359595a458c141dceb3dd0c070865b. Sorted checksum aggregate 4907e8024b7d68efeef46452d084155470643ebc7b619273584fb6323c989ef8. Cold isolated replay matched byte for byte. I read the pinned 1864 theorem at ef82da05, including the rank convention, kernel sign, all three realizations and equivalence via translated measures.

## Rank transfer and necessity

Under the tail assumption the reciprocal quantile is $G(r)=(ar)^2+ar b(r)$ with bounded $b$. Right continuity is correct because the generalized inverse in rank is left continuous and the coordinate decreases. Division of $dG$ by $ar$ gives (5), including any jumps. The weighted size distribution on the small-rank range is the pushforward of rank Lebesgue measure; at a split rank the unweighted integral through that rank lies between the left and right CDF values at $t=y(v(r))$. This also handles a gap immediately below or above the atom using the inverse convention. In the substitution into this integral the coefficients are $a_0/(1-2a)=1$ and $a_0/a=2d$, and the normalized signed error is
$$
 ar\big[(1+b/(ar))^{d+1/2}(1+2d T_{2d+1}b/(ar))
              -(1+b/(ar))^{1/2}\big]
   =d(b+2T_{2d+1}b)+O(1/r).
$$
The error is uniform on every tail with a fixed bound on $b$. The additional dilation term cannot be discarded from this identity, but its fixed-window increments tend to zero and hence it does not affect the profile under $K'$. Integration by parts gives the convolution sign in (4). The half-unit shift applies to integral expected deficits, not sampled counts.

An increasing 1-Lipschitz clip preserves the lower increment bound since its right side is nonpositive. The exponentially weighted supremum dominates twice the error divided by $\gamma$, tends to zero, and its derivative bound follows by taking ratios at two points. The signed derivative of the clipped and damped product is at least $-\gamma\,dr$, including at upward jumps. Extending by the joining value introduces no jump. This preserves the exact numerical discrepancy bound, including zero width.

## Inversion and the three realizations

For $\alpha=2d+1$ the composed dilation kernels give $2T_\alpha T_{\alpha+2}=T_\alpha-T_{\alpha+2}$ by integration in either order, validating (9) on bounded inputs. The offset interval is nonempty because the original primitive's oscillation is bounded by the prescribed width after division by $d$. Doubling successive choices of near-extremal points gives linear interpolation with slope $O(1/r)$ and allows the two target extrema, even when the original primitive converges. The inverse changes the derivative lower bound only by $O(1/r)$.

The moving mollifier has positive weights, shift $O(1/r)$ and derivative of its shifted argument $1+O(r^{-2})$. Hence its averaged lower derivative bound and moving $L^1$ error are valid; the logarithmic damping makes $G_s$ strictly increasing. On each mesh cell the other two constructions are between the two endpoint values for $G_s$, not necessarily for $b_s$. Changing the quadratic and linear prefactors over one cell costs only $O(1/r)$ after division by $ar$. The telescoped $G_s$ increments give moving $L^1$ convergence. In turn the dilation tail of the difference tends to zero by summing unit intervals. Thus the realized normalized split error lies in the local primitive range up to a vanishing error. The lower derivative bound protects a high value on its right and a low value on its left over distances $r^{-1/2}$, larger than the whole smoothing and cell scale. This recovers both endpoints, not only containment. The singular interpolation remains a homeomorphism on each cell mapping a Lebesgue-full rank subset to a null size set, as in 1864.

For the atomic realization the split-rank values approach both CDF endpoints of each atom. In support gaps the normalized error has the stated strictly negative derivative for all sufficiently small sizes. Endpoints therefore control the full tail and the split extrema force the actual upper and lower limits. A right-continuous normalized error with left limits and only upward jumps crosses each intermediate level on a descent, so its entire cluster interval is the specified closed interval.

## Intrinsic minimum

A translated vague limit has discrepancy at most the moving-window quantity by testing intervals with non-atomic endpoints and approximating the desired endpoints. Conversely, near-extremal intervals of bounded length admit a translated subsequence with limiting length $w$. The closed and open interval bounds for the limiting measure control the two respective signs of discrepancy. The possible collapse to $w=0$ retains the atom in the upper bound; the lower bound is then trivial. The translated-limit equivalence in 1864 makes the supremum independent of the representative. The growing windows for recentering may be chosen as slowly as needed, and both adjacent midranges control each interpolated segment. Their slopes tend uniformly to zero, so the new primitive differs by a profile-invisible drift. The clipping lemma achieves discrepancy at most the intrinsic lower bound, hence exactly that bound. The centered signed interval gives the two minima at once.

## Supplement

Run python3 -IB independent.py. A power tail on the unit interval was modified by collapsing a short interval on either side of a selected size into an atom. Direct CDF, weighted-rank and dilation formulas agreed for 378 negative and 378 positive split errors, including half-integral powers. A separate 729 shrinking-window checks retain whole jumps for alternately perturbed combs. These tests are finite diagnostics only.

SHA-256: fc5cb67d1b753a09990b2e91db111e25c4a628325c7887d675d5886be81b38cd (independent.py), 64cc710cf6d9757dc3973a76500e67883eb082a1d08409b1970cd7945bfdeb37 (independent.txt).

Signed: discovery lane, independent mathematical review, 2026-12-13.
