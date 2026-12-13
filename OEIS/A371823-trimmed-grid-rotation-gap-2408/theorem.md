# An asymptotically sharp score gap between nearly equivalent rotations

## 1. The construction

Write $D(w)$ for the number of distinct standardized subsequence types of a permutation $w$, **including empty**, and $d(w)=D(w)/2^{|w|}$. For a gap after $g$ positions, and each type $a$ present, let $R_g(a)$ be the set of counts of selected positions among the first $g$ in masks of type $a$. Define
$$
           \Psi(w,g)=2^{-|w|}\sum_a (|R_g(a)|-1).
$$
A rotation at $g$ moves that prefix to the end. Words and their types are linear; rotations are not identified.

Let $m\ge4$ be an integer, $h=\lfloor m/2\rfloor$, and $1\le\ell\le h$ an integer. In the grid $[m]\times[m]$ of row-column coordinates $(i,j)$, keep

* all sites with $2\le j\le m-1$;
* only $m-\ell+1\le i\le m$ in column $1$;
* only $1\le i\le\ell$ in column $m$.

List the retained sites in increasing lexicographic order of $(i,j)$, writing at each site its rank, starting at one, in increasing lexicographic order of $(j,i)$. This defines a permutation $A$ of length $n=m(m-2)+2\ell$. For a word $A$ let $A+n$ here mean adding $n$ to every entry. Set
$$
   p=A\oplus A=(A, A+n),\qquad q=A\ominus A=(A+n,A),
                  \qquad U=2^{2n}.
$$
Thus each is the other's rotation by exactly half the host length. Direct and skew sums of arbitrary types below have the usual analogous meaning: the left block lies entirely below, respectively above, the right one in value.

**Theorem.** Uniformly in this full parameter range, put $\alpha=2^{-2\ell-2}$ and $\eta=12m\,2^{-m/2}$. Then
$$
 \begin{aligned}
 0&\le 1-d(A)\le\eta,\qquad 0\le1-d(q)\le2\eta,\\
 0&\le 1-\alpha-d(p)\le6\eta+3\cdot2^{-n},\\
 0&\le\Psi(q,n)\le2\eta,\qquad
       |\Psi(p,n)-\alpha|\le4\eta+3\cdot2^{-n}.
 \end{aligned}\tag{1}
$$
In particular, uniformly for $1\le\ell\le m/6$ as $m\to\infty$,
$$
       d(q)-d(p)=2^{-2\ell-2}\left(1+O(m2^{-m/6})\right)>0       \tag{2}
$$
for all sufficiently large $m$. The relative error is in particular $O(1/m)$, with absolute constants, for every sequence $\ell=o(m)$ once it lies in this range.

In the rotation incidence graph, vertices are types of $p$ and $q$ on the two sides. Join them if the same subset of labels gives those types, ignoring edge multiplicities. Its edge count $E$ satisfies
$$
             E=D(A)^2-D(A)+1,\qquad
             D(A)^2=D(w)+U\Psi(w,n)\quad(w=p,q).              \tag{3}
$$
For $\ell\to\infty,\ \ell=o(m)$ both densities tend to one and all but $o(U)$ edges are isolated one-to-one pairs. Nevertheless the score gap in (2) is asymptotic to $(E-D(p))/U$. Reversing the comparison reverses the sign. For fixed $\ell$, the one-sided error $\Psi(q,n)$ tends to zero even though rotation from $q$ to $p$ loses a nonvanishing normalized fraction $(D(q)-D(p))/U=\alpha+o(1)$.

