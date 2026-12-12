# Linear extraction for transverse witnesses in Erdős–Pach #132

**Theorem.** For each integer $K\ge1$, any set of
$$
n\ge 2^{1578360}K^{14783}
$$
distinct planar points determines more than $K$ positive distances occurring on at most $n$ unordered pairs. In particular the minimum number of these rare distances is $\Omega(n^{1/14783})$.

This is a classical refinement of [batch 1211](../effective-pooled-power-1211/theorem.md), not a new Lean verification. We replace the two successive independent-set selections in [batch 1209, §3](../effective-transverse-power-1209/theorem.md) by one selection retaining a fraction of the original class independent of its density in the ambient set. The other ingredients are the published proofs cited below. This is not an answer for all finite sizes, and no priority is claimed.

## 1. Bounded multiplicity in a transverse class

Let $A$ be the given set and $\Lambda$ its $J$ largest distinct distances. Fix $d\in\Lambda$ and a class $S$ of transverse witnesses as in batch 1209. Its ordered triples $(p,a_p,x_p)$ are directly congruent, with rotations from one representative in a common interval of width at most $0.01$ radians. Here $p$ indexes distinct sites, $x_p$ is a neighbor in the $d$-core,
$$
|p-a_p|=s>0,\qquad |x_p-a_p|=\lambda\in\Lambda,\qquad
|(a_p-p)\cdot(x_p-p)|\le sd/10 .
$$
In particular $d,\lambda>0$. We claim that **each site occurs as $a_p$ at most $J$ times**, before selecting any independent subset.

Fix a nonempty fiber $a_p=a$. Translate $a$ to the origin. In complex notation the points of this fiber may be written
$$
p=s e^{i\theta_p},\qquad x_p=\lambda e^{i(\theta_p+\phi)}
$$
with a single angle $\phi$, and all $\theta_p$ lifted into an interval of width at most $0.01$ by the rotation condition. Transversality excludes collinearity, so by reflecting the entire coordinate frame if necessary take $0<\phi<\pi$. Projecting perpendicular to $p-a$ gives $\lambda\ge\sqrt{0.99}\,d$. Hence
$$
\cos\phi=\frac{s^2+(p-a)\cdot(x_p-p)}{s\lambda}
\ge-\frac{d}{10\lambda}>-1/2 .
$$
Thus $\phi<2\pi/3$ and $\phi+0.01<\pi$. Choose $p_*$ with largest $\theta_p$. The squared distances
$$
|x_{p_*}-p|^2=\lambda^2+s^2-2\lambda s\cos(\phi+\theta_{p_*}-\theta_p)
$$
strictly increase with $\theta_{p_*}-\theta_p$ and start at $d^2$. The angles $\theta_p$ are distinct because the sites $p$ are distinct. All these distances belong to $\Lambda$, proving the claim.

## 2. Orienting the length graph locally

