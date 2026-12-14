# A stabilizer obstruction to Grynkiewicz–Wang Conjecture 2.2

**2828.** The structural conclusion of [Grynkiewicz and Wang, *Pollard's theorem in general abelian groups*, arXiv:2601.17922v1, Conjecture 2.2, p. 22][gw] is false as stated. A direct counterexample lies in $\mathbb Z/6\mathbb Z$. The obstruction also occurs for proper sumsets and even when the ordinary sumset and the top popular sumset have the same stabilizer. We determine exactly which part of the proposed conclusion can fail when $t=\min(|A|,|B|)-1$.

This is **not** a counterexample to their Theorem 1.8. The examples below satisfy the numerical bound (2.42) using the stabilizer of the top popular sumset. They do not settle that bound in general.

## 1. The two levels in the conjecture

Use the definitions of [§1.1 of the preprint](https://arxiv.org/pdf/2601.17922v1#page=1). For finite subsets $A,B$ of an abelian group $G$, write
$$
 r(z)=|\{(a,b)\in A\times B:a+b=z\}|,\qquad
 S_i=\{z:r(z)\ge i\}=A+_i B,\qquad
 \operatorname{Stab}(S)=\{g:S+g=S\}.
$$
For a positive integer $t\le\min(|A|,|B|)$ put
$$
 T_t=\sum_{i=1}^t |S_i|=\sum_z\min(t,r(z)),\qquad
 D_t=t(|A|+|B|-t)-T_t .
$$
The hypothesis in Conjecture 2.2 is $D_t>0$. In particular $S_t$ is nonempty: otherwise $T_t=|A||B|\ge t(|A|+|B|-t)$. Thus $H=\operatorname{Stab}(S_t)$ has finite order $h$, since a translate of $H$ is contained in $S_t$. Write $t=sh+u$ with $s\ge0$ and $1\le u\le h$.

In this notation the proposed conclusion requires subsets $A'\subseteq A,\ B'\subseteq B$ deleting fewer than $u$ elements in total, with
$$
 A'+B'=A'+_u B'=S_u,\qquad
 \operatorname{Stab}(A'+B')=\operatorname{Stab}(A'+_u B')=H,
 \qquad D_t\le u(h-u).                                           \tag{1}
$$
The first two conditions alone imply
$$
                    \operatorname{Stab}(S_u)=\operatorname{Stab}(S_t).       \tag{2}
$$
Both levels in (2) are determined by the **original** inputs. No choice of subsets can repair a violation.

## 2. Six residues

Take $G=\mathbb Z/6\mathbb Z$, $A=\{0,1,3,4\}$, $B=-A=\{0,2,3,5\}$ and $t=3$. The rows and columns below list all ordered pairs, with entries their sums modulo six:
$$
\begin{array}{c|cccc}
 + &0&2&3&5\\ \hline
 0&0&2&3&5\\
 1&1&3&4&0\\
 3&3&5&0&2\\
 4&4&0&1&3
\end{array}
$$
Thus the multiplicities at $0,1,\ldots,5$ are $(4,2,2,4,2,2)$, giving
$$
 S_1=S_2=G,\qquad S_3=\{0,3\},\qquad T_3=6+6+2=14<3(4+4-3)=15.
$$
Here $H=\{0,3\}$, $h=2$ and $3=1\cdot2+1$, so $u=1$. The lower level has stabilizer $G$, not $H$. Indeed no deletion at all would be allowed. This disproves (1) although $D_3=1=u(h-u)$. Theorem 1.8 of the preprint would require $T_3<14$ in this example, not $T_3=14$.

## 3. A family and a failed repair

Let $h,k\ge2$ be integers, let $K$ be cyclic of order $(k+1)h$ and $H$ its subgroup of order $h$. Set $C=K\setminus H$, $A=B=C$, and $t=(k-1)h+u$ with $1\le u<h$. For $z\in K$, the excluded first coordinates for a representation are exactly $H\cup(z-H)$. Thus $r(z)=kh$ on $H$ and $(k-1)h$ elsewhere. Consequently
$$
 S_t=H,\qquad S_u=K,\qquad
 T_t=(kh)^2-h(h-u),\qquad D_t=u(h-u)>0 .
$$
In this family every allowed positive remainder below $h$ occurs. The ratio of the lower-level to the upper-level stabilizer sizes is $k+1$, unbounded even for fixed $h$.

To see that the obstruction is not just saturation of the ambient group, use $G=K\times\mathbb Z$, $A=C\times\{0\}$ and $B=(C\times\{0\})\cup\{(0,1)\}$ with $2\le u<h$. The new sums in layer one are exactly $C\times\{1\}$, each represented once. Therefore
$$
 S_t=H\times\{0\},\qquad S_u=K\times\{0\},\qquad
 D_t=u(h-u)+t-kh=(u-1)(h-u)>0 .
$$
The ordinary sumset consists of $K\times\{0\}$ and $C\times\{1\}$. Its stabilizer is $H\times\{0\}$, since a period must fix the two layers and $\operatorname{Stab}_K(C)=H$. Thus even adding $\operatorname{Stab}(A+B)=\operatorname{Stab}(S_t)$ to the hypothesis would not suffice. These same arguments work with the second factor cyclic of any order at least three, giving proper sumsets of arbitrarily small positive density.

## 4. Exact diagnosis one step below the smaller size

Here is a positive counterpart, valid for arbitrary abelian groups. Assume $2\le a=|A|\le b=|B|$, $t=a-1$, and $D_t>0$. Put
$$
 F=\{z:z-A\subseteq B\},\qquad B_0=F-A,\qquad
 H_0=\operatorname{Stab}(F),\quad h_0=|H_0|,\qquad
 e=|A+H_0|-a,\quad \ell=b-|B_0|.
$$
Then
$$
 S_t=F,\qquad H=H_0,\qquad u=h_0-e-1,\qquad
 \ell<u,\qquad
 A+B_0=A+_u B_0=S_u,\qquad D_t=u-\ell.                          \tag{3}
$$
In particular (1) holds **if and only if** (2) holds at this threshold.

**Proof.** Only the sums with all $a$ representations, namely $F$, lose one under truncation, so
$$
          T_t=ab-|F|,\qquad D_t=|F|-(b-a+1)>0 .
$$
In particular $F$ is nonempty and finite, $B_0\subseteq B$, and $\operatorname{Stab}(B_0)=H_0$. Indeed every period of $F$ preserves $F-A$; conversely if $g$ preserves $F-A$ then for each $z\in F$ we have $(z+g)-A\subseteq B_0\subseteq B$, whence $F+g\subseteq F$ and equality by finiteness.

Apply Kneser's theorem to $F$ and $-A$ ([Theorem 1.3](https://arxiv.org/pdf/2601.17922v1#page=2)). The nonnegative difference
$$
                d=|B_0|-(|F|+a+e-h_0)
$$
is a multiple of $h_0$ because $B_0,F,A+H_0$ are $H_0$-periodic. Substitution gives $0<D_t=h_0-1-e-\ell-d$, forcing $d=0$ and $e+\ell\le h_0-2$.

If $z\notin F$ then $z-A$ is not contained in $B_0$. A whole $H_0$-coset touched by $z-A$ is disjoint from $B_0$, and contains at least $h_0-e$ elements of $z-A$. Even after allowing $B\setminus B_0$, at least $h_0-e-\ell\ge2$ of these are missing from $B$. Thus $r(z)\le a-2$, proving $S_t=F$ and $H=H_0$. Since $a+e$ is a positive multiple of $h_0$, the positive remainder of $a-1$ is $u=h_0-e-1>\ell$. The calculated deficit is $u-\ell$.

Every $z\in A+B_0$ has at least $h_0-e$ representations from $A,B_0$: vary the first summand over the elements of $A$ in its coset, and use the periodicity of $B_0$. Outside this sumset, $B\setminus B_0$ gives at most $\ell<u$ representations. This proves (3). Since $h-u=e+1\ge1$, the numerical bound holds. If (2) holds, $A'=A,\ B'=B_0$ now give all of (1); necessity was observed in §1. In fact with these choices the hole count of the preprint is $\rho=e$ and $(u-\ell)(h-\rho-u)=u-\ell=D_t$, the numerical expression in its proposed strengthening (2.43). $\square$

## 5. Context and checks

The [arXiv record][abs] checked 2026-12-14 listed v1, submitted 2026-01-25. The authors present their conjecture as tentative. In particular the first reflected-set example on p. 23 already **assumes** equal periods of the set and its difference set; the conjecture on p. 22 does not impose this condition. The six-residue input is also an instance of the coset progressions in [Grynkiewicz, *On extending Pollard's theorem for t-representable sums*, Example 1, p. 4 of the author's PDF][earlier] (two cosets on each side in a quotient of order three). The input and its numerical loss are not being claimed as new. The issue here is the additional equality of stabilizers demanded in the 2026 formulation.

A search on 2026-12-14 for the paper title, arXiv identifier and authors with “Conjecture 2.2”, “counterexample”, “stabilizer”, “correction” and “erratum” did not locate a correction or a prior explicit refutation of that equality. The same conjecture is indexed at [MathDB 372756][db]. This is a limited search, not a priority claim. The general Kneser–Pollard problem remains distinct from the proposed formulation.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). This checks the table, finite members of both families, and (3) on every strict input at the stated threshold for all abelian groups up to order eight, using direct convolution and translations. The counterexample itself requires no computation beyond §2.

[gw]: https://arxiv.org/pdf/2601.17922v1#page=22
[abs]: https://arxiv.org/abs/2601.17922
[earlier]: https://www.diambri.org/Mathpdfs/pollard--vFIN.pdf#page=4
[db]: https://mathdb.com/p/372756/a-kneser-pollard-theorem-for-higher-representation-sums
