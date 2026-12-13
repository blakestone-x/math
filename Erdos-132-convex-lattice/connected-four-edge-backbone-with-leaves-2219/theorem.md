# A connected four-edge diameter backbone with extra leaves

Let $S$ consist of $n\ge19$ distinct points in the Euclidean plane. Suppose the entire diameter graph, apart from isolated vertices, consists of a path $P,Q,T,R,V$ of **four edges** plus $k\ge1$ extra leaves attached only at $Q,T,R$. Other than those leaves and the given path there are no further diameter edges. Equivalently this is a connected active caterpillar of graph diameter four with at least six active vertices. We allow arbitrary diameter-isolates.

**Theorem.** If the second largest distinct distance occurs on more than $n$ unordered pairs, the third largest occurs on at most $n$. In particular there are two distinct distances each occurring at most $n$ times.

The diameter is rare because its graph is a forest. Normalize the second length to one and write $D>1>d$ for the top three lengths, $\mu$ for multiplicities and
$$
 p=D^2-1,\quad \delta=1-d^2,\quad \sigma=D-1,\quad A=\arcsin(1/(2D)).
$$
Existence of $d$ also follows below. Assume $\mu(1)>n$. There is **no** comparison hypothesis between $p$ and $\delta$.

## 1. The two rows

Call diameter endpoints active, and the other sites isolates, forming a set $F$. Active sites are strictly exposed by the diameter disks at their mates, and disjoint diameters cross by strict diagonal-sum comparison. At $Q$ all terminal leaves lie on the same side of $QT$ because their diameters cross $TR$; likewise at $R$. Name the outermost ones $P,V$ respectively. At $T$ every extra leaf lies between $Q,R$ in the short fan of diameter mates: its diameter must cross both $PQ,RV$. Indeed on the arc of the hull avoiding $T$ it must lie on the $R$ side of $PQ$ and the $Q$ side of $RV$. Thus the core has order $P,T,V,Q,R$ up to reversal. Equivalently the active rows are
$$
 P,\ldots,T,\ldots,V\qquad\text{and}\qquad Q,\ldots,R ,
$$
in forward hull order within each. The omitted sites are respectively $k_Q,k_R$ and $k_T$ **inner leaves**, with sum $k$. A pivot in $\{Q,T,R\}$ is loaded if its inner list is nonempty. We use the five-site core for counting, not a theorem at a reduced order: all lengths, contacts and multiplicities refer to the original set.

Put $x=PT,y=QR,z=TV,h=PV$, using pair names for distances. In coordinates
$$
 T=0,\quad Q=D,\quad R=De^{i\beta},\quad
 P=D(1-e^{-i\alpha}),\quad V=De^{i\beta}(1-e^{i\gamma})
$$
each angle is in $(0,2A]$, since $x,y,z$ equal $2D$ times the half-angle sines and are at most one. The signs follow from crossing. In fact
$$
 h^2=x^2+z^2+2xz\cos(\beta+(\alpha+\gamma)/2)>\max(x^2,z^2).
$$
Indeed $\beta+\alpha/2\le3A<\pi/2$, so the cosine is greater than $-\sin(\gamma/2)=-z/(2D)$, and symmetrically for the other inequality. Thus $x,z<1$, giving the third distinct length.

There are two **corner matrices**. For the first, take the mates of $Q$ from just after $T$ out to $P$, and the mates of $T$ from just after $Q$ out to $R$. In increasing fan angles $a,b$ their squared distances are
$$
 D^2-\Phi(a,b),\qquad
 \Phi(a,b)=8D^2\sin(a/2)\sin(b/2)\cos((a+b)/2).
$$
For the second, reverse the path. Each matrix decreases strictly in each index since $\cos(a+b/2),\cos(b+a/2)>0$. Write $C_1,C_2$ for the **nearest-index** entries $(1,1)$, not necessarily the old core entries $PR,VQ$. The only possible active units are
$$
                    h,\ y,\ C_1,\ C_2.                       \tag{1}
$$
Indeed same-fan chords decrease strictly on shortening the angular interval. Between the two terminal fans, with the common endpoint $T$ omitted, distances increase strictly in each angle. To see this apply the displayed strict comparison for $h$ to the subangles, and observe that at an intermediate mate the distance to a fixed site is strictly less than the larger endpoint distance. This last rule follows because from an active pin all site rays are within an open semicircle about any diameter ray, by the diameter disk. These classes, together with the diameters and the corner matrices, exhaust the active pairs.

At least one old corner is strictly subunit since $k\ge1$. Hence
$$
 p< D^2-(PR^2+VQ^2)/2=(P-V)\cdot(R-Q)\le hy\le1,              \tag{2}
$$
so $D<\sqrt2$. In particular, when $h,y<1$ we have $p<d^2$.

## 2. Boundary notation

Let $K_b$ be the intersection of the disks of radius $b$ at the **five core sites**. Inner leaves do not change $K_1$: a unit disk containing two extreme mates contains the intervening mates strictly (its intersection with their $D$-circle is a short arc). In particular no inner leaf supports an isolate at one. We give details in [Fan estimates](fan.md), including the treatment of third-distance contacts lost by omitting inner leaves.

The boundary of $K_1$ has five positive arcs in the order of their centers and five transverse junctions, with supports
$$
 X:PR,\quad J:PT,\quad L:TV,\quad Y:VQ,\quad W:QR .
$$
Call $J,L,W$ the pivot junctions at $Q,R,T$ respectively, and $X,Y$ ordinary. **Selected** means that a junction is an actual isolate of $S$; unselected junctions are geometric points only. In particular a selected loaded pivot means a loaded pivot whose junction is selected. Every isolate lies in $K_1$.

Write $i$ for the number of isolates without any unit partner. A cut is a unit pair of isolates. The proof splits as follows:

* [Fan estimates](fan.md): two local far-corner transfers (including the missing-junction debit), selected-load separation, and an unsupported-pin bound.
* [With cuts](cuts.md): the entire cut staircase, including singleton lists and all restorations.
* [Without cuts](vacancy.md): missing ordinary contacts, missing pivot junctions, and the remaining active counts.

Both branches give $\mu(d)\le n$. The scope excludes the bare four-edge path and trees with a longer backbone, and does not resolve the general Erdős–Pach problem. No priority, external review or formal verification is claimed.
