# Shape and frequency checks

This note assumes the degree-envelope and bounded-window results for the projection deficit.

## Ties at fixed degrees

Goubko's Theorem 1, [arXiv:1502.01216v2](https://arxiv.org/abs/1502.01216v2), gives equality of the minimizing family with the family obtained by the generalized Huffman construction when the weights are degree-monotone. The walk's positive weights meet the hypotheses. The triangle packages have weight seven and every internal center has weight equal to its degree.

For any fixed feasible degree multiset the construction gives only one unlabelled shape in this application. Two leaves simply give a path. For at least three leaves the degree-two centers act first, producing paths extending the initial triangles. At every step equal active weights represent paths of equal length. After this stage the initial active weights are either $u$ or $u+2$, where $u\ge7$. The first nonfinal merge of degree at least three has weight at least $2u+3>u+2$. Thereafter all nonfinal outputs appear in nondecreasing order: inductively the next input list comes from later entries of the sorted queue, the arity cannot decrease and neither can the center weight. Thus the output can be appended at the back. Two successive merged outputs can tie only if the degrees coincide and the weights of all the inputs of those two merges are equal, since the earlier merge's largest input is at most the later merge's smallest input. By induction ties therefore always join equal rooted shapes. Ties cannot affect the resulting unlabelled tree, and completing the leaves to triangles preserves this assertion. The fixed-degree qualification matters when distinct multisets or leaf counts have equal objective values.

## Frequency of the extra degree profile

Write $X=48+16\sqrt6$. Let $N_*(R)$ count the orders $n\le R$ for which the exceptional degree list $(4^9,13)$ occurs in a minimizing graph. The same order of magnitude holds whether ties with other lists are allowed or excluded:
$$
N_*(R)=\Theta(\sqrt R).
$$

For the upper bound, the fixed profile has a positive continuous gap to the minimum of the unit-weight problem outside every neighborhood of $X$. In the cell containing $X$, its scaled cost is the average of two crossing quadratics. Their difference has a simple zero at $X$. Thus the unit deficit gap is at least $c|x-X|$ throughout the cell for a positive constant $c$, or locally near the crossing, which is sufficient. The endpoint gaps are understood by continuity. At a walk optimum with $T$ leaves, the within-count correction to the unit comparison is uniformly $O(1/T)$ over the finite list. Hence $T=X2^h+O(1)$, and the bounded leaf window gives $n=\frac23 X^2 4^h+O(2^h)$. Summing the lengths of these windows up to $R$ gives $O(\sqrt R)$.

For the lower bound, the witness orders in the rounding calculation use $L=\operatorname{round}(X2^h-26.79)$ and
$$
 n/L=\lfloor2L/3\rfloor+k_r+0.6056+O(1/L).
$$
Replace $0.6056$ by a parameter in a small closed interval around it. The three fractional parts stay strictly inside $(0,1)$. The finite truncated scores are continuous there and affine in the shift parameter $\gamma$. The certified endpoint comparisons are strict, the error bounds on tails are uniform, and below the frontier the omitted terms still cancel when comparing plans with the same leaf count. By compactness the strict margins therefore persist on some interval of positive length, uniformly over all three residues and bounded competing shifts. The asymptotic proof remains uniform there, or one can take a convergent subsequence of any hypothetical failures. For each sufficiently large $h$ this gives $\Omega(L)$ consecutive orders at which the extra profile is strictly optimal. Taking the last such full interval below $R$ gives $\Omega(\sqrt R)$ because its locations grow by a factor tending to four.

Each of the other 25 degree profiles has a strict witness in the unit envelope and thus wins on a fixed phase interval of positive width. The bounded leaf window places the walk optimum in that interval for all orders whose nominal phases stay in a smaller closed subinterval, at sufficiently large scales. The same geometrically growing interval argument now gives $\Theta(R)$ orders through $R$ for each profile.
