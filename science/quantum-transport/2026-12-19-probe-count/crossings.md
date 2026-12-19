# A spacing loss from crossing straight lines

**Proposed rigidity theorem for the directional probe limit.** A continuum density of probe occupations gives a lower bound on the entropy required to cross active intervals. The density bound cannot be sharp if two different ranges of line slopes contribute positive ordinary densities at the same energies and occupations on a set of positive area. This holds for any arrangement of probes, including coordinated spacings, arbitrarily large clusters and simultaneous crossings of many lines. The result concerns equality for a given limiting distribution of lines. It does not identify the globally optimal distribution.

We use the fixed-bias model and notation of *A probe must follow one line across the whole energy axis*. In particular $x=(E-\mu)/T$, $\phi(x)=1/(2\cosh(x/2))$, $D$ is the open region of active gaps between the four limiting external arguments, and $\Delta S$ is the integrated routing cost of the balanced device. Thus $\Delta S\le(\kappa+o(1))(P_*-p)$ for achieved power at least $p\uparrow P_*$, with $\kappa=(2+P_*)/3$.

## Statement

Consider a sequence approaching $P_*$, with $m\to\infty$ probes. Extract a vague limit $\mu$ of the empirical line measures
$$
 \mu_m=\frac1m\sum_{i=1}^m\delta_{(s_i,t_i)},\qquad x_i(E)=s_i E+t_i,
$$
on $[0,\infty)\times\mathbb R$. Zero slopes may arise in the limit, and mass may escape. Let $\nu$ be the image of $dE\,d\mu(s,t)$ by $(E,s,t)\mapsto(E,sE+t)$. Write $f$ for its density with respect to area, allowing an additional singular part. For a slope band $B$ write $f_B$ for the corresponding density when $\mu$ is restricted to $s\in B$.

Take the limit inferior along the same subsequence that realizes this vague limit. To study the original limit inferior, choose a subsequence approaching it before extracting the measure. Then
$$
 \liminf m\Delta S\ \ge\ \mathcal C(\mu)
 :=\frac12\iint_D\frac{\phi(x)^2}{f(E,x)}\,dx\,dE. \tag{1}
$$
A zero denominator means infinity. If $\mathcal C(\mu)$ is finite, the inequality is **strict** whenever two bounded slope bands $B_1,B_2$ at positive distance have $f_{B_1}f_{B_2}>0$ on a set of positive area inside $D$. Bands can be enlarged to continuity sets of the slope marginal while maintaining a positive distance. In particular equality requires a single slope almost everywhere in the ordinary-density part of the joint distribution inside $D$. Indeed any non-point conditional distribution of slopes assigns positive masses to two intervals from a countable family of separated bands.

## Tracking the spacings during crossings

Here is a finite inequality. Take $N$ affine trajectories on an interval $[u,v]$ with slopes in $[0,V]$ divided into two classes, each slope in the second class strictly greater than all slopes in the first. Write $X_1(E)\le\cdots\le X_N(E)$ for the ordered positions and $g_k=X_k-X_{k-1}$ for $k\ge2$. Suppose $h(E)\ge0$ is piecewise linear with $h(u)=h(v)=0$, $h\le H/m$, $|h'|\le K/m$ for some $m\ge N$. Define the excesses
$$
 Z_k=\max_{1\le j\le k}\{X_j-X_k+(k-j)h\}.
$$
Equivalently $Z_1=0$ and $Z_k=(Z_{k-1}+h-g_k)_+$. Call $k$ crowded if $Z_k>0$ and write $n(E)$ for the number of crowded indices. For each pair from different classes with a crossing inside the interval let $E_{ij}$ be the crossing energy. Then
$$
 \int_u^v n(E)\,dE\ \ge\
 \frac{2\sum_{i,j}h(E_{ij})}{V+NK/m}. \tag{2}
$$

To prove this, attach the sign $-1$ to each member of the first class and $+1$ to each member of the second. Denote the sign at rank $k$ by $\epsilon_k(E)$. Consider $\sum_k \epsilon_k Z_k$, which vanishes at the two endpoints. Between crossings the derivative has magnitude at most $(V+NK/m)n(E)$ almost everywhere. Indeed any positive maximum is obtained at an index $j$ with derivative $s_j-s_k+(k-j)h'$ using the current ranks, while a zero excess has zero derivative almost everywhere on its zero set. At a crossing of consecutive unequal classes the faster line moves to the right and $Z_{k+1}-Z_k=h$. Thus the signed sum jumps upward by $2h$. A multiple crossing can be sorted by adjacent exchanges at that instant. Every exchange between different classes contributes the same $2h$, and exchanges within a class cost zero. Identical lines in the same class may retain an arbitrary fixed tie order. Summing the changes proves (2).

For a consecutive run of $b$ crowded indices the corresponding $b$ gaps sum to strictly less than $bh$. This follows by telescoping the recurrence from the preceding zero. Consequently, for $a>FH$ and any numbers $d_k\le F g_k$,
$$
 \sum_{k\ge2}(a-md_k)_+^2\ge (a-FH)^2 n(E). \tag{3}
$$
Apply Jensen to each run. If other probe lines subdivide a gap, its charge on the left can be replaced by the sum over the smaller pieces, since even one of these pieces gives at least the original charge. This permits selecting just the two classes of interest.

## A local lower bound with a crossing term

Let $Q$ be an open rectangle with closure strictly inside $D$ and $\nu(\partial Q)=0$, and let $F_Q=\sup_Q\phi$. Use the interval of energies of $Q$ for (2). Select any two classes as above staying inside its vertical slices throughout that interval. For a constant $a>0$ and $0<H<a/F_Q$, the contribution of this rectangle to $m\Delta S$ is bounded below by
$$
 a\iint_Q\phi -\frac{a^2}2\nu(Q)
 +\frac{(a-F_QH)^2}{m}\,
   \frac{\sum_{i,j} h(E_{ij})}{V+NK/m}
 +o(1). \tag{4}
