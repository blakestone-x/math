# Sharp diameter dependence for one-mode forests

In the setting of [the diameter bound](../2026-12-19-disconnected/diameter.md), with $N$ one-mode probes and maximum internal path length $1\le D\le N$, the infimum power shortfall for forests satisfies
$$
                 \boxed{\Delta_{N,D}\asymp (ND)^{-1/2}.}
$$
The constants are uniform. The same order holds when every component must itself be a path. Probe temperatures and potentials are free. Either matched heat convention is allowed.

The lower bound follows immediately from the diameter theorem. For the upper bound we extend [the open-path construction](path.md). We give details of the allocation because simply copying a fixed path would not improve its contact precision.

## 1. Scales and the tail contacts

For positive integers $p,d$ write
$$
 n=pd,\qquad \eta=(nd)^{-1/2}=1/(d\sqrt p).
$$
For all sufficiently large $d$, uniformly in $p$, we will use $O(n)$ one-mode probes and paths of length $O(d)$ for loss $O(\eta)$. The middle parts of the long paths will have slope scale $1/d$, particle scale $1/n$ and energy scale $1/p$. Their external contact widths can be much smaller than the inverse path length.

Use the ideal densities of [the cone proof](../2026-12-19-disconnected/cone.md), taking original signs on both leads. Use the depleted contact prescription of Section 1 of the open-path proof with $\epsilon$ replaced by $\eta$. Retain $|x|\le C_0\log(1/\eta)$ and $r_l\ge\sqrt\eta$ with $r_l=\min(1,|x-x_l^0|)$. Arrange exact zero totals in all three ideal coordinates $(1,x,Z_l)$ and heat just below target, with heat and power losses $O(\eta)$ by the same three compact controls. On the retained contacts keep magnitudes between $|j_l|/2$ and
$$
                     (1-A\eta (1+|x|)^4/r_l)|j_l|.
$$
Here $A$ is any sufficiently large fixed constant chosen at the end. As before this uses the integrability of the weighted losses, nonaffinity and the strictly positive heat of the original separate contacts.

After those compact corrections, remove all retained contacts beyond $|x|>C_1\log d$. Choose $C_1$ large enough for their total absolute three-coordinate moments to be $O(d^{-2})$. Supply them with additional compact contacts so this entire removed collection has zero signed three-coordinate totals. This requires only $O(d^{-2})$ fractions on fixed compact intervals. Indeed the point columns with their current signs generate the full space as a positive cone. Otherwise some nonzero linear functional is nonnegative on all such columns, and integration against the absolute ideal currents forces it to vanish identically there, contrary to nonaffinity. Equivalently the open hemispheres on which individual signed columns have strictly negative pairing cover the unit sphere. Choose a finite subcover and thicken to small fixed disjoint intervals whose signed integrated columns retain the property. Their convex hull contains a ball about zero, so a bounded multiple of the size of the removed vector suffices in the positive solve. All chosen intervals can be taken strictly inside the contact rays away from zeros.

Use separate matching components for this removed collection. Partition into $O(1/\eta)$ bins of widths at most $C\eta(1+|x|)^3$ as in the open-path proof, with constant sign and a single contact ray per bin. Split by Lemma 4 of the cone proof. On each group use the two lead chords through the bin means and shift the cold chord by $\eta$. The desired hot and reversed cold currents are $(J,JX)$ with $J>0$, $2.86<X<15.2$. At $X$ the logit difference is $\eta$ with the hot probe logit lower, and the logit values are bounded by the cone estimates. Each half of $|x-X|<\eta/2$ can therefore transmit at least $c\eta^2$ at unit strength, and the two means bracket $X$. Use $O(1+J/\eta^2)$ copies to supply the demand, dividing all contacts equally among copies. The total $J$ is $O(d^{-2})$ by the absolute moments. Thus $O(1/\eta+d^{-2}/\eta^2)=O(n)$ pairs suffice. The contact logit errors are $O(\eta(1+|x|)^3)$, for use in the simultaneous realization below.

## 2. A common slope and the reserved contacts

For the remaining contacts put
$$
 B=K/d,\qquad y_l(x)=Z_l(x)-Bx ,
