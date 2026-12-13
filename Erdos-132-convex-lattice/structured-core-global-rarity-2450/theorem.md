# From one additive core to global rarity of planar distances

Let $S$ be a set of $n$ distinct sites in the Euclidean plane. Let $D$ count the distinct **positive distances**, not the diameter, and $K$ count the distances realized on at least one and at most $n$ unordered pairs of the **full set** $S$.

**Theorem.** Fix an integer $d\ge1$ and a real $B>0$. Suppose along a sequence with $n\to\infty$ that $A\subseteq S$ has size $m\ge n^{1-o(1)}$ and is contained in
$$
 Q=\left\{a+\sum_{i=1}^d t_i v_i:
         t_i\in\mathbb Z,\ 0\le t_i\le n^B\right\}.
$$
All $a,v_i\in\mathbb R^2$ may vary with $n$ and representations need not be unique. Then
$$
                          K\ge n^{1-o(1)}.
$$
No condition is imposed on the other $n-m$ sites. The size condition on $m$ means that for each fixed $\eta>0$ we eventually have $m\ge n^{1-\eta}$, and likewise for the asserted lower bound on $K$.

More generally, for fixed $0<\epsilon<1/10$ and $m\ge n^{9/10+\epsilon}$ under the same progression hypothesis,
$$
                       K\ge (m/n)^8 n^{1-o(1)}.                 \tag{1}
$$
Here the loss is uniform for fixed $d,B,\epsilon$. The main conclusion follows by taking any such fixed $\epsilon$ when $m\ge n^{1-o(1)}$.

**Consequence for small doubling.** It suffices for the main conclusion that some $A\subseteq S$ of size $m\ge n^{1-o(1)}$ satisfy $|A+A|\le C_0 m$ for fixed $C_0$, with sums in the additive group of the real plane. This is not a doubling condition on $S$ itself.

