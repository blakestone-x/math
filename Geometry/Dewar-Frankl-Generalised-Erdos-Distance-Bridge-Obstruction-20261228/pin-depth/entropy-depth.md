# Joint information at biased prime powers

**Proposal for review · 27 December 2026.** This argument gives a restriction on sparse Gaussian squares even in the zero-depth case of [concentration](../pin-couplings/concentration.md). The arithmetic inputs are the earlier local sieve, height and cluster estimates detailed in §5. There is no appeal to a general distance or pinned-distance claim of Price or Zou. We restrict to the Gaussian square so the reciprocal prime sum used here is the classical fixed progression estimate.

## 1. Statement

Take any $P\subset[0,m)^2\cap\mathbb Z[i]$, with $n$ points, $N=m^2$, $L=\log(2n)$ and $T=\log(N/n)$. Fix $A\ge1$, $0<\gamma<1$. There are sufficiently small constants $\delta,c>0$. Assume $n,T$ sufficiently large, $T\le c\sqrt{\log N}$ and a pin sum
$$
     \sum_{x\in P}D_x(P)\le n^2 T^{1/2-6\delta}/\sqrt L,                     \tag{1}
$$
where $D_x$ counts distinct positive distances. A putative failure of the sharp pin bound in this regime satisfies (1).

Use all prime ideals $\mathfrak p$ over split primes $T^\gamma\le p\le T^A$, keeping the two sides separately. At each side take the **greatest depth** $k_{\mathfrak p}\ge0$ at which a residue class modulo $\mathfrak p^{k_{\mathfrak p}}$ has mass at least $T^{-\delta}$ in the original set $P$. Write $\mathfrak q=\prod\mathfrak p^{k_{\mathfrak p}}$. Take $X$ uniform on $P$ and use natural-log Shannon entropy $\mathsf H$. Then
$$
 \boxed{\quad
   \mathsf H(X\bmod\mathfrak q)\ll_A T^{1-\delta},\qquad
   \log\mathrm N\mathfrak q\le T+O_A(T^{1-4\delta}).
       \quad}                                                               \tag{2}
$$
In particular all but an $O_A(T^{-\delta/2})$ fraction of $P$ occupy at most $\exp(T^{1-\delta/2})$ joint residue classes. The information estimate concerns the **full label**, even when the heavy class at the last depth contains only a small fraction of the points. It does not require that the same points lie in the chosen classes at different primes.

In fact the covering conclusion improves to $\exp(T^{1-3\delta})$ classes covering all but an $O_A(T^{-\delta})$ fraction. This will follow from the entropy estimate on a large subset before we restore the omitted points. The hypothesis may also be used contrapositively. For example if the joint label entropy is $\ge\epsilon T$ for fixed $\epsilon>0$, (1) is impossible for large $T$. Neither a large norm nor high joint entropy is automatic.

## 2. Entropy growth on a single prime digit

For laws $f,g$ on $\mathbb F_p$ write
$$
 d(f,g)=\mathsf H(U-V)-(\mathsf H(U)+\mathsf H(V))/2
$$
for independent $U,V$ of those laws. Put $\ell=\log p$. Conditioning on either input gives $d(f,g)\ge|\mathsf H(f)-\mathsf H(g)|/2$. Also $d(f,f)\le 2d(f,g)$. Indeed, for an independent copy $U'$ of $U$, the pair $(U-V,V-U')$ specifies $U-U'$ and has conditional entropy at least $\mathsf H(V)$ given $U-U'$, by conditioning further on $U,U'$.

We need a uniform dichotomy. If $s=d(f,f)$ is below a sufficiently small absolute constant, then
$$
                   \min(\mathsf H(f),\ell-\mathsf H(f))\ll s.               \tag{3}
$$
Here is a proof including the near-uniform case. Since $s$ is the mutual information of $U$ with $U-U'$, the average relative entropy of the law of $x-U'$ from the law of $U-U'$, over $x\sim f$, is $s$. By Pinsker's inequality and Markov, on a set $C$ of mass at least $0.99$, these translated laws are all within total variation $0.01$ of the common law when $s$ is small enough. Thus all translations of $f$ by $C-C$ differ from it by at most $0.02$ in total variation. Any sum $h$ of two such shifts also gives distance at most $0.04$, so $C$ and $C+h$ intersect. Hence $C-C$ is a subgroup. If zero, $f$ has an atom of mass $\ge0.99$. Otherwise averaging all translates gives total variation $\le0.02$ from uniform.

