# A sharp, fully visible thermal ambiguity in 14 to 38 sites

*Working proof and exact certificates. The upper bound is for the single cyclic switch specified below. No claim of optimality over all thermal networks or of publication priority.*

## The example at 14 sites

Use unit heat capacities, unit internal generation and a single terminal. Connect three sites $A_i$ to three $B_i$, with indices modulo 3. The first network uses conductance 2 from $A_i$ to $B_i$ and 1 from $A_i$ to $B_{i+1}$. The second interchanges 1 and 2 on these links. Give every $A_i$ a private leaf on a link of conductance 2. Complete both networks in exactly the same way.

- From $B_0$, run a path of five edges to the terminal, with conductances $2,23/16,23/16,23/16,23/16$.
- From $B_1$, run a two-edge path to the terminal with both conductances $70/47$.
- Connect $B_2$ directly to the terminal with conductance 2.

There are fourteen internal sites, each with at most three links including its possible terminal link. The labeled internal graph is connected, all links are in $[1,2]$, and the terminal conductance vector is identical. The peak rises under uniform unit heating with terminal temperature zero are $104/15$ and $32/5$. Their ratio is $13/12$. Both networks have simple spectra with every mode visible, and agree under every time history of terminal temperature and spatially uniform internal heating. No measurement noise is used.

## A family and an exact bound on this mechanism

Allow any cycle size $q\ge3$ with the same $A$, $B$ and private leaf rule. Give each $B_i$ at most one extra incident link. Beyond those links, the two networks may have an arbitrary common passive completion, subject to maximum degree three internally, positive conductances at most 2, no other connections to the $A$ sites or leaves, and access to the terminal from every component. Each internal site has unit capacity and produces unit heat in the steady test. At the two extremes, a $B$ site can connect directly to the terminal or have no extra link at all.

Put $U_0=0,U_1=1,U_{i+1}=5U_i-U_{i-1}$. If the larger peak is $M$ and the smaller $m$, then
$$
\frac{M}{m}\le
1+\frac{U_{q-1}-U_{q-2}-1}{3(3U_{q-1}-U_{q-2}-2)}. \tag{1}
$$
The bound is attained at each $3\le q\le11$ in the fully visible class using $3q+5$ sites. In particular the 38-site peak ratio is $4250413/3883447\approx1.0944949165$. As $q$ grows, the bound tends to $1+(1-r)/(9-3r)\approx1.0944949537$ where $r=(5-\sqrt{21})/2$.

### Identical response

Let $Z$ shift a column cyclically by $(Zx)_i=x_{i+1}$. The two interface matrices are $P=2I+Z$ and $P'=I+2Z$. The matrices are invertible and $P^TP=P'^TP'$ by $Z^TZ=I$. Thus $R=P'P^{-1}$ is orthogonal and fixes the all-ones vector. Let $Q$ act by $R$ on both the $A$ and leaf coordinates and as identity on every other site. If $L$ is the grounded conductance matrix of the first device, then the second is $QLQ^T$. Indeed the leaf coupling is scalar times identity and the two interface matrices have constant row and column sums of 3. The common terminal vector $b=L\mathbf1$ is fixed by $Q$.

With terminal history $y$, uniform power $p$ and zero initial state, the dynamics are $x'=-Lx+by+\mathbf1p$. The second temperature vector is $Qx$ and both fluxes equal $(\mathbf1^Tb)y-b^Tx$. Thus all $B$ and completion temperatures agree even in transients.

### Proof of the upper bound

Write $T_i$ for the common steady temperature at $B_i$. The two possible leaf temperatures at index $i$ are
$$
F_i=7/6+(2T_i+T_{i+1})/3,\qquad
G_i=7/6+(T_i+2T_{i+1})/3.
$$
Indeed one unit of power flows from each leaf into its $A$ site, and the leaf is half a unit warmer. Eliminating the $A$ sites gives
$$
\tfrac23(2T_i-T_{i-1}-T_{i+1})=3+J_i,
$$
where $J_i$ is the heat flowing into $B_i$ along its extra link, or zero if none. Nonnegative temperatures and the conductance bound imply
$$
-2T_i\le J_i\le2(m-T_i).
$$
The upper bound uses that every possible extra neighbor is shared between the networks. In particular $X_i=T_i-3/2$ satisfies $5X_i\ge X_{i-1}+X_{i+1}$ and is nonnegative by the minimum principle.

Assume there is a positive peak gap. Only a leaf can realize the larger peak. Reversing the orientation and cyclically reindexing if necessary, take $M=F_0$. Set $d=T_0-T_1$ and $e=T_0-T_{q-1}$. Comparing $F_0$ with $G_0$ and $G_{q-1}$ gives $3(M-m)\le w=\min(d,e-d)$, so $d\ge w>0$ and $e\ge d+w$. The upper bound on $J_0$ gives
$$
m\ge X_0+(d+e)/3\ge X_0+w.
$$
On the path from site 1 to site $q=0$, comparison with the solution of $5Y_i=Y_{i-1}+Y_{i+1}$ having the same endpoints yields
$$
X_{q-1}\ge(X_1+U_{q-2}X_0)/U_{q-1}.
$$
Indeed the solution follows from the recurrence for $U$ and any negative interior minimum of $X-Y$ contradicts the inequality. Hence
$$
X_0\ge\frac{U_{q-1} e-d}{U_{q-1}-U_{q-2}-1}
\ge\frac{2U_{q-1}-1}{U_{q-1}-U_{q-2}-1}w .
$$
Substitution proves (1).

### Attaining the bound and checking visibility

The finite certificates use a path of five links from $B_0$ (weights $2,a,a,a,a$), one of two from $B_1$ (weights $b,b$), and direct terminal conductances 2 at all other $B_i$. Put $d=8/5$,
$$
x=d\frac{2U_{q-1}-1}{U_{q-1}-U_{q-2}-1},\quad
T_0=3/2+x,\quad T_j=3/2+\frac{U_{q-j}(x-d)+U_{j-1}x}{U_{q-1}}\quad (1\le j<q).
$$
Choose
$$
a=\frac{46/5}{T_0+1/10},\qquad
b=\frac{7-(4/3)(2T_1-T_0-T_2)}{T_1}.
$$
Here $b$ denotes the second path's scalar conductance. These choices give an inward heat flux of $1/5$ at site 0 and equalize three candidate peaks of the cooler network.

Run `python3 finite.py` using Python 3.10 or later. The script checks every integer $q=3,\ldots,11$. It constructs both complete grounded matrices with exact fractions, checks their ranges, topology, connectivity and conjugacy, solves both full steady systems, and checks equality with (1). Full observability is independent of steady temperatures. With $n=3q+5$, the certificate reduces
$$
[\mathbf1,L\mathbf1,\ldots,L^{n-1}\mathbf1]
$$
modulo the prime 1,000,003 and computes its determinant. All denominators are invertible and the determinant residues are nonzero, proving real full rank. For a symmetric matrix this forces simple spectrum and nonzero projection of $\mathbf1$ on every mode. Positive definiteness then gives the same visibility through $L\mathbf1$. At $q=3$ the determinant residue is 90,879 and at $q=11$ it is 503,320 in both orientations. The exact inputs, peaks and residues are in `finite.jsonl`; zero-based vertex order is $A$, leaves, $B$, four $B_0$-path interiors and the $B_1$-path interior.