The earlier [additive-cover argument, §§1–3](https://github.com/blakestone-x/math/blob/8957814d251b019cbee4fd84d3bef0ef4f71930c/Erdos-132-convex-lattice/additive-covers.tex) handles a progression cover of the entire set. The step here is to produce such a cover from just one large core, or to detect a large line. In particular we do **not** infer full-set rarity from a bound for pairs internal to $A$.

## 1. Circle counts and the distance budget

We use [M.-C. Chang, proof of Proposition 3, (3.2)–(3.3), p. 16](https://math.ucr.edu/~mcc/paper/110%20Factor.pdf#page=16). For a fixed nonzero complex product, the number of distinct factor pairs with the factors in two translated complex progressions of fixed ranks $d_1,d_2$ and integer coefficients of magnitude at most $J$ is
$$
                  \le \exp\!\left(O_{d_1,d_2}
                    \left(\frac{\log J}{\log\log J}\right)\right)
$$
for sufficiently large $J$. This is uniform in the product, shifts and generators. It counts factor values, not coefficient representations; properness is not required. A constant for the ordering of the factors is immaterial.

Thus in any translated planar progression of fixed rank $e$ and integer coefficients of magnitude at most $n^b$ for fixed $b>0$, every circle contains at most $U_{e,b}(n)=n^{o(1)}$ distinct sites, uniformly. Indeed identify the plane with $\mathbb C$ and use
$(x-p)\overline{(x-p)}=r^2$ for a circle of center $p$ and radius $r>0$, in the shifted progression and its conjugate, with $J=\max(3,\lceil n^b\rceil)$. Radius zero accounts for at most one site. We take all these bounds at least one.

Since every distance not counted by $K$ uses at least $n+1$ pairs,
$$
                  D-K\le\binom n2/(n+1)<n/2.
$$
If $D>n$ there is nothing to prove. Assume $D\le n$; the next two sections work for any fixed $D\le Cn$, $C\ge1$. Set $c=C+1$. The universe of squared distances in $S$, now **including zero**, has size at most $cn$.

## 2. Reference palettes and a common list of triples

Write $U=U_{d,B}(n)$, and let
$$
  R=\left\lceil\frac{cnU}{m}\right\rceil,\qquad
  s=\frac{cn}{4R^2},\qquad
  \Lambda_z=\{|x-z|^2:x\in A\}\quad(z\in S).
$$
By the circle bound $|\Lambda_z|\ge m/U\ge cn/R$. Take a maximal family of reference pins $p\in S$ whose palettes pairwise intersect in fewer than $s$ labels. It has fewer than $2R$ pins: the first $2R$ would by the two-term inclusion–exclusion bound have union of size at least
$$
                2R\frac{cn}{R}-\binom{2R}{2}s
                      \ \ge\ \frac32 cn>cn.
$$
By maximality, every $z\in S$ shares at least $s$ labels with some reference $p=p(z)$, with a reference allowed to use itself. Choose one anchor $x\in A$ for each shared label, forming a set $A_z$ of size $q_z\ge s$. For each $x\in A_z$ there is $y\in A$ with
$$
                         |x-z|^2=|y-p|^2.                     \tag{2}
$$

We have $R\le 2cnU/m$, hence $s\ge m^2/(16cnU^2)$. In the range of (1) this is at least $n^{4/5+2\epsilon-o(1)}$. If any line contains at least $s/2$ sites of $A$, [the four-fifths line theorem (2437), (1)](https://github.com/blakestone-x/math/blob/8957814d251b019cbee4fd84d3bef0ef4f71930c/Erdos-132-convex-lattice/four-fifths-heavy-line-threshold-2437/theorem.md) gives $D\ge n-o(n)$ and $K\ge n/2-o(n)$ for the full set. This proves (1) in this branch; we do not claim a rare prefix here.

Otherwise sample one ordered triple uniformly from all $m^3$ triples of $A$ with replacement. There are at least
$$
               q_z(q_z-1)(q_z-s/2)\ \ge\ q_z^3/4
$$
ordered noncollinear triples of $A_z$ for large $n$: the first two anchors must be distinct and their line misses at least $q_z-s/2$ choices of the third. Thus the hit probability for each $z$ is at least $(s/m)^3/4$. For
$$
                L=\left\lceil 8(m/s)^3\log(2n)\right\rceil
$$
independent samples, the probability of missing any pin is at most
$n\exp(-L(s/m)^3/4)\le 1/(4n)<1$. Fix one common list hitting every pin. The choice of $p(z)$ and of the sets $A_z$ was made **before** sampling.

## 3. Recovering every site, including exterior sites

For a fixed reference $p$, each $\lambda=|y-p|^2$ for $y=a+\sum t_i v_i\in A$ is
$$
 |a-p|^2+\sum_i t_i\,2(a-p)\cdot v_i+
                 \sum_{i,j}t_i t_j\,v_i\cdot v_j.
$$
The last sum is over ordered indices, so both cross terms are present. In every difference of two such labels the constant cancels. All these differences lie in a single centered real progression $G_p$ of rank at most $d+d^2$ generated by $2(a-p)\cdot v_i$ and $v_i\cdot v_j$, with integer coefficient magnitudes at most $n^{2B}$. In fact each coefficient is the difference of two integers in $[0,n^{2B}]$.

Fix a sampled noncollinear triple $x_0,x_1,x_2$ and a reference $p$. If the triple hits $A_z$ with reference $p$, use (2) to write $\lambda_i=|x_i-z|^2=|y_i-p|^2$. Then
$$
     2(x_i-x_0)\cdot z=|x_i|^2-|x_0|^2-(\lambda_i-\lambda_0),
                 \qquad i=1,2.                                \tag{3}
$$
The linear map $T:z\mapsto(2(x_1-x_0)\cdot z,2(x_2-x_0)\cdot z)$ is invertible. If $b=(|x_1|^2-|x_0|^2,|x_2|^2-|x_0|^2)$, all such pins belong to
$$
                         T^{-1}\bigl(b-(G_p\times G_p)\bigr).
$$
This is one translated planar progression of rank at most $e=2(d+d^2)$ and the same coefficient bounds: apply the fixed inverse matrix to the translation and to each coordinate generator. The determinant need not be uniformly large. It is nonzero and fixed for this triple.

Taking all reference/triple choices gives a cover of **all** $S$ by
$$
               h\le 2RL=O_C\bigl((n/m)^4 U^7\log(2n)\bigr)    \tag{4}
$$
such progressions, since $m/s\le16cnU^2/m$. In particular $h=n^{o(1)}$ for the main theorem.

## 4. Global multiplicities and the doubling corollary

For completeness, assign each site to one covering progression and discard empty parts. For any ordered pair of parts the set of displacements from the first to the second lies in a translated progression of rank at most $2e$ with coefficient magnitudes at most $n^{2B}$, using separate generators for the two parts, of opposite signs as needed. In particular the rank bound is $2e=4(d+d^2)$, not a function of $h$. Thus at each positive length there are at most $U'=U_{2e,2B}(n)$ distinct displacements per ordered pair of parts.

Use the switching argument of [additive covers, §1](https://github.com/blakestone-x/math/blob/8957814d251b019cbee4fd84d3bef0ef4f71930c/Erdos-132-convex-lattice/additive-covers.tex). List distinct positive distances in descending order. For any one displacement $v$ at rank $j$ in the chosen part pair, take a start $a_*$ minimizing $a_*\cdot v$ among starts realizing $v$. Each other start $x$ supplies a distinct displacement $x+v-a_*$ in the same part pair, strictly longer because
$$
        |x+v-a_*|^2-|v|^2=|x-a_*|^2+2(x-a_*)\cdot v>0.
$$
Hence there are at most $1+(j-1)U'$ starts for $v$. Summing over displacements and ordered part pairs gives $2\mu_j\le h^2 j(U')^2$, where $\mu_j$ is the full unordered multiplicity at rank $j$. Also any one pin sees at most $hU'$ sites per positive distance. Therefore the first
$$
                    \left\lfloor\frac{n-1}{h^2(U')^2}\right\rfloor
$$
distinct distances exist and are rare. By (4) this proves (1), since $(m/n)^8 n\ge n^{1/5+8\epsilon}$ absorbs the floor after subpower losses. This proves the theorem.

Finally, [Green–Ruzsa, Theorem 1.1 and the definitions on pp. 1–2](https://arxiv.org/pdf/math/0505198#page=2) put a finite set of doubling at most $C_0$ in an abelian group inside a coset progression of rank $O_{C_0}(1)$ and size $O_{C_0}(m)$. In $(\mathbb R^2,+)$ the finite subgroup is trivial; the proper progression has index volume equal to its size, so each side is $O_{C_0}(m)\le n^2$ eventually. The theorem applies. This is the only step using Freiman theory.

**Scope.** The argument does not force an additive core in an arbitrary set and does not resolve unrestricted [Erdős problem 132](https://www.erdosproblems.com/132). No priority claim is made. The cited inputs and the distinction from the whole-set progression result were checked on 2026-12-13. Run `python3 verify.py` for exact finite diagnostics of the bounds and reconstructions, not as a replacement for the proof.
