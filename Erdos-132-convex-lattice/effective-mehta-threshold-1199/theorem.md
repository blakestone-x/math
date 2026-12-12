# Making Mehta's large-set threshold explicit for Erdős–Pach #132

**Quantitative corollary.** For each integer $K\ge1$ put
$$
L=6((K+1)^2+1),\qquad F(K)=2^{\,K\cdot6^{\,200L+10}}.
$$
Every set of $n\ge F(K)$ distinct points in the Euclidean plane determines **more than $K$** positive distances occurring on at most $n$ unordered pairs. In particular, for $K=1$ it suffices that
$$
n\ \ge\ 2^{\left(6^{6010}\right)} .
$$
This is an upper bound on a sufficient threshold, not a lower bound on the size of a counterexample. It neither resolves the first question for all $n\ge5$ nor makes a brute-force check practical.

**Attribution and status.** This is a classical extraction from [Dwij Mehta's Lean development](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md) for [problem 132](https://www.erdosproblems.com/132), pinned to commit `83ad87b6d1ca47cb606b9518ca75f7042833d17f`. Mehta proves divergence and the eventual two-distance theorem. The argument here supplies explicit upper bounds on the threshold witnesses inside those proofs. It depends on the cited geometric and combinatorial proofs; the strengthened numerical conclusion is not itself a Lean-checked theorem. We do not identify an arbitrary witness from an existential with a specific value: at each use, rerun the indicated proof with the supplied valid inputs and its displayed witness. No optimality or priority is claimed.

## 1. The final contradiction and the thresholds it needs

Let $B_i$ be the union of the first $i$ extreme-vertex peeling layers and set $\alpha=1/L$. A rich distance occurs on more than $n$ unordered pairs. Assume there are at most $K$ rare distances.

In [FewAuxArcs](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxArcs.lean#L30-L81), replace the compactness cover of the unit circle by the 36th roots of unity. Any unit vector is within angular distance $\pi/36$, hence chord distance at most $\pi/36<1/11$, of some root. This gives exactly the open-ball cover needed there; the rest of the frame argument is unchanged. The [arc count](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxArcs.lean#L222-L232) and [few-layer constant](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L394-L409) can therefore use
$$
M_0=81\cdot36=2916,\qquad C_0=16 M_0^2+1 .
$$
Use [Main](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Main.lean#L187-L305) with $M=200L+1$, $I_0=2$, and successive $(I,J)=(I_t,I_{t+1})$ for $0\le t<M$ given by
$$
J=[L(2 C_0 I^2+K+2)]^3,\qquad \epsilon=1/[4L(1+8J)].
$$
Thus $J>I$, $J\ge K$, and $2 C_0 I^2 J^{2/3}+1<(J-K)\alpha$: writing $W=J^{1/3}$, the difference of right and left is $(K+2)W^2-K/L-1>0$. This is the [large-$J$ choice](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Main.lean#L25-L61) with integral parameters.

For each band, we need the following consequences of Mehta's proofs, in **unordered** counts. The source counts ordered pairs, divided by two here.

1. For a rich top-$J$ distance, its 2-core has at least $(\alpha-\epsilon)n$ more edges than vertices ([Surplus](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Surplus.lean#L37-L63)).
2. For any top-$J$ distance, at most $\epsilon n$ core vertices outside $B_2$ have core degree above 36 ([DeepAuxMain](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/DeepAuxMain.lean#L326-L342)).
3. The total number of top-$J$ pairs in $B_I$ is at most $(C_0 I^2 J^{2/3}+1/2)n$ ([FewAuxMain](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L312-L349)).
4. $n\ge 2J^2+3$ ensures at least $J$ distinct distances by the two-anchor count in Main.

Suppose all these thresholds are met for every band. The bands are disjoint, so one contains at most $n/M<\alpha n/200$ points. In that band, [the core edge estimate](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Main.lean#L96-L185) loses at most $36n/M+8J\epsilon n$ edges of any rich top-$J$ core when restricting to $B_I$. Thus at least
$$
(\alpha-36/M-(1+8J)\epsilon)n>\alpha n/2
$$
pairs remain per rich distance. At least $J-K$ of the top $J$ distances are rich. Summing contradicts item 3 by the choice of $J$. In particular, the pigeonhole is over a **finite** family for each $K$; what remains is to bound the input thresholds simultaneously.

## 2. Bounds for the two shared auxiliary thresholds

In one band fix $1\le K\le J$. For $0<c\le1$ write $q=1/c$. All rounded thresholds below are natural-number ceilings.

**No heavy circle.** A sufficient input size for Mehta's no-heavy-circle result with parameter $c$ is
$$
H(c)=2^{80}Jq^{21}.
$$
Indeed, [CircleAuxMain](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxMain.lean#L381-L405) uses
$m=\lceil2q\rceil\le3q$, $e=c/(4(m+1))$, $d=c/(8(m+1)^2)$, so $e^{-1}\le16q^2$ and $d^{-1}\le128q^3$.
In [CircleAuxCommon](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean#L265-L277) take [the ENR constant 16](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/ENRElem.lean#L223-L236); its [numeric witness](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/CircleAuxCommon.lean#L41-L48) uses $h=(d/16)e^2/(2\cdot16)$, hence $h^{-1}\le2^{24}q^7$. The required thresholds are
$$
4K+4,\quad \left\lceil\max(1,81/h^3,10/h)\right\rceil,\quad
\lceil10/d\rceil,\quad 4K+2m+6,\quad \lceil(4K+2m+3)q\rceil .
$$
All are at most $H(c)$, even allowing $+1$ for rounding.

**Sparse anchors.** For integer $0\le B\le10J^2$ a sufficient size at density $c$ is
$$
A(c)=2^{5000} J^{600} q^{610}.
$$
In [AnchorsAux6](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/AnchorsAux6.lean#L112-L142) let
$T=\lceil12(4B+1)q\rceil\le493J^2q$, $z=c/(72T)$, so $z^{-1}\le 2^{16}J^2q^2$.
For both rotation densities equal to $z$, [RichRot](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/RichRot.lean#L172-L187) gives
$$
g=\min\left(z^{14}/256,\, (2z^{-5}+12z^{-4}+64z^{-8}+2z^{-1})^{-1}\right).
$$
Since $z\le1$, $g^{-1}\le256z^{-14}\le 2^{232}J^{28}q^{28}$. The thresholds are $H(gc)$, $2K+1$, $\lceil8q\rceil+1$, $\lceil 3q/g\rceil+1$. The first is at most $2^{4952}J^{589}q^{609}$ and all fit $A(c)$.

## 3. The three band inputs

Here $L\le30J^2$ and $\epsilon^{-1}\le1080J^3$. The configuration constant in the deep and few-layer arguments can be taken as **42** by [K35Classes](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/K35Classes.lean#L89-L98).

* **Surplus.** [SurplusAux](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/SurplusAux.lean#L196-L213) uses $B=2(K+1)^2+2\le10J^2$, $c=\epsilon/(24J)$, with $c^{-1}\le2^{15}J^4$. Besides $A(c)$ one needs only $2(K+1)^2+3$ and $\lceil8J/\epsilon\rceil$. Surplus transfers the same threshold to the core.
* **Deep vertices.** [DeepAuxMain](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/DeepAuxMain.lean#L331-L342) uses
$$
P=630(42+1)J^{15}\le 2^{15}J^{15},\quad E=64J^2(4J+1)\le 2^9J^3,\quad
D=\lceil 2PE/\epsilon\rceil,\quad D+1\le 2^{37}J^{21}.
$$
It needs $A(c)$ for $B=3$, $c=\epsilon/(24P(D+1)J)$, and $\lceil8JP(D+1)/\epsilon\rceil$. Here $c^{-1}\le2^{68}J^{40}$.
* **Few layers.** In [FewAuxMain](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L332-L349), put $N=IM_0\le2^{12}J$, $s=J^{2/3}\le J$. Its error parameter is $1/2$, not $\epsilon$. The circle inputs are $H(1/(2(4NJ^2+1)))$ and, for [long edges](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L107-L113), $H(1/(4(J+1)))$. Besides 5, 2 and $\lceil256N^2Js\rceil$, it uses a pair bound at error $e'=1/(2(32N^2J^2+1))$. [FewAuxPair](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L185-L194) calls [pinned blocks](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBad.lean#L130-L140) with $r=42J^{15}$, which calls [anchor blocks](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBad.lean#L20-L33) with $c=e'/(r+1)$. This requires $A(c)$ with $B=1$ and the threshold 1. Since $(e')^{-1}\le 2^{31}J^4$, $c^{-1}\le2^{37}J^{19}$.

Thus every density used directly in these three inputs has inverse at most $2^{68}J^{40}$. The largest common bound needed for the anchor calls is
$$
2^{5000}J^{600}(2^{68}J^{40})^{610}=2^{46480}J^{25000}.
$$
All the other displayed thresholds, including $2J^2+3$, are smaller than $2^{47000}J^{25000}$, which suffices for this band.

## 4. A single bound and an explicit growth rate

Since $L\le30K^2$ and $30(2C_0+3)<2^{34}$,
$$
I_{t+1}\le 2^{102}K^9 I_t^6,\qquad
\log_2 I_M\le \left(1+\frac{102+9\log_2 K}{5}\right)6^M\le24K\,6^M .
$$
The middle bound sums the geometric progression starting at $\log_2 I_0=1$; the last uses $\log_2 K\le K$ for integer $K\ge1$. Therefore
$$
47000+25000\log_2 I_M
\le(47000+25000\cdot24)K\,6^M
< K\,6^{M+9}.
$$
This proves $F(K)$ dominates all band thresholds. In particular, $\log_6\log_2 F(K)=\log_6 K+200L+10\le6011K^2$. For $\log_6\log_2 n\ge6011$, we obtain the explicit lower bound
$$
1+\left\lfloor\sqrt{(\log_6\log_2 n)/6011}\right\rfloor
$$
on the number of rare distances. This is a rate derived from the proof, not a prediction of the true order of growth.

### Replay and scope

Run `python3 verify.py` for a coefficientwise integer majorant check. It verifies the arithmetic envelopes and recurrence constants, not the Lean proofs or the transcription of their witnesses. For the latter, compare the pinned line links. In particular no claim here requires actually materializing $F(1)$.