The grid recovery argument adapts the ample-mask construction of [Albert, Coleman, Flynn and Leader, *Permutations Containing Many Patterns*, Propositions 1 and 2](https://arxiv.org/pdf/math/0609771). We use a trimmed grid with optional extreme columns and count the legal split losses. This is a deterministic warning about using normalized near-bijections to infer exact optimizing cuts. **These hosts have not been shown to be greedy rows** of [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq); there is no conclusion here about the [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) deletion question or about the best of all rotations. No novelty claim is made.

## 2. Recovery and endpoint counts

A mask of $A$ is good if it selects in every row at least one site from columns $2,\dots,h$ and one from $h+1,\dots,m-1$, and in every interior column $2,\dots,m-1$ at least one site from rows $1,\dots,h$ and one from $h+1,\dots,m$. There is **no** condition on the two outer columns. Each of the fewer than $4m$ tests uses at least $m/2-3/2$ sites. Thus at most $\eta 2^n$ masks fail, by counting masks missing each test set.

Good masks have distinct types. Indeed descents of the type are precisely the transitions between rows: each row increases, and the last selected column in one row is greater than the first in the next. This assigns a row to each selected letter. Descents of the inverse type are precisely the transitions between occupied columns. Within a column the assigned row indices increase; a step to the next occupied column descends in row because each interior column meets both row halves, column $1$ if present is entirely in the bottom half, and column $m$ if present entirely in the top half. We can identify which columns are occupied: the first recovered column meets the top half exactly when it is column $2$, and the last meets the bottom half exactly when it is column $m-1$. Thus the optional boundary columns are determined, and every selected site is recovered.

In fact even an unguarded competing mask cannot give the same type. Its $m-1$ descents require all $m$ rows and force the same row assignment, since no descent is possible within a row. If column $1$ was absent in the good mask, the smallest selected value is assigned to a top-half row, ruling out column $1$ for its competitor. The analogous largest-value test rules out column $m$ whenever it was absent. Hence the competitor's column support is contained in the good mask's. The inverse descents already require at least as many occupied columns as in the good mask, so the column supports agree. With $s'$ occupied columns there are only $s'-1$ boundaries and all $s'-1$ inverse descents must lie at them: inside a column the positions increase with value. Hence every value rank is assigned the same column in both masks. Combining the row determined by position with the column determined by value fixes every occupied cell. This gives $d(A)\ge1-\eta$.

Let $Z$ count nonempty types of $A$ ending in their maximum, $F$ those starting in their minimum. Write $s=2^{-\ell-1}$, so $\alpha=s^2$. For good masks the first event is equivalent to selecting $y=(m,m-1)$ and omitting all of column $m$. Indeed the last selected site is in the last row; if its column is smaller than $m-1$, a selected earlier site of column $m-1$ exceeds it. If it is $y$, precisely column $m$ can exceed it. Symmetrically the second event requires and suffices to select $z=(1,2)$ and omit column $1$. Either prescription alone occurs on exactly $s2^n$ masks before excluding bad masks. By injection on good masks and the bound on all bad masks,
$$
        |Z/2^n-s|\le\eta,\qquad |F/2^n-s|\le\eta,\qquad
                     |ZF/U-\alpha|\le2\eta.                     \tag{4}
$$
For the upper counts, one may assign a distinct witness mask to each type: the witnesses are either good and prescribed, or bad.

## 3. Splits and graph edges

Let $\mathcal T$ be the type set of $A$. For $p$, each ordered pair $(a,b)\in\mathcal T^2$ gives a type $t=a\oplus b$ and split length $i=|a|$; for $q$ use $a\ominus b$. Every pair is attainable by independent masks in the two blocks. From $(t,i)$ one recovers $a,b$ by standardizing the two pieces. This proves the second identity of (3).

Each ordered type pair in the original blocks maps $(a,b)$ to the edge $(a\oplus b,b\ominus a)$. For a nonempty left type, rotating its selected letters at distinct split lengths gives distinct right types, except that zero and the full length agree: a nonempty permutation has no nontrivial cyclic period. The duplicated edge arises exactly once for each nonempty type of $A$ through the pairs with an empty block. The empty type has only its single split. This proves the first identity of (3).

A good mask gives a type whose first letter is smaller than its last, by the first and last row tests. It has no proper skew split (a cut into two nonempty pieces with every first-piece value larger than every second-piece value). Therefore a skew sum of two good-mask types has a unique proper skew split: any other would be a proper skew split inside one of the two types. Distinct ordered pairs of such types have distinct skew sums. At most $2\eta U$ ordered pairs of masks fail one of the two goodness conditions. This proves $1-d(q)\le2\eta$, and hence $\Psi(q,n)\le2\eta$ by (3).

## 4. Direct-sum loss

First, $d(p)\le1-\alpha$ exactly. In block one select $y$ and omit the entire final column $m$. In block two omit $z$ and the entire first column $1$. This specifies $2\ell+2$ distinct bits. Switching $y$ off and $z$ on preserves the type: either selected letter is between the other two selected pieces in both position and value. These $\alpha U$ switches form disjoint mask pairs because the switch is invertible and the two orientations have opposite prescribed bits.

For an output $t$ of the direct sum, its legal splits are the integers $i$ such that $t=a\oplus b$ with $|a|=i$, $a,b\in\mathcal T$. Their number minus one is exactly the number of **consecutive pairs in the sorted list** of legal splits. Summing over $t$ gives $D(A)^2-D(p)$ by (3). This is an ordered list identity, not a count of cycles in the incidence graph.

Among these pairs, those with consecutive **integer** values $i,i+1$ total exactly $ZF$. Indeed set $u$ equal to the standardized prefix through $i+1$ and $v$ the standardized suffix after $i$. Then $u$ ends in its maximum and $v$ starts in its minimum. Conversely, any ordered pair of such types gives an output
$$
            t=u^{-}\oplus 1\oplus v^{-},\qquad i=|u|-1 ,
$$
where $u^{-}$ deletes its last letter and $v^{-}$ its first, with standardization, and $1$ denotes a singleton. Both splits are legal because deleting a letter preserves membership in $\mathcal T$. These operations are inverse, also when either deleted type is empty.

It remains to bound gaps $i<j$ between consecutive legal splits with $j-i\ge2$. Those with $i=0$ or $j=|t|$ number at most $2D(A)$, since an empty-block split requires $t\in\mathcal T$ and is incident to at most one such gap at that end. For the others write
$$
           t=a\oplus b=a'\oplus b',\qquad |a|=i,\quad |a'|=j.
$$
Call a type good if it admits a good mask. At most $\eta 2^n$ types of $A$ are not good. The gaps with $a'$ not good number at most $\eta 2^nD(A)$, by charging to the **right** split pair $(a',b')$, which fixes $t,j$ and so its unique preceding legal split. The same bound holds for $b$ not good by charging to the left split.

For the remainder we use this property of every good type: a proper direct split must have a singleton prefix or a singleton suffix. In fact, in a good mask a prefix containing the whole first row cannot lie below a suffix containing the whole last row, by their high and low selected columns. If the prefix ends before the first row is exhausted, its last selected column must be $2$, since some later site of column $2$ is selected and any larger column would exceed it. Then the prefix is a singleton, as column $1$ is absent from that row. If the suffix starts within the last row after some last-row letter, the symmetric argument using an earlier selected site of column $m-1$ forces a singleton suffix.

Now $a'$ has a proper direct split with prefix length $i$ and suffix length $j-i\ge2$; $b$ has a proper direct split with prefix length $j-i$ and suffix length $|t|-j$. Hence $i=1$, $|t|-j=1$ and $t=1\oplus c\oplus1$ for some $c\in\mathcal T$ by restriction. Each $c$ fixes $t,i,j$, costing at most $D(A)$ more gaps.

We have proved
$$
    0\le D(A)^2-D(p)-ZF\le 3D(A)+2\eta 2^nD(A).
$$
Dividing by $U$ and using (4) gives the stated bound on $\Psi(p,n)$. Since $1-d(A)^2\le2\eta$, (3) completes (1).

For $\ell\le m/6$ the absolute errors divided by $\alpha$ are $O(m2^{-m/2+2\ell})=O(m2^{-m/6})$, proving (2) uniformly. When also $\ell\to\infty$, equation (3) gives $E-D(p)\sim\alpha U$ and $E-D(q)=o(\alpha U)$. The number of edges incident to vertices of degree at least two is at most $2[(E-D(p))+(E-D(q))]$, by summing degrees and using the absence of isolated vertices. This proves all graph claims. $\square$

## 5. Reproduction

The [diagnostic](verify.py) checks the ordered-split and graph identities, the grid decoder, the gap classification and the disjoint switches. It is not a proof of the asymptotics. Compare against [replay.txt](replay.txt) using Python 3.9+ with assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~