$$
where the fixed large constant $K$ will be specified below. Take $d$ sufficiently large that $0<B<.05$. Use the three signed coordinates $(1,x,y_l)$, whose total is still zero. Inversion of $y_l$ is uniformly regular on the compact intervals used for reservations, since $Z_l'>1/2$. On fixed small return intervals about $-2$ and $1$ the lead points $x_H(y)<x_C(y)$ have opposite current signs just as in the open-path proof. This holds uniformly for sufficiently small $B$ by continuity. A paired reservation there uses equal absolute densities on the two leads in $dy$, with original opposite signs. It has exactly zero first and third coordinates and definite nonzero energy, positive near $-2$ and negative near $1$. In any of the reservations below one may prescribe constant absolute **energy** density in $dy$ by taking absolute particle density inversely proportional to $x_C(y)-x_H(y)$, which stays bounded above and below on these compact intervals.

All fixed reserved masses will be chosen small enough to leave a fixed positive fraction of the contact densities everywhere. They can use separate small intervals with the same signs as the two indicated neighborhoods. We use the following reservations.

* **Outer portions.** Use one paired reservation at each sign of energy with fixed total energies $W_->0$ and $-W_+<0$. Use equal-length small $y$ intervals about $-2$ and $1$, with constant absolute energy density on each. Divide each interval into $p$ equal consecutive segments, assigning segment $j$ of each to path $j$. Divide each segment into $d$ equal bins and combine each bin's two lead contacts at one vertex, just as for an outer portion of the open path. Consecutive $y$ means have spacing $O(1/n)$. Each path receives energies $W_-/p$ and $-W_+/p$ respectively.

* **Individual contacts.** Each path receives three single contacts with particle amounts $1/n,-2/n,1/n$. Set the first and last mean $y$ to the right endpoint of its first outer segment and the left endpoint of its last outer segment, respectively. Set the middle mean $y$ to their arithmetic mean. These three contacts therefore have zero aggregate first and third coordinates. Realize each by a uniform signed density in $dy$ on an interval of width $C/n$ about the desired mean, choosing the lead of the required sign. The middle means lie near $-1/2$, where a negative current is available on the cold lead. For each of these three lists consecutive means are spaced by a fixed constant times $1/p$, so sufficiently large fixed $C$ and then sufficiently large $d$ allow the reservations at arbitrarily small fixed fractions of available density. Their per-path energy contribution is $O(1/n)$.
* **Correcting pairs.** Use $L_0 n$ additional paired bins of the same positive energy sign, each of energy $\lambda/n$, by a fixed compact paired reservation with constant energy density. Each has absolute particle amounts comparable to $\lambda/n$ on its two contacts. The two contacts occupy successive vertices, as in the open-path proof. Assign $L_0d$ such pairs to each path. Here $L_0$ is a sufficiently large fixed integer and $\lambda>0$ is small enough that the total absolute energy of all these contacts is less than $\min(W_-,W_+)/100$ and all reserved densities fit. In particular the per-path energy is identical and no larger than this bound divided by $p$.
* **Energy adjustment.** Use two more paired reservations of opposite energy signs with $n$ bins each, all of absolute energy $\mu/n$ for a small fixed $\mu>0$. The global energy sum of these two reservations is zero. Each bin again gives two consecutive vertices. Each path will receive nearly $d$ bins of each sign with fractions allowed, as detailed below.

The choice of $K$ need not enter any of these count or capacity bounds. Use fixed compact sets, strict sign tests and uniform upper and lower density estimates for all sufficiently small $B$.

## 3. Allocating the remaining bins to the paths

For the remaining contact amounts, use the mesh of the open-path proof with widths at most $C(1+|x|)^3/n$. This is finer than needed for the external capacity estimate. Use the decomposition of its Section 2 with $y$ in place of $z$. Indeed the inverse return coordinates remain strictly ordered, all far returns diverge uniformly in either direction, and the two compact supplies at separated returns still offer each current sign with a positive fraction available after the reservations. The proof with the same compact cutoff $T$ works uniformly, since $y_l$ has uniformly bounded derivative above and below. It produces groups with at most three cells satisfying
$$
                          \sum q_i=\sum y_i q_i=0,                    \tag{1}
$$
where $y_i$ is the cell's mean transformed return. Each particle amount is at most $1/(20n)$ in magnitude by the choice of mesh. Each group's total absolute energy is $O(1/n)$. Each group has at most one cell outside $[-T,T]$. The total absolute energy of groups containing such cells can be made less than $\min(W_-,W_+)/100$ by taking $T$ sufficiently large. We need a similar bound **per path**.

Give a group $g$ energy $m_g$, absolute energy $a_g$ (sum of absolute energy moments of its cells) and size
$$
 c_g=1+\sum_{i\in g}(|y_i|+|\xi_i|)+C_3 n a_g\,\mathbf 1_{\rm far}(g).