$$
Here the first integral is with respect to area. Contributions of disjoint rectangles add. The parameter $m$ in (2) is the total number of probes in the entire device.

To verify (4), split each vertical slice at its interior probe positions and let $d$ range over the resulting angular gaps, with angular length given by integrating $\phi$. Count identical lines with their full multiplicities, including the resulting zero-length gaps. They cost zero in the divergence bound and still occur in the tangent sum. For large $m$ the compact rectangle lies in actual active gaps. The clipping and crossing argument of the companion paper charges each $d$ at least $h_C(d)=d^2/(2+Cd)$ for one common finite $C$ on any fixed finite family of rectangles. With $b=a/m$ there is an exact tangent remainder
$$
 h_C(d)-h_C(b)-h_C'(b)(d-b)
 =\frac{4(d-b)^2}{(2+Cd)(2+Cb)^2}.
$$
After multiplication by $m$ the tangent sum integrates to the first two terms in (4) up to $o(1)$, since $m h_C'(b)=a+O(1/m)$ and $m(h_C(b)-b h_C'(b))=-a^2/(2m)+O(m^{-2})$. The normalized integrated count of interior probe positions tends to $\nu(Q)$. Indeed the image measures converge vaguely on bounded sets. Large slopes can spend only $O(1/s)$ energy length there, and bounded slopes with sufficiently large intercepts miss the set. This proves convergence by continuous approximation and the boundary assumption.

Retain the tangent remainder only when $d<b$. Its scaled value then bounds $(1-O(1/m))(a-md)_+^2/(2m)$ from below. The angular length between any two selected neighbors is at most $F_Q g_k$. Apply (3), subdividing by other probe points as needed, followed by (2). This proves (4). The errors for fixed $Q,a,H$ vanish even if the two classes contain a positive fraction of all probes, since the crowded count is at most $m$.

## From the local estimate to strictness

First drop the crossing term. Taking the supremum of the linear and quadratic terms of (4) over finite disjoint families of rectangles and nonnegative constants gives exactly $\mathcal C(\mu)$. For clarity, the same supremum over measurable fields $a(E,x)\ge0$ is
$$
 \sup_a \left[\iint_D a\phi\,dx\,dE-\tfrac12\int_D a^2\,d\nu\right].
$$
Set $a=0$ on a support of the singular part of zero area. On the remaining set use $a=\phi/f$, with truncation and compact exhaustion. Pointwise optimization gives (1), including infinite values. Bounded fields on compact subsets may be approximated in $L^2$ of area plus $\nu$ by continuous functions and then by rectangular step functions. Grid boundaries can avoid the countably many exceptional coordinate levels charged by $\nu$. Thus rectangles suffice. This argument applies unchanged to the open complement of any closed rectangle in $D$.

Suppose the two densities overlap and $\mathcal C(\mu)<\infty$. Enlarge the bands to marginal continuity bands if necessary. Let $V$ bound their slopes and $\eta>0$ be their separation. Choose a point $(E_0,x_0)$ in the overlap where $0<f_0=f(E_0,x_0)<\infty$ and both band densities are finite and positive. Choose it also as a differentiation point for $\nu$ and $\phi^2/f$ in two dimensions, and for the two projected measures at the fixed energy $E_0$ in one dimension. These are full-area conditions. For the last assertion, the family of projected measures is the disintegration with respect to $dE$. The singular part of each band measure is supported on an area-null set whose vertical sections are null almost everywhere. Hence the one-dimensional densities coincide with $f_{B_i}(E,\cdot)$ almost everywhere by Fubini and differentiation.

Take a small rectangle $Q_r$ with energy radius $r$ and argument radius $(V+\eta)r$ about this point. Choose radii avoiding charged boundaries. Use the constant price $a=\phi(x_0)/f_0$ there. The first two terms of (4) differ from the optimal local contribution $\tfrac12\iint_{Q_r}\phi^2/f$ by only $o(r^2)$ as $r\downarrow0$.

Select in each band the lines with $|x_i(E_0)-x_0|<\eta r/8$, again avoiding charged boundaries. They stay inside $Q_r$ throughout its energy interval. At fixed $r$ their counts $N_i$ divided by $m$ tend to the masses of the corresponding bounded line sets. Each mass is $(\eta r/4) f_{B_i}(E_0,x_0)+o(r)$ by one-dimensional differentiation. In particular both are bounded below by a positive multiple of $r$, and $N/m=O(r)$ in the limit. Every interclass pair crosses within $r/4$ of $E_0$ by the separation of slopes.

Put $H=a/3$ and take $h=H/m$ on the middle half of the energy interval, tapering linearly to zero at its ends. Then $K=2H/r$, $F_Q\le1/2$ and $\sum h(E_{ij})=H N_1N_2/m$. The crossing term of (4) has limit inferior at least $c r^2$ for some $c>0$ independent of sufficiently small $r$. This dominates the local $o(r^2)$ loss. Take one such fixed $r$ and approximate the optimum outside $\overline Q_r$ by disjoint rectangles. The resulting global lower bound is strictly larger than (1).

## Scope

The estimate distinguishes ordinary overlap of slopes from a single fold point of zero area. Single-slope projections can still have poor spacings. Whether a minimizing continuum measure can be attained with uniform projected spacings remains open. In particular this rigidity statement alone gives no numerical increment to a universal lower bound without information on near-minimizing measures.
