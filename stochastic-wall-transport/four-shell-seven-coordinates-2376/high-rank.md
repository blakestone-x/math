# The shell-32 field spans at least five dimensions

Use the [main proof](theorem.md) and assume $V=\operatorname{span}_{\mathbb R} P$ has dimension five or six. Work with complexified real coefficients. On $S_{2466}$ join distinct points whose difference is in $S_{32}-S_{32}$. The [checker](verify.py) gives a matching with 72 vertices on edges of squared length 64, another 48 vertices on edges of squared length 128, and 600 isolates. Each edge sum has a unique unordered representation in the entire $S_{2466}$. Thus the two endpoint coefficients of $Q$ are isotropic and mutually perpendicular by its unit norm.

The restriction of $Q$ to any component is separately perpendicular to $P$, since a mixed sum using different components cannot repeat. An isolate must vanish: its coefficient would annihilate $V$ and be isotropic in the complexification of at most a real line. On any active edge (at least one nonzero endpoint), both endpoint coefficients are nonzero and independent. Otherwise the restricted field is a scalar multiple of a constant isotropic vector; cancellation in the Laurent domain would again put that vector perpendicular to $V$.

## The diameter edges cannot occur

If the squared length is 128 the only possible low pair for the difference is $p,-p$ for some $p\in S_{32}$ by the diameter bound. Thus each endpoint coefficient annihilates all low coefficients except possibly one of these two, with opposite exceptions. Project the endpoint coefficients to $V_{\mathbb C}$. Both projections are nonzero by isotropy and the dimension of $V^\perp$. Removing one low coefficient leaves an annihilator of dimension at most one inside $V_{\mathbb C}$. These two annihilator lines are conjugate by reality. After independent nonzero scalings the endpoint coefficients consequently have the form
$$
                        X+\lambda n,\qquad \bar X+\mu n
$$
with $0\ne X\in V_{\mathbb C}$, and $n$ a real normal unit vector in the rank-five case (take both added terms zero in rank six). Rank six is already impossible by $X\cdot\bar X>0$. In rank five, isotropy and perpendicularity give
$$
 \lambda^2=-X\cdot X,\qquad \mu^2=-\overline{X\cdot X},\qquad
                  \lambda\mu=-X\cdot\bar X .
$$
Thus $|X\cdot X|=X\cdot\bar X$. Equality in the triangle inequality for the squares of the coordinates in a real orthonormal basis makes $X$ a constant phase times a real vector. It must then annihilate the exceptional low coefficient too, by conjugating the condition for the opposite one. This contradicts the span of $V$.

## Two interfering axes are incompatible

The remaining axial edges have endpoints $w\pm d$ with $d$ a signed coordinate vector of length four and $w\perp d$; $w$ has other absolute coordinates $(7,49)$ or $(35,35)$. Among these 72 vertices the only possible interference for shell 33 from another edge is, up to signed permutation, between the edges
$$
             (\pm4,7,49),\qquad (7,\pm4,49).
$$
Indeed test every difference for membership in $S_{33}-S_{33}$; there are 48 directed extra incidences, all of this form. For each such pair of edges the four cross sums are unique in the entire high shell by the checker. Thus if both edges were active their two coefficient planes $E_1,E_2$ would have totally isotropic sum in $\mathbb C^6$, of dimension at most three.

The map $Z\mapsto Z\cdot P$ is injective on this sum because its kernel lies in the complexification of at most a real line. On the first plane its image has the form
$$
                  L\,\operatorname{span}_{\mathbb C}
                          \{e_{(4,0,0)},e_{(-4,0,0)}\},
$$
with $L\ne0$ supported on $S_{16}$ in the last two coordinates. Indeed writing $X_\pm$ for the high endpoint vectors, the relation $e_{(4,0,0)}X_+\cdot P+e_{(-4,0,0)}X_-\cdot P=0$ shifts matched low frequencies by eight in the first coordinate. Thus $X_\pm\cdot P$ have only the opposite $\mp4$ first coordinate with the same transverse factor up to sign. The second image similarly uses a factor $M$ on $S_{16}$ in coordinates one and three, multiplied by the two second-axis exponentials.

The two planes of dimension two have a nonzero intersection. Its nonzero image is supported at first and second coordinates $\pm4$, hence third coordinate zero. No term of $L$ with nonzero third coordinate is possible, since the two first-axis translates are disjoint. Similarly $M$ has no such term. In this four-frequency rectangle the two image subspaces intersect in dimension one: in array notation one consists of arbitrary columns times a fixed nonzero row and the other of a fixed nonzero column times arbitrary rows. Their intersection is the line of the outer product. Thus $E_1+E_2$ has dimension three. It and its conjugate span $\mathbb C^6$ by isotropy and positivity. All six directions now pair with $P$ only on this rectangle. It follows that $P$ has at most two antipodal pairs and rank at most four, a contradiction.

Hence every active axial edge is isolated for both $P$ and $D$. The [edge lemma](theorem.md) gives the required contradiction. $\square$