$$
Here $\xi_i$ is the cell's mean energy and a group is far if it contains a far cell. We have $c_g=O(\log d)$ because of the tail removal, and $\sum_g c_g=O(n)$ by the weighted count in the open-path proof. Choose $C_3$ sufficiently large, after $T$ is fixed, so that
$$
 \frac{\sum_g c_g}{C_3 n}<\min(W_-,W_+)/50.
$$
This is possible by the small total absolute energy in far groups.

Write $C_*=\sum c_g$, $m_*=\sum m_g$. Then $C_*\asymp n$ since a fixed compact contact interval has positive absolute current left over and each cell has particle amount $O(1/n)$. Order the groups so that partial sums of
$$
                        m_g-m_*c_g/C_*
$$
are $O(\log d/n)$. This follows by taking each next term with sign opposite to the current sum, as the total is zero and the largest term has that order. Split this ordering into $p$ consecutive portions of equal size $C_*/p$, with fractional boundary groups if needed. Assign one portion to each path. A split group has the same cell locations, so counting both boundary groups in full adds $O(\log d)$ to its size. Every path then has size $O(d)$ and energy
$$
                         m_*/p+O(\log d/n).
$$
Its total absolute energy in far groups is at most $\min(W_-,W_+)/(50p)$ by proportional splitting in the size calculation.

Thus before the energy adjustment each path's required change $e_j$ to reach zero total energy is $O(\log d/n)$, because all other contributions agree with their path averages up to $O(1/n)$. The sum of these changes is zero. Give path $j$ positive adjustment energy $\mu/p+e_j/2$ and negative adjustment energy $-\mu/p+e_j/2$. Both signs are available since $\log d/n=o(1/p)$ uniformly. These amounts exhaust the two reservations exactly. Split consecutive bins proportionally to assign them, giving each path $O(d)$ additional vertices. Each adjustment pair still satisfies (1). Every path now has all three total coordinates zero, since each portion of the construction has zero particle and transformed-return totals.

Order the middle between the three individual contacts just as in the open-path proof. Put the compact groups including the adjustment pairs in order by energy sign, then the groups with far negative return, then the middle individual contact, then groups with far positive return. Take $\mu$ small enough that the adjustment pair particle sizes are at most $1/(20n)$. Insert the correcting pairs in blocks as in that proof. The weighted counts $O(d)$ ensure a fixed sufficiently large $L_0$ suffices. These estimates use only the uniform density margins for the remaining contacts, so $L_0$ may indeed be fixed before $\lambda$. Spare correcting pairs are single-pair blocks.

On the edges between the first and last individual contacts of a path this gives
$$
                     |J_i|\asymp 1/n,\qquad W_i\asymp 1/p .          \tag{2}
$$
This follows from the two outer energies, the positive-first ordering, the small far contributions and the small total absolute energy of correcting pairs, exactly as for a single path. In particular $J_i y_i\le0$ on leaving each far cell.

## 4. Internal exchanges

On each path index the middle vertices by $i=1,\ldots,m$ with $J_0=J_m=0$, $W_0=W_-/p$, $W_m=W_+/p$. On edge $i<m$ prescribe
$$
                    R_i=L\frac{\eta}{n}(1+|y_i|+|y_{i+1}|).
$$
Use correcting pairs as in Section 4 of the open-path proof to replace $y_i$ by $\widehat y_i=y_i+\delta_i$ at their first vertices. Each block with $s$ correcting pairs absorbs cost $O(L\eta s/n)$ by sharing it equally among them, with the signs chosen so that the sum of $q_i\delta_i$ cancels that cost exactly. Hence $|\delta_i|\le C L\eta/\lambda$. Put
$$
 V_i=\sum_{j\le i}\widehat y_j q_j+\sum_{j<i}R_j .
$$
Then $V_m=0$ exactly and $|V_i|\le C/n$ uniformly with $C$ independent of fixed $L,K$ for all sufficiently large $d$. The unmatched cost of a partial block is $O(L\eta\log d/n)=o(1/n)$. All original partial sums have the required bound by (1), the cell estimates and the three individual contact amounts.

Use the middle slopes and intercepts
$$
 B_i=B+\frac{V_i-\widehat y_i J_i}{W_i-\xi_i J_i},\qquad
 A_i=\widehat y_i+(B-B_i)\xi_i,\qquad B=K/d.
$$
The denominator is bounded below by a positive constant times $1/p$ since $|\xi_i|=O(\log d)$. Thus
$$
                0<B_i\le C(1+|y_i|)/d
