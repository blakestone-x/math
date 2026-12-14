# Concentration before any merging

Use the finite-network hypotheses and notation of [the theorem](theorem.md). For a connected face $F$ write $f_F=|F|$, $R_F=P(F;Q)$ and $W_F$ for its total trace length on the four walls. Its full plane perimeter after extension by zero is $R_F+W_F$. Every face has
$$
 0<f_F\le a+e\le a+E.
$$
The first bound below concerns all faces, not just the nine retained ones.

## 1. A wall charge and nested corner traces

Take
$$
 t=.59,\quad J_F=R_F+t W_F,\quad
 g=\arcsin(t)+t\sqrt{1-t^2},\quad
 w=2\sqrt{\pi/2+g},\quad c=2\sqrt{\pi/4+g+t^2}.
$$
We prove
$$
 2L+4t=\sum_F J_F
 \ \ge\ w\sum_F\sqrt{f_F}-4(w-c)\sqrt{a+e}. \tag{1}
$$

If there is no wall trace of positive length, plane isoperimetry gives $J_F\ge2\sqrt{\pi f_F}$. For trace on only one wall, say $x=0$, take the unit disk centered at $(t,0)$ clipped to $x\ge0$. For trace on just two adjacent walls, take the unit disk centered at $(t,t)$ clipped to both positive coordinate half-planes. The bodies have areas $\pi/2+g$ and $\pi/4+g+t^2$ respectively: integrate $\sqrt{1-r^2}$ from 0 to $t$, using $2t^2<1$ in the two-wall case. Their support in each relevant outward wall normal is zero, and on a free normal $\nu$ the support is at most $1+b\cdot\nu$ for the corresponding disk center $b$. Constant-vector flux over the whole boundary gives $\int_{\rm free}b\cdot\nu=tW_F$. By planar anisotropic isoperimetry, the full support integral is at least $2\sqrt{|K|f_F}$ for a convex body $K$; see [Figalli, Maggi and Pratelli, (1.4) and (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translation to put zero in the interior preserves the whole integral. This gives $J_F\ge w\sqrt{f_F}$ and $J_F\ge c\sqrt{f_F}$ respectively.

If a connected face has trace on opposite walls, say left and right, its horizontal projection spans the square, so almost every vertical slice has positive length in it. The full perimeter is at least 2 by slicing in the plane. If almost every vertical slice is not full, the relative perimeter is at least 1 by the same slicing inside the square. Otherwise a positive-measure family of full vertical slices implies almost every horizontal slice has a positive intersection too. In either direction the measure of full slices is at most $f_F$. Thus each of the two integrals of the absolute coordinate normal over the free boundary is at least $1-f_F$, and $R_F\ge\sqrt2(1-f_F)>1$. In both cases,
$$
 J_F=(1-t)R_F+t(R_F+W_F)\ \ge\ 1+t>w\sqrt{a+E}.
$$
This also covers trace on three or four walls.

It remains to justify why the less favorable adjacent-wall price need be paid at most four times. Fix such a pair, using the first quadrant. From each face whose positive traces are on **exactly** this pair take a simple crosscut in it between interior points of one open trace interval on each wall. Such paths exist by open connectedness and by choosing the short terminal pieces inside the trace neighborhoods. The crosscuts of different faces are disjoint. Their endpoints are ordered the same way from the common corner on both walls, since interlacing endpoints would force intersection. No uniqueness of a face touching the corner is being supposed.

For each consecutive pair let $G$ be the inner and $F$ the outer face. In the open quadrant take the component $U$ of the complement of the relative closure of $F$ containing $G$. The outer crosscut traps $G$ on its corner side: a point near the chosen inner endpoint lies there and the whole of $G$ is connected. It also traps $U$ there. This pocket stays away from the other two square walls. Along every positive-length free boundary piece of $U$ the other face is $F$, since its relative boundary in the quadrant lies in the closure of $F$ and the network is finite. The sets involved have finite perimeter; equivalently $U$ fills a union of faces up to null sets, not retaining any of their internal interfaces. Hence
$$
 J_F=J_{F\cup U}+R_U-t W_U.
$$
The extra trace of the union is exactly the trace of $U$, disjoint from that of $F$ up to length zero. The union still uses at most these two walls, so its $J$ is at least $c\sqrt{f_F}$. Constant flux of $(1,1)$ gives $W_U\le\sqrt2 R_U$. Reflecting $U$ in both walls and using the plane inequality gives $R_U\ge\sqrt{\pi |U|}$. Thus
$$
 J_F\ \ge\ c\sqrt{f_F}+(1-\sqrt2t)\sqrt{\pi f_G}
 \ \ge\ c\sqrt{f_F}+(w-c)\sqrt{f_G}.
$$
For a fixed wall pair use this bound once per outer successor and the unaugmented $c$ bound for the first face. All except the last face now have the full $w$ coefficient in the sum. There are four choices of the pair, proving (1).

## 2. Normalization within labels

Let $a_i=|F_i|$ be the true mass of label $i$. For each individual face $F$ of that label set $m_F=af_F/a_i$. The new masses sum to $a$ **per label** and keep the order within it; no geometry has been changed. The comparison back to true areas is
$$
 (1-9e)m_F\ \le\ f_F\ \le\ (1+9e)m_F.
$$
Write $p=\sqrt a=1/3$ and $\Xi=\sum_F\sqrt{m_F}-3$. For label $i$, the excess of its normalized root sum over $p$ is nonnegative and scales by $\sqrt{a_i/a}\ge1-9e$ when returning to true areas. Also
$$
 \sum_i\sqrt{a_i}\ge 3-\frac{e}{p+\sqrt{a-E}}>3-1.53e
$$
when $e>0$, with the weak bound also at zero. This follows by ignoring gains at excess labels and rationalizing at deficit labels. Consequently
$$
 \sum_F\sqrt{f_F}\ge3-1.53e+(1-9e)\Xi.
$$
Using $w>3.27305$, $0<w-c<.27912$ and $\sqrt{a+e}\le p+1.5e$ in (1), if $\Xi\ge.219$ then
$$
 \Phi\ge
 \tfrac12\big[3.27305(3-1.53e+(1-9e)\cdot .219)
       -4\cdot .27912(p+1.5e)-4t\big]+Pe.
$$
The right side is affine in $e$; at $0,E$ the downward-rounded values are $3.901893975,3.904148422$, both above $T$. Thus $\Xi<.219$.

## 3. A total-area and an individual-area bound

Keep one largest face of each label and call all remaining faces satellites. Let $s_i$ be the **normalized** satellite mass of label $i$, so every normalized piece of that label is at most $a-s_i$, its retained piece. Let $H=a/2$ and $s_0=.065$; then $H<s_0<2a/3$. At $0\le s_i\le H$ the normalized excess for this label is at least
$$
 h(s_i)=\sqrt{a-s_i}+\sqrt{s_i}-p.
$$
For $H\le s_i\le s_0$ it is at least
$$
 k(s_i)=2\sqrt{a-s_i}+\sqrt{2s_i-a}-p.
$$
Indeed the root sum at fixed total mass with a cap on each piece is minimized by filling as many caps as possible followed by at most one remainder, by repeatedly transferring mass from a smaller to a larger unsaturated piece. If $s_i\ge s_0$ use the larger cap $a-s_0$ and hence the bound $k(s_0)$.

Both functions are increasing and concave on their respective closed intervals and agree at $H$. If $\sum s_i\ge s_0$, truncate and reduce the arguments to have sum $s_0$, never increasing these bounds. If all arguments are at most $H$, concentrate them under that cap to get $h(H)+h(s_0-H)$. Otherwise exactly one is $H+v>H$; concentrating the rest gives
$$
 k(H+v)+h(s_0-H-v)
$$
which is concave in $0\le v\le s_0-H$. The two endpoint values $h(H)+h(s_0-H)$ and $k(s_0)$ both exceed $.219$. This contradicts the preceding bound. In true areas, with $Z=.067$,
$$
 z=\sum_{\rm satellites} f_F\le(1+9E)\sum_i s_i
 <(1+9E)s_0=.0669305< Z.
$$

Each individual satellite of label $i$ has at most the true area of the retained face of that same label, so **twice its area is at most $a_i$**. This applies also when largest faces tie. Hence $f_F\le(a+E)/2<b=.0573$. This is not a cap on a connected block of satellites. Since $Z<2b$, concentrating under this individual cap yields
$$
 \sum_{\rm satellites}\sqrt{f_F}
 \ \ge\ R(z):=\sqrt{\min(z,b)}+\sqrt{(z-b)_+}.
$$
The [scalar checks](coverage.md) round all irrational comparisons outwards. The remaining arguments use the true areas only.