Join sites of $A$ at lengths in $\Lambda$. For **every** subset $U\subseteq A$, each such length still realized in $U$ belongs to its own top $J$ lengths: deleting sites cannot increase the number of distinct larger distances. By [Mehta's Lemma 4.1(b), Layers.lean, lines 148–155](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L148-L155), each of those lengths accounts for at most $(4J+1)|U|$ unordered edges. Thus each nonempty induced graph has a vertex of degree at most $2J(4J+1)\le10J^2$. Repeatedly delete such a vertex, orienting its edges outward toward the remaining vertices. The resulting orientation has outdegree at most $10J^2$.

Now let $S$ be any one witness class of batch 1209, §3. The conflict tests on distinct $p,q\in S$ are as follows, in both orders:

* Wide or pinned pair: test $|x_p-q|$ and $|y_p-q|$ for membership in $\Lambda$.
* Transverse: test $|x_p-q|$ and $|x_p-a_q|$ for membership in $\Lambda$.

Each test has the form $|f(p)-g(q)|\in\Lambda$. Each of the two maps has fibers of size at most $8J$: this holds for $x,y$ by the [core degree bound](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CoreDegree.lean#L123-L127), for $a$ by §1 and for the identity trivially. Count ordered pairs passing the test. If the underlying edge is directed from $f(p)$ to $g(q)$, there are at most $10J^2\cdot8J$ choices of $q$ per $p$. For the reverse edge orientation count instead from $q$. Thus one test accounts for at most $160J^3|S|$ ordered pairs. The undirected conflict graph has at most $320J^3|S|$ edges, since every conflict is witnessed by some ordered pair in one of the two tests.

An independent subset $S'$ therefore has
$$
|S'|\ge\frac{|S|}{1+640J^3}\ge\frac{|S|}{2^{10}J^3}.
$$
Indeed, the expected number of vertices preceding all their neighbors in a random order is the sum of reciprocal degrees-plus-one, bounded below by Cauchy–Schwarz. For the empty class use the empty subset. All required cross distances for distinct retained sites are strictly below the corresponding prescribed lengths: any distance outside $\Lambda$ is below every member of $\Lambda$, including the case of coincident cross sites. Thus **both** pairs of inequalities in batch 1209, §2 hold at once in the transverse case.

## 3. Exact thresholds

Suppose at most $K$ distances are rare. Keep [batch 1211, §§2–4](../effective-pooled-power-1211/theorem.md)'s parameters
$$
L=\lceil 2^{16}K^{1/4}\rceil\le2^{17}K^{1/4},\qquad
\alpha=1/L,\quad J=2^{105}K,\quad
\eta=(2^{12}LJ^2)^{-1}.
$$
The sharper $L\le65537K^{1/4}$ in its final averaging remains unchanged. We audit size assumptions separately instead of importing the old global cutoff.

**Witness extraction.** If the exceptional set $Z_d$ of batch 1209 has size greater than $\eta n$, one of its at most $2^{18}J^{17}$ classes has more than $\eta n/(2^{18}J^{17})$ sites. By §2 its independent subset has more than $\rho n$ sites where
$$
\rho^{-1}=2^{40}LJ^{22}.
$$
The rest of [batch 1209, §3](../effective-transverse-power-1209/theorem.md) now applies unchanged: two sites are impossible in a wide class; in a pinned or transverse class we have separated sites in $B_J$ with common anchor length $s>0$ and spacing at least $s/4$. Here $B_J$ denotes the first $J$ layers of successively peeled extreme vertices. Chain selection and $n\ge4J/\rho$ give a chain of more than $cn$ points for $c=\rho/(12J)$, with at most five points in any subchain of length at most $s$. The [sparse-anchor threshold of batch 1199, §2](../effective-mehta-threshold-1199/theorem.md) suffices since
$$
c^{-1}\le 2^{44}LJ^{23}\le2^{2476}K^{93/4},\qquad
2^{5000}J^{600}c^{-610}
\le 2^{1578360}K^{29565/2}\le n .
$$
The latter bound also dominates $4J/\rho$. Hence $|Z_d|\le\eta n$ as required.

**Inherited estimates.** For clarity $n\ge2^{35000}J^{14000}$, since $35000+105\cdot14000=1505000$. This last convenient bound covers the following other conditions, not the new witness extraction.

* The two-anchor counts need $n>8K^2+2$ and $n>2J^2+2$. The pooled short-distance proof of batch 1211 needs $n\ge8KJL$ and $n\ge2^{8050}J^{2430}$. The crossing and grid estimates impose no other large-size assumptions.
* The few-layer input at $I=3$ in batch 1211 uses exactly the [batch 1199, §3](../effective-mehta-threshold-1199/theorem.md) thresholds with $N=8748$, $s_0=J^{2/3}\le J$. Besides $5,2,1$ and $\lceil256N^2Js_0\rceil$, the two direct circle-call reciprocal densities are $2(4NJ^2+1)$ and $4(J+1)$. Both are at most $2^{17}J^2$, so their thresholds $2^{80}J(2^{17}J^2)^{21}$ suffice. The pinned-block anchor call has reciprocal density
$$
2(32N^2J^2+1)(42J^{15}+1)
\le 2^{33}J^2\cdot 2^6J^{15}=2^{39}J^{17}.
$$
Its threshold is at most $2^{28790}J^{10970}$. These are the actual inputs of the layer argument; the larger envelopes in prior batches need not be assumed.
* The rigidity and shared/split-support arguments of batch 1209, §§1, 2 and 4 are finite geometric statements. They require no further threshold. In particular the geometric conclusion on the cores outside $B_3$ still holds after adjoining the core neighbors of $Z_d$ to the exceptions.

Finally batch 1211, §4 gives the same contradiction. Across the rich top-$J$ lengths the mean number of core edges is greater than $3\alpha n/2$ by the unpeeled remainder, yet below $(1+1/4+1/8)\alpha n$ by respectively the few-layer count, nonexceptional exterior degrees and exceptional exterior degrees. Taking $K=\lfloor(n/2^{1578360})^{1/14783}\rfloor$ when positive gives the stated growth.

**Replay.** Run **python3 verify-linear.py** for the numerical inequalities. The replay does not check the geometric proofs or recompile Lean.
