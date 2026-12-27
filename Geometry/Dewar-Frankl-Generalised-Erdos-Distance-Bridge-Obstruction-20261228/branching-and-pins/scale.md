# Changing the rectangle scale for a fixed graph

27 December 2026 · Parameter check for the conditional box argument

Fix an integer $k\ge1$ before taking any limit. In the **box range** of [Price v1](https://hexagonmath.org/2612.03581v1), §§11–17 and 28–32, take

$$
 G=10^8(k+1),\qquad \delta_0=10^{-14}/(k+1),\qquad
 T\le L^{\delta_0},\qquad L=\log(2n),\qquad S=T^G,\qquad H=T^{10}.
$$

Here $G$ is a numerical exponent. Assume the same arithmetic inputs, $d\le(\log T)^3$, the required line estimate and (28.2). Each graph argument must still furnish the comparison lower bound in §28, the deletion bound in §30.3 and the estimate for the exceptional relation used in §32.4. This note checks only the change of scale, allowing all constants and lower thresholds for $T$ to depend on $k$.

**Rectangles.** We have $S\le L^{10^{-6}}$, $H\le L^{0.005}$, $H^{10}\le S$ and $(\log S)^C=o(H)$ for every fixed $C$. Thus §11.1 applies with the original cutoffs once the graph argument supplies more than $n^3 LS^{-0.60}$ comparisons for every eligible union of area $\rho\ge S^{-0.02}$. The rectangle budget stays $\exp(H^{20})=\exp(T^{200})$. In §28.1, (26.5) absorbs that budget at $Y=T^{1000}$. The relative cost of the line deletion with cap $O(n/\sqrt L)$ is $O(\rho^{-1} L^{-0.17+1/2-0.495\log 2})=o(1)$. The estimates of §§28.2–28.7 preceding the final support argument retain their original $T$ and $L$. In particular $e^{-T^3}+L^{-0.015}=o(S^{-1})$. For a separate use of §§26–27 at $T'=T^{10}$, we still have $(T')^{112}\le\sqrt L$ and $e^{-cT'}=o(\rho)$ for fixed $c>0$.

**Degree.** In §29.1 the whole-square count starts at $n^3 LT^{-0.60G}$. The two relative costs are bounded by $O(S^{0.60} L^{-0.85})$ and $O(d S^{0.60} e^{-T^3/3})$, both negligible. Thus the entropy cost in (2.4) is $O_k(\log T)$. On any sequence with $d/\log T\to\infty$ this is still $o(d)$, and $T^{41}\le L^{0.08}$. The §29.2 contradiction therefore gives $d\ll_k\log T$, hence $d\le(\log T)^{3/2}$ above a fixed threshold.

**Local estimates and the difference set.** For the desired fixed exponent $\xi$ of §30 put $\gamma=\xi/(100G)$ and $\epsilon=\gamma/10$. Choose the moment order $b$ with $b\gamma/3>C+10$ for the constant of §15 and then the prime cutoff exponent $A$ sufficiently large for §§13–15. In §17 use this $A,\epsilon$ and take the moment order $b_1$ with $b_1\gamma/3>D+10$ for its constant $D$, independent of $b_1$. These choices are fixed throughout iteration.

* For $S^\epsilon\le p\le S^A$ we have $f\log p\le dA\log S\le\sqrt H$. The log rectangle cost $O_{b_1,A}(\sqrt H+\log S)$ in §30.1 is $o(X)$ for $X=T^{100}$. The $d$ lists and any fixed powers of $\log T$ are absorbed by every fixed positive power of $S$.
* For $S^A<p\le e^X$, the number of places and the residue field sizes are at most $\exp(H^{12})$, and $X=H^{10}$. This gives the box hypotheses of §§13,15–16. The product of $b$ primes is $\le e^{bX}\le\sqrt n$. The two ranges of §30.2 still have log rectangle cost $O_b(dT^5)=o(X)$ and ideal norm at most $e^{bdX}=n^{o(1)}$, respectively. There are $O(\log S)=O_k(\log T)$ intervals.
* In both ranges $S^{\gamma/3}=T^{\xi/300}$. The log list costs $O_{k,\xi}(dS^{\gamma/3}\log T)$ and $O(d^2+d\log T)$ are $o(T^{\xi/10})$, even after adding $O_k(\log T)$ to accommodate any fixed polynomial factor in the number of retained lengths. With the required graph deletion estimate this leaves the common-neighbor step unchanged.

After the relabeling of §31 we still have $T_{\rm new}^{120}\le L_{\rm new}^{1/2}$ for $T_{\rm new}=2T$ and $L_{\rm new}/L\to1$. Thus $R=T_{\rm new}^{1/10000}\le L_{\rm new}^{0.01}$, and no further change is needed to the numerical scales of §§31–32. Starting at exponent $\delta_0/2$ leaves room for fixed-density restrictions. These checks give no uniform estimate for $k$ growing with $n$.
