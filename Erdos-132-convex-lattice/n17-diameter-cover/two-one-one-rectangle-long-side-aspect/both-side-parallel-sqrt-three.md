# Both singleton diameters side-parallel: a ratio \(\sqrt3\) exclusion

**Theorem.** In the \(17\)-point Erdős–Pach \(2+1+1\) branch of exactly four disjoint diameter edges, suppose the paired center's rectangle has long/short side ratio at least \(\sqrt3\), and each singleton diameter is parallel to a side of that rectangle. Then there is no counterexample. This threshold is about the **both-side-parallel** case; the [ratio-two exclusion](ratio-two.md) covers one long-side-parallel singleton with arbitrary second direction.

Normalize the rectangle to \((\pm u,\pm v)\), \(u^2+v^2=1\), \(u>v>0\). The target aspect inequality is \(v\le1/2\). The singleton diameters cross strictly, hence cannot be parallel to each other; one is horizontal and long-side-parallel, and the second is vertical. The [long-side-parallel reduction](README.md) forces the horizontal center axial. Its four near/far labels to the rectangle plus the rectangle's three base levels \(S=4v^2,\ T=4u^2,\ 4\) already use seven levels; none lies in the open middle interval \((S,T)\). There is room for only one novel label in the entire counterexample.

Write the vertical center coordinates in absolute value as \(c,d\ge0\), so its endpoint majors are \(1\pm d\), and their unsigned minor is \(c\). At least one of \(c,d\) is positive. Both endpoints are in opposite vertical ears, with \(1-d>v\) and \(c<u\). The larger-major endpoint's near-large squared length and the smaller-major endpoint's far-small squared length are
\[
 (u+c)^2+(1+d-v)^2,\qquad (u-c)^2+(1-d+v)^2.
\]
Both lie strictly in \((S,T)\). For the first, strict upper bound \(T\) is the near-ear fact, while its lower bound is \(\ge2-2v\ge4v^2=S\), strictly if the last inequality is equality because \((c,d)\ne(0,0)\). For the second, \(1-d>v\) gives the lower bound \(S\), while its upper bound is \(\le2+2v\le4u^2=T\), again strict in the equality case since at least one shift is nonzero. They must therefore coincide, giving \(d+uc=v\). Put \(w=uc=v-d\); their common novel value is
\[
 m=(u+c)^2+(1-w)^2=2-v^2+(1+1/u^2)w^2.
\]

If \(c,d>0\), the larger-major endpoint's near-small label \(m-4w\) and smaller-major endpoint's near-large label \(m-4(1-v)(v-w)\) are both strictly smaller than \(m\). As near values \(<T\), they must both be \(\le S\). But
\[
 \min(w,(1-v)(v-w))\le\frac{v(1-v)}{2-v}\le\frac16 .
\]
The second inequality follows from \((3v-2)(2v-1)\ge0\) for \(v\le1/2\). Therefore the larger of those two near labels is at least \(2-v^2-2/3\ge13/12>S\), contradiction.

If \(c=0\), then \(d=v\), and the larger-major endpoint has a far squared anchor distance \(2+4v+3v^2\). For \(v\ge1/\sqrt5>2/5\) this exceeds 4, impossible; for \(v\le1/\sqrt5\) the previously proved ratio-two exclusion applies. (We do not need equality in these ranges.)

If \(d=0\), then \(c=v/u\) and both endpoint majors are 1. For the horizontal singleton, let \(t\) denote its nonzero axial shift; \(t<v/2\) holds transversely by the prior reduction, and longitudinally by \(t<1-u=v^2/(1+u)<v/2\). Use a vertical endpoint and the horizontal endpoint with matching horizontal sign, choosing the vertical endpoint on the side opposite the transverse center shift if that is the horizontal type. Their squared cross-distance \(C\) exceeds \(1\ge S\): transversely it is \((1-c)^2+(1+t)^2\); longitudinally it is \((1-c\pm t)^2+1\), with nonzero horizontal component since \(1-c-t>u-c\ge\sqrt3/2-1/\sqrt3>0\). Relative to the centered hypothetical value \(C_0=(1-c)^2+1\), the increase is at most \(2t+t^2<v+v^2/4<2v\). But \(m-C_0=2c\ge2v\) by \(c=v/u\). Thus \(S<C<m<T\), a second novel middle label. This finishes the remaining case, inclusively at \(v=1/2\).