In the atom case translate the atom to zero, give it mass $1-t$, and write $g_0$ for the remaining normalized law if $t>0$. Then
$$
     \mathsf H(f)=h(t)+t\mathsf H(g_0),\qquad
     \mathsf H(U-U')\ge h(2t(1-t))+2t(1-t)\mathsf H(g_0),
$$
where $h$ is binary entropy. Indeed the nonzero probability lies in $[2t(1-t),2t]$ and the terms with exactly one nonzero input contribute the displayed conditional entropy by concavity. For $0<t\le0.01$ we have $h(2t(1-t))\ge1.3 h(t)$ by $r\log(1/r)\le h(r)\le r\log(e/r)$. This proves (3) here, with $t=0$ immediate.

In the other case convolution by the law of $-U'$ contracts relative entropy toward uniform by a factor at most $0.04$. To verify this, write $K$ for this channel. Any two output laws differ in total variation by at most $0.04$, since the rows have this property. For distributions $a,b$, with $b$ positive, use
$$
 D(a\|b)=\int_0^\infty\left(\sum_i(a_i-rb_i)_+-(1-r)_+\right)\frac{dr}{r}.
$$
The identity follows by integrating first from a small positive lower endpoint and taking the limit. The numerator in parentheses equals the smaller of the positive and negative masses of $a-rb$. Split these two parts into equal masses of that smaller size and a remainder of one sign. After applying $K$ the equal parts cancel to within a factor $0.04$ in either sign, and the one-sign remainder cannot increase the smaller mass above that bound. Integrate and use invariance of uniform measure. Since relative entropy to uniform is the entropy deficit, (3) follows.

Now let $f$ be a random conditional law at one digit and $g$ an independent copy. Set $a=\mathbb E\mathsf H(f)$ and $e=\mathbb E d(f,g)$. Then
$$
                e<c_0\quad\Longrightarrow\quad \min(a,\ell-a)\ll e           \tag{4}
$$
for some absolute $c_0>0$. In fact $\mathbb E d(f,f)\le 2e$ and $\mathbb E|\mathsf H(f)-a|\le2e$. Choose one realization with sum at most $4e$ and apply (3). We permit the weaker bound $\min(a,\ell-a)\ll e\ell$ for every $e$.

## 3. Comparing clusters up to multiplication

For a finite set $Y\subset\mathbb Z[i]$ use uniform measure, denoting its random point also by $Y$ in entropy expressions. Fix any finite list of distinct split prime ideals with depths $k_{\mathfrak p}\ge1$. Reveal the complete blocks $Y\bmod\mathfrak p^{k_{\mathfrak p}}$ in any order, revealing the digits within each block from low to high. Write $a_i(Y)$ for the conditional entropy increment at digit $i$, and $A_j(Y)$ for the sum of the increments of block $j$. Both condition on all earlier revelations. A chosen split side gives an additive identification with $\mathbb Z/p^k$ at depth $k$. Subtraction of digits includes a translation fixed by earlier digits.

For independent $Y,Y'$ from the same set, let $f,g$ at digit $i$ be the conditional laws given their respective preceding digits, and $e_i(Y)=\mathbb E d(f,g)$. Then
$$
           \sum_i e_i(Y)\le\mathsf H(Y-Y')-\mathsf H(Y)
                        \le \log(|Y-Y|/|Y|).                                 \tag{5}
$$
Indeed the entropy increment of the difference at a digit is at least its conditional entropy given both input histories. This equals $a_i(Y)+e_i(Y)$. The residual entropy of the actual difference given its full projection is at least the residual entropy of $Y$, by conditioning further on $Y'$. This proves (5). Thus outside $O(\log(|Y-Y|/|Y|))$ exceptional digits the defects in (4) sum to $O(\log(|Y-Y|/|Y|))$.

For two independent uniform inputs $Y,Z$ from possibly different sets the same proof, using the absolute entropy difference bound before (3), gives
$$
          \sum_j|A_j(Y)-A_j(Z)|\le
                2\log\frac{|Y-Z|}{\sqrt{|Y||Z|}} .                          \tag{6}
$$
Here use the average of the two lower bounds for residual entropy.

For a Gaussian integer $r\ne0$ we have
$$
                 \sum_j |A_j(rY)-A_j(Y)|\le 2\log |r|^2 .                      \tag{7}
$$
To see this, each scaled block is a function of the original block and loses at most $\min(k_{\mathfrak p},v_{\mathfrak p}(r))\log p$ in entropy given the original history, by the fiber size. Conditioning only on earlier **scaled** blocks can only increase that entropy. Hence the sum of positive decreases is at most $\log |r|^2$ by ideal factorization. The sum of increases is bounded by the decreases since the full scaled projection is a function of the original projection. This uses complete blocks. Individual digits can shift position when $r$ is divisible by $\mathfrak p$.

Suppose a subset $P_*$ is a disjoint union of at most $e^{O(b)}$ sets $Y_s$, with weights $w_s=|Y_s|/|P_*|$, and a reference set $Z$ satisfies
$$
\begin{gathered}
      |Y_s|,|Z|\ \in [n e^{-O(b)},n],\qquad |Y_s-Y_s|\le n e^{O(b)},\\
   |r_s Y_s-t_s Z|\le n e^{O(b)},\qquad
   0<|r_s|^2,|t_s|^2\le e^{O(b)},\qquad r_s,t_s\in\mathbb Z[i].
\end{gathered}                                                               \tag{8}
$$
Thus for every ordering of every list,
$$
 \sum_j|A_j(Y_s)-A_j(Z)|\ll b,\qquad
 \mathsf H(P_*\bmod\mathfrak q)\le O(b)+\sum_j A_j(Z),                        \tag{9}
$$
by (6)–(7) and encoding the cluster index. Here $\mathfrak q$ denotes the product over this list.

## 4. Compressing the joint label without independent coordinates

At each listed block $j$ fix any target residue at its full depth. Write $m_{sj}$ for its mass in $Y_s$, $m_j=\sum_s w_s m_{sj}$. Take all primes sufficiently large. Every digit $i$ of this block in $Y_s$ has a fixed value with marginal probability at least $m_{sj}$. Conditioning on history only lowers entropy on average. If $m_{sj}\ge p^{-1/2}$ then
$$
              \ell-a_i(Y_s)\ge m_{sj}\log(p m_{sj})-m_{sj}
                                         \ge m_{sj}\ell/3 .
$$
The first inequality follows from relative entropy to uniform after combining all other digits into one event. By (4), if $e_i<c_0$ then either $a_i\ll e_i$ or $m_{sj}\ell\ll e_i$. In either case $m_{sj}a_i\ll e_i$. At an exceptional digit $m_{sj}a_i\ll e_i\ell$. Hence in every block, allowing also the case $m_{sj}<p^{-1/2}$,
$$
        (m_{sj}-p^{-1/2}) A_j(Y_s)\ll (\log p)\sum_{i\in j} e_i(Y_s).
$$
Replace $A_j(Y_s)$ on the left by $A_j(Z)$, paying at most $O(b)$ in total by (9). Sum, use (5) and average over $s$. For $p\le T^A$ this gives
$$
                   \sum_j(m_j-p^{-1/2})A_j(Z)\ll_A b\log T.                 \tag{10}
$$
In particular if $m_j\ge\rho$ and $p^{-1/2}\le\rho/2$ throughout the list, then
$$
                      \mathsf H(P_*\bmod\mathfrak q)
                                     \ll_A b(\log T)/\rho.                    \tag{11}
$$
A single target per block suffices, even though the entropy on the left includes **all** its residue classes. The different targets need never be attained simultaneously. No product measure on labels of $P_*$ has been assumed.

For squarefree ideal projections one can also transfer (4) directly. The block increments of $P_*$ dominate the weighted averages of $A_j(Y_s)$, by conditioning on the cluster index, and the sum of the excesses is at most the entropy of that index. By (9), $\sum_j|A_j(P_*)-A_j(Z)|\ll b$. If the reference also has $|Z-Z|\le n e^{O(b)}$, (4)–(5) on $Z$ show that after removing $O(b)$ levels, the sum over the others of $\min(A_j(P_*),\log p-A_j(P_*))$ is $O(b)$.

## 5. Obtaining the clusters for a sparse square

Here are the parameter and size details connecting (1) to (8). We use [SA](../pin-fibers/sparse-structure.md), [SI](../pin-fibers/sparse-iteration.md), [SM](../pin-scales/sparse-middle.md), [CL](../hinge-transfer/star/cluster-lemma.md) and the tail argument of [overlap §§2–3](../pin-couplings/overlap.md). In this setting we only need the first height reduction, without a digit predictor.

Choose $\alpha>0$ as small as required in overlap §3, in particular $220\alpha<1$ and $2\alpha C_1<1/2$ for SI (4). Choose $8\delta<\alpha/16$ and $4\delta<\gamma$. Decrease $c>0$ in the sparse range as necessary. Put
$$
 B=T^{1-8\delta},\qquad b=T^{2\delta}B=T^{1-6\delta},\qquad
 Y_0=e^{100T},\qquad k=2\lceil T\rceil .
$$
Use the middle and high tests of SM §§2–5. Thus the middle primes satisfy $e^B<p\le Y_0$ with first-level collision probabilities below $p^{-\alpha}$ on both sides. At the high primes $Y_0<p\le N^\theta$ test every split prime. Require order zero on one chosen side at each test. Let $W$ be the passing indicator. Write $\Omega$ for the product of $1-1/p$ over all tests and $\Omega_h$ for the high product. Then
$$
                  \Omega\gg\sqrt{B/L},\qquad \Omega_h/\Omega\ll T
$$
by Mertens' estimate for primes $1\bmod4$. On products $U\times V$ with masses $a_U=|U|/n,a_V=|V|/n$ we need the row-sensitive form of SM (4),
$$
 n^{-2}\sum_{U\times V}W\ge0.8\Omega a_U a_V
             -O\big(\Omega_h(T^{-10}a_U^{1-1/k}+e^{-90T})\big).              \tag{12}
$$
Indeed SM §3 proves a $k$th moment bound for the centered average against $1_V$ with arbitrarily large fixed polynomial saving after taking the root. Apply Hölder on $U$ at the end, keeping the displayed mass power. For the high comparison of SM §4 use its Gram estimate with $G=1$ and the displayed middle polynomials there of independent absolute mean $O(1)$. The cost is $O(\Omega_h e^T/Y_0)$. The same lower sandwich yields (12). No degree, discriminant or denominator losses occur in this square.

Discard diagonal and capped arms as in overlap §2, at negligible cost. Use the first version of SM §5 with $P_0=\sqrt T$. For untested light primes $\sqrt T<p\le e^B$ impose a bound $b$ on the sum of the selected orders weighted by $\log p$. This costs $O(T^{-2\delta}\Omega n^2)$ by SM (5), (13) and Markov. At primes $p\le\sqrt T$ and the remaining heavy primes $p>\sqrt T$ through $Y_0$, separately, impose bounds $10T$ on the analogous sums. The losses are exponentially small in $T$ relative to $\Omega n^2$ by the subvector count and high-sieve comparison in overlap §3. Group by pin, length and orders above $N^\theta$. There are boundedly many groups per pin and length. By (1) groups of size below five cost $O(T^{-2\delta}\Omega n^2)$ arms. Freeze all other groups.

Every ratio of two arms in a frozen group has denominator height (log norm) at most $50T$. The list of all such ratios through height $h$ across groups has log size at most $C'b+2\alpha h$. This is SM (14) with light-order cost $b$ instead of $O(B)$. The caps below $\sqrt T$ cost $O(\sqrt T\log T)$, and heavy primes have $\sum p^{-2\alpha}\ll T^{1-\alpha/2}=o(b)$. Use SI (4) and SA (7) exactly as in overlap §3. Starting at $h_0=50T$ let $s_j=C'b+2\alpha h_j$, $h_{j+1}=C_1s_j$. At each step delete base arms with a pair of distinct nonreal comparison rotations within the current height bound having fewer than $e^{-4s_j}n^2$ simultaneous occurrences on $P^2$. In units of $\Omega_h n^2$ the cost is
$$
                  O(e^{2s_j}(e^{-4s_j}+e^{-17T/4})).
$$
Here $s_j\le T/2$ for large $T$, and $s_j\gg b$. Every comparison of a remaining arm to its frozen group with nonreal rotation can be paired with another such comparison. Hence SI (4) bounds each new height by $h_{j+1}$. In $O(\log T)$ steps heights become $O(b)$ and the additional loss is negligible. In total all but $O(T^{-2\delta}\Omega n^2)$ passing arms now have two nonreal distinct rotations from a common list of size $e^{O(b)}$, both taking their target to points in $P$.

Use the method of CL §5. As long as an unused set $V$ has mass at least $T^{-3\delta/2}$, (12) leaves $\gg T^{-3\delta/2}\Omega n^2$ of these arms in $P\times V$. Pigeonholing the list and applying SA (7) gives a pair of rotations occurring on $n^2 e^{-O(b)}$ ordinary pairs in $P\times V$. The error is absorbed since $b=o(T)$ and the product ratio is $O(T)$. The path argument of SA §4 gives a cluster $Y_s\subset V$ of size at least $n e^{-C_2 b}$ and difference set of size at most $n e^{C_2 b}$ for a fixed $C_2$. Remove it and repeat. There are at most $e^{C_2 b}$ clusters.

Call an ordered cluster pair good when some two such distinct nonreal rotations from the list have at least $n^2 e^{-C_3 b}$ simultaneous occurrences there. Choose $C_3$ sufficiently large compared with $C_2$ and the list exponent. Summing SA (7) over cluster products and rotation pairs bounds the surviving arms on bad products by $o(T^{-2\delta}\Omega n^2)$. Thus the total passing mass on bad products is $O(T^{-2\delta}\Omega n^2)$. Apply (12) once per row with $V$ the union of bad partners. By Hölder, $\sum_s a_{Y_s}^{1-1/k}\le e^{C_2 b/k}\le2$ for large $T$. The exponential errors are also summable. Consequently the normalized ordinary area of bad products is $O(T^{-2\delta})$. Some row with reference cluster $Z$ has good partners covering a fraction $1-O(T^{-3\delta/2})$ of the original points. These partners form $P_*$.

For each such partner $Y_s$, CL (5) gives $|Z-\lambda Y_s|\le n e^{O(b)}$ for $\lambda=u/(u-1)$ with $u$ one of its rotations. In lowest Gaussian terms $u=a/d$ with $|a|^2=|d|^2\le e^{O(b)}$. Take $r_s=a,t_s=a-d$ in (8). This use of the scaled comparison avoids the further loss in unscaled log doubling from CL (6).

## 6. Restoring the omitted points

Take the depths of §1 and ignore zero depths. For the corresponding target classes the masses on $P_*$ are still $\ge T^{-\delta}/2$, since only $O(T^{-3\delta/2})$ of the points have been lost. As $\gamma>4\delta$, (11) gives
$$
                    \mathsf H(P_*\bmod\mathfrak q)
                              \ll_A T^{1-5\delta}\log T.                       \tag{13}
$$
The same bound holds on every subprojection obtained by shortening any depths. It implies the stronger cover in §1 by Markov applied to the negative log label probabilities.

For a subprojection of ideal norm $D\le N^{1/4}$, each label has probability $O(e^T/D)$ on $P_*$. Indeed its fiber is a translated square lattice of spacing $\sqrt D$ since Gaussian ideals are principal, giving $O(N/D)$ points in the original square. Hence $\log D\le T+\mathsf H(P_*\bmod\mathfrak q)+O(1)$. If the full log norm were greater than $2T$, one could stop adding single digits at the first crossing, giving $2T<\log D\le 2T+A\log T$ and a contradiction. Apply the bound now to the full projection. This proves the log norm estimate in (2). Finally reveal whether $X$ lies in $P_*$, paying at most $\log 2$ in entropy. On the exceptional set bound the projection entropy by the full log norm. Together with (13) this proves (2).

## 7. An entropy criterion with no large atom requirement

In the same range assume (1). This time take **any** list of split prime ideals in the range of §1 with depths at most $T^\delta$. Assume that for each included digit of the original set $P$, its entropy conditional on preceding digits on that side is at most
$$
                           (1-T^{-\delta})\log p .                             \tag{14}
$$
This can also be assumed conditional on all previous digits in a fixed ordering by prime-ideal blocks. Then (2) and the stronger covering conclusion hold on this projection too. For instance one may take every first digit supported on at most $p^{1-T^{-\delta}}$ elements. No branch-size or product assumption is involved.

For each $Y_s$ we have
$$
                 \sum_i|a_i(Y_s)-a_i(Z)|\ll b T^\delta .                       \tag{15}
$$
To check this, temporarily discard the blocks dividing $r_s t_s$ in (8). Their total log size is $O(b T^\delta)$ by the depth restriction. On the retained digit chain the two multiplications act by units, so preserve all prefix entropies. Apply the digit version of (6) to the two scaled sets. Reinserting the omitted blocks decreases the conditional entropies on the previously retained digits by at most the total log size reinserted, summed over those digits, by the chain rule. The reinserted entries themselves cost at most the same amount. This proves (15) in the common full ordering.

The same inequality holds with $P_*$ replacing $Y_s$ by the mixture argument after (11). Also $a_i(P)\ge (|P_*|/n)a_i(P_*)$, by conditioning on membership. Hence (14) implies
$$
                  a_i(P_*)\le (1-T^{-\delta}/2)\log p.
$$
At digits where $a_i(Z)\le(\log p)/2$ the sum of $a_i(Z)$ is $O_A(b\log T)$ by (4)–(5). At the other digits put $\ell_i=\log p$. Then
$$
  (T^{-\delta}/2)\ell_i\le \ell_i-a_i(Z)+|a_i(P_*)-a_i(Z)|.
$$
Summing and applying (4), (5) and (15) gives total $\sum \ell_i\ll_A b T^{2\delta}$ on these other digits. By (9), $\mathsf H(P_*\bmod\mathfrak q)\ll_A T^{1-4\delta}$. Section 6 now gives the claimed bounds, including a cover by $\exp(T^{1-3\delta})$ classes with lost mass $O_A(T^{-\delta})$.

## 8. Arbitrary coupling of large alphabets

For example let $Q$ be the product of the split primes in $[R,2R]$ with $R\to\infty$, and set $m=Q\lceil e^{R^3}\rceil$. Set $M=\log Q\asymp R$ by the fixed-progression prime number theorem. On each split side choose any alphabet of size at most $p^{0.9}$. In their Cartesian product take **any** set of joint labels $S$ with $|S|\ge Q^{1/2}$. Use Gaussian CRT to interpret them modulo $Q$. Let $P$ be any fixed positive fraction or more of the grid sites reducing into $S$, with no other points. Then for some absolute $\delta>0$ and all sufficiently large $R$,
$$
                   \sum_x D_x(P) > n^2 T^{1/2-6\delta}/\sqrt L .
$$
Indeed $T=2M-\log |S|+O(1)$ lies between $0.2M$ and $1.5M+O(1)$, and the sparse range holds. With $A=2,\gamma=1/2$ take both sides at every prime. All digits meet (14), but the log norm $2M$ exceeds $T$ by at least $M/2-O(1)$, contradicting (2) if (1) holds. The same conclusion follows even for arbitrary $P$ on these alphabets with $T\le(2-\epsilon)M$ for fixed $\epsilon>0$. Here the density within the product of the local alphabets can be exponentially small in $T$.

More generally (14) can use marginal digit entropy, even with full support. The proof gives no contradiction if the biased projections carry little joint entropy and have small total log norm, or if there is too little bias. The unrestricted conjecture remains unresolved.

[Finite diagnostics](check_entropy_depth.py) · [Recorded output](entropy-depth-results.txt)
