# Near-square rectangles with both singleton diameters side-parallel

**Theorem.** In the \(17\)-point Erdős–Pach \(2+1+1\) branch of exactly four disjoint diameter edges, suppose the paired center yields a nonsquare rectangle, the two singleton diameters are both parallel to rectangle sides, and the long/short side ratio is at most \(\sqrt{(1+\sqrt5)/2}\). Then there is no counterexample. This is a complementary aspect range to the [both-side-parallel large-aspect exclusion](both-side-parallel-sqrt-three.md); no result is asserted in the gap between the two ranges.

## 1. Force both singleton centers axial and separate both anchor bands

Normalize the rectangle to \((\pm u,\pm v)\), \(u^2+v^2=1\), \(u>v>0\), so the aspect inequality is \(v\ge(\sqrt5-1)/2\). The two singleton diameters cross and are perpendicular: one horizontal and one vertical. The [long-side-parallel lemma](README.md) forces the horizontal center axial. Its two near labels are below \(S=4v^2\) and its two far labels exceed \(T=4u^2\). Together with \(S,T,4\) these are seven levels, leaving at most one novel level.

Write the vertical singleton's unsigned horizontal and vertical center shifts as \(c,d\). Its global maximum near value comes from the larger-major endpoint \(1+d\), with the larger of its two horizontal offsets. For the very same endpoint and offset, the far label is larger by \(4v(1+d)\), and that far label is strictly \(<4\). Thus every vertical near label is \(<4-4v(1+d)\le4(1-v)\le4v^2=S\), where the last inequality uses \(v^2+v\ge1\).

If \(c,d>0\), the vertical near quartet \((1-v\pm d)^2+(u\pm c)^2\) has at least three values. They must use the sole novel label and have a middle tie (\(uc=(1-v)d\)), because only the two old horizontal near labels are below \(S\). Its vertical far quartet cannot also have a tie (which would require \(uc=(1+v)d\)), hence has four distinct values. All four exceed \(S\), yet none can be novel any longer, and the only old subdiameter levels above \(S\) are \(T\) and the two horizontal far values. Contradiction. So the vertical center is also axial.

For axial vertical shifts both far labels strictly exceed \(T\). A transverse vertical shift has every far value at least \((1+v)^2>T\), by \((1+v)^2-4u^2=(v+1)(5v-3)>0\). For the longitudinal vertical shift \(d\), the largest far value \(<4\) gives \(d<\sqrt{3+v^2}-1-v\), so
\[
 1+v-d>2(1+v)-\sqrt{3+v^2}>\sqrt3\,u.
\]
The second inequality holds already for \(v\ge8/13\): the left comparison function increases and \(\sqrt3\,u\) decreases. At \(8/13\), the former is \((42-\sqrt{571})/13>18/13\) and the latter is \(\sqrt{315}/13<18/13\). Thus even the lower vertical far value \((1+v-d)^2+u^2\) exceeds \(4u^2=T\). Both orientations now have two distinct values in each strictly separated band, all disjoint from the three base levels.

## 2. Three overlaps are impossible

Let \(t>0\) and \(q>0\) be the horizontal and vertical axial shift magnitudes. Their near means are \(2-2u+t^2\) and \(2-2v+q^2\), and their far means \(2+2u+t^2\) and \(2+2v+q^2\). Write their respective near half-gaps as \(2\alpha t,2\gamma q\) and far half-gaps as \(2\beta t,2\delta q\), with coefficients
\[
 \begin{array}{c|cc|cc}
 &\alpha&\beta&\gamma&\delta\\
 \text{longitudinal in its own orientation}&1-u&1+u&1-v&1+v\\
 \text{transverse in its own orientation}&v&v&u&u .
 \end{array}
\]
Choose horizontal type from the first pair of columns and vertical type from the second. For vertical transverse shifts, the same farthest-anchor bound as in the horizontal lemma gives \(q<u/2\): the square root factor is \(\sqrt{(3+v)/(1+v)}-1<1/2\) since \(v>3/5\). Horizontal transverse shifts have \(t<v/2\); both longitudinal shifts are \(<1/2\) by the corresponding axial shift bounds \(1-u,1-v\).

The eight near/far labels counted with multiplicities of the two shapes may give at most five distinct levels (three rectangle levels have been reserved). Thus there must be at least three overlaps, requiring a complete pair match in one band and at least one overlap in the other.

**Full near match.** Equality of means and half-gaps gives \(t^2-q^2=2(u-v)>0\) and \(\alpha t=\gamma q\), so \(\alpha<\gamma\). This excludes horizontal-transverse/vertical-longitudinal since \(v>1-v\). A far overlap would require \(t^2-q^2=\pm\beta t\pm\delta q\) because the far means differ by \(4(u-v)\). For both longitudinal, \(\beta t-\delta q=2(t-q)>t^2-q^2\), using the near width equality. For horizontal-longitudinal/vertical-transverse it is \(2ut>t^2-q^2\), again using the near width equality and \(2u>1>t\). In these cases all nonzero signed combinations have absolute value at least the positive difference, so no equality is possible. For both transverse the far half-width factors satisfy \(\beta t=\delta q=vt\), giving signed combinations \(0,\pm2vt\), while \(0<t^2-q^2<t^2<2vt\). No far overlap is possible.

**Full far match.** Now \(q^2-t^2=2(u-v)>0\) and \(\beta t=\delta q\), so \(\beta>\delta\). Only the two cases with horizontal longitudinal type are possible. A near overlap requires \(q^2-t^2=\pm\alpha t\pm\gamma q\). For both longitudinal, \(\gamma q-\alpha t=2(q-t)>q^2-t^2\). For horizontal-longitudinal/vertical-transverse, \(\gamma q-\alpha t=2ut=2u^2q/(1+u)>q^2\), since \(q<u/2<2u^2/(1+u)\). Again the positive difference exceeds the required quantity, excluding every signed combination. This completes the proof.