$$
for sufficiently large fixed $K$. For positivity use $y_i J_i\le0$ on leaving far cells, and the uniform boundedness of the other return coordinates. In fact $B_1=B_m=B$ since $J_0=J_m=0$ and $V_m=0$.

The pairing with the outgoing current is $A_iJ_i+B_iW_i=B W_i+V_i$, and that with the incoming one is $B W_{i-1}+V_i-\widehat y_i q_i$. Consequently the two logits on the edge at the target mean $X_i=W_i/J_i$ are
$$
                    B X_i+V_i/J_i,\qquad B X_i+(V_i+R_i)/J_i .
$$
They stay uniformly bounded since $X_i=O(d)$ and $R_i/J_i=O(L\eta\log d)$. Their difference in the direction of flow has size at least $c L\eta(1+|y_i|+|y_{i+1}|)$. Throughout $|x-X_i|\le d\eta$ the difference retains the correct sign and at least half its magnitude if $L$ is sufficiently large by the slope bound, independent of fixed $L$ for sufficiently large $d$. Thus the particle current available on each half-window has magnitude at least $c'L d\eta^2=c'L/n$ since $d\eta\le1$ and the Fermi derivative stays bounded below. Choose $L$ large enough to realize $(J_i,W_i)$ by two coefficients in $[0,1]$.

On the outer portions use the common mean $y$ as intercept and extend the slopes from either end of the middle with increments $\eta/d$ in path order. Thus all remain positive and of size $O(1/d)$ since their deviations from $K/d$ are at most $\eta\le1/d$ and $K>1$. Adjacent intercept differences, including at the interfaces, are $O(1/n)$, so crossings have energy $O(d/(n\eta))=O(d)$ with bounded logit. For zero particle and positive energy current $W_i\le C/p$, use the two windows at distances from $a h$ to $2a h$ on either side of the crossing where
$$
             h=\left(\frac{d}{p\eta}\right)^{1/3}
               =d^{2/3}p^{-1/6}.
$$
For fixed $a$ the logits there stay bounded independently of $a$ for sufficiently large $d$ since $h/d\to0$. Each window supplies a positive moment relative to the crossing of at least $c(\eta/d)a^3 h^3=c a^3/p$. Thus a sufficiently large fixed $a$ permits the desired currents, as in the open-path proof.

## 5. Completion and exact budgets

On its contact bin each middle line differs from the assigned mean of $Z_l$ at the bin mean energy by $\delta_i=O(\eta)$, since $y_i= z_i-B\xi_i$ in the notation of the open-path proof. Each outer line differs from the ideal return on its two compact contacts by $O(1/n+\eta)$ using their common transformed return mean and $|B_i-B|\le\eta$. The actual contact logit error of all operations, including the small matching components, is therefore at most $C\eta(1+|x|)^3$. Choose $A$ sufficiently large. The allocation by division by actual occupation differences in Section 6 of the open-path proof works simultaneously for all paths and the removed tail contacts. This restores the prescribed moments exactly.

As there, a fixed number of copies and purification of disjoint swaps realize the individual balances with one mode per probe, keeping the copies separate. Exact heat may be restored by the same $O(\eta)$ mixture with the higher-heat direct operation. Each long component has length $O(d)$ since its full size including group counts is $O(d)$, and the other components have length at most one. All temperatures are at most $C d$ since the lower bound for the middle slopes can be made $c/d$ by increasing $K$, the outer slopes are at least $(K-1)/d$, and the matching slopes exceed $1/2$.

All constants can be fixed in the following order. First use uniform compact reservation margins for $B$ near zero. Fix the outer portions and energy adjustments, the required compact cutoff $T$ and then $C_3$ in the grouping. The uniform weighted counts fix $L_0$, after which $\lambda$ can be taken small. Then fix $K$, $L$, $a$ and finally the external margin and compensating controls. All comparisons hold for sufficiently large $d$, independently of $p$.

For exact budgets, choose $d$ a sufficiently small fixed fraction of $D$ rounded down and $p$ of order $N/d$ so that the $O(pd)$ probe and $O(d)$ path-length bounds fit. This works whenever $D$ is above a fixed threshold since $D\le N$. For smaller $D$ use [the one-mode matching rate](../2026-12-19-disconnected/matching.md), which gives $O(N^{-1/2})$ uniformly. This proves the claimed diameter law. In particular temperatures of order at most $D$ suffice, and the linear dependence is necessary by the one-mode fixed-link temperature law with $E\le N$.
