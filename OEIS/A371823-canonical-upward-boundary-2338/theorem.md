# Canonical occurrences: the upward cube boundary is paid for by prefix ambiguity

**Scope.** This is a deterministic inequality for every finite host permutation, followed by an application to the actual greedy rows. It controls all possible one-point **additions** to almost every canonical representative simultaneously on a density-one subsequence. It does not control the reverse boundary, prove that the limiting score density is one, or resolve the two-deletion conjecture.

## Finite inequality

Let $p$ be a permutation on $m$ positions. A mask $X\subseteq [m]$ has type given by the standardized subsequence in increasing position order. Include the empty type. For each distinct type $a$ choose the lexicographically first increasing tuple of occurrence **positions**, denoted $C(a)$. Let $\mathcal R$ be the family of these masks. This choice of a representative for each pattern in a fixed word is distinct from any tie-breaking rule used to choose the word itself.

At gap $g$ ($0\le g\le m$), put $B_g(X)=|X\cap[1,g]|$. Let $A_g$ count the distinct types $a$ for which $B_g$ differs between at least two occurrences. These counts are **not** normalized. Then, for every position $z$,
$$
 \#\{X\in\mathcal R:z\notin X,\ X\cup\{z\}\notin\mathcal R\}
 \ \le\ A_{z-1}. \tag{1}
$$
In particular the total number $E_\uparrow$ of such edges, summed over all $z$, is at most $\sum_g A_g$.

**Proof.** Write $Y=X\cup\{z\}$ as an increasing tuple of length $k$, let $a$ be its type and put $C=C(a)$. Since $Y$ is not chosen, its first mismatch $r$ with $C$ has $C_r<Y_r$. Let $j$ index $z$ in $Y$.

Deleting tuple index $j$ from both $C$ and $Y$ leaves the same type: both induced patterns are obtained by deleting the entry at index $j$ in $a$ and standardizing. If $j\ne r$, the strict first mismatch survives, at $r-1$ if $j<r$ and at $r$ otherwise. This contradicts the choice of $X$ as lexicographically first. So $j=r$. If $r<k$, the two deletions agree through $r-1$; lexicographic minimality of $X$ implies $Y_{r+1}\le C_{r+1}$. With sentinel $C_{k+1}=m+1$ this yields in every case
$$
 C_r<z=Y_r<C_{r+1}.
$$
Thus $B_{z-1}(C)=r$ while $B_{z-1}(Y)=r-1$. Charge the edge to $(a,z-1)$. From that pair we know $C$ and $z$, so the disjoint intervals just displayed uniquely determine $r$. The chosen tuple for the standardized deletion of index $r$ in $a$ is $X$. This recovers the edge and proves injectivity. $\square$

## Greedy application

Start with any fixed finite nonempty seed and successively insert maxima to maximize the number of distinct pattern types. Allow arbitrary cyclic shifts throughout, or disallow them throughout, and use any maximizing ties. Apply (1) to the **actual chosen linear word** $p_m$ at each step, never to an alternative rotation. On a density-one sequence of parent indices,
$$
 2^{-m} E_\uparrow(p_m)\longrightarrow0. \tag{2}
$$
Indeed [the insertion law, §§1–2, equation (2)](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-stable-prescriptions-and-common-recut-1602/insertion-law.md)
proves $2^{-m}\sum_g A_g=o(1)$ there, using normalized counts in its notation. The only transfer is inequality (1) and summation. For the quantitative link, at a sufficiently large fixed scale $t$ the cited argument takes $W=\lceil C t\log^3 t\rceil$, for a sufficiently large absolute $C$. Once breadth exceeds $17W$, its outer-gap estimate (3), multiplicity at most $W$ in the inner sum for types ambiguous outside, and confined-type estimate bound the left side of (2) by
$$
 O\big((1+W)(m\epsilon_m+t^{-39}\log^3 t)+W^2e^{-4W}\big),
 \qquad \epsilon_m=2\max(0,d_{m+1}-d_m),
$$
where $d_m=2^{-m}|\mathcal R(p_m)|$. First take $m$ to infinity on the cited subsequence, where $m\epsilon_m\to0$ and linear breadth tends to infinity, then $t$ to infinity. The cited file has SHA-256 `463c83d149d5b71b2f8f9d1132e67c396b4adff4dfcd9fd844a392ff56b3c837`.

Since the [positive density theorem](https://github.com/blakestone-x/math/blob/af665a01c97e6e1b093da8dd421caeca35f26ec4/OEIS/A371823-positive-greedy-density-1350/theorem.md) gives $\lim d_m>0$, a **uniformly chosen distinct type**, represented by its canonical occurrence, has probability $1-o(1)$ that **every** single missing position can be added and still give a canonical occurrence. This follows because each failing representative accounts for at least one edge in (2). There is no independence assumption and no division by $m$.

## Why the orientation cannot simply be switched

Let $E_\downarrow$ count edges from a representative to a nonrepresentative obtained by deleting one entry. Canceling edges internal to $\mathcal R$ gives
$$
 E_\uparrow-E_\downarrow=\sum_{X\in\mathcal R}(m-2|X|).
$$
Reversing the host does not reverse inclusion. For $p=312$ the three counts $(\sum_g A_g,E_\uparrow,E_\downarrow)$ are $(3,3,4)$; the chosen masks in position notation are $\varnothing,1,12,23,123$. Thus a constant-one estimate with the same right side fails in the reverse direction. This example does **not** rule out an estimate with a larger constant or a different weight.

Run `python3 -I -B verify.py` with assertions enabled and compare `replay.txt`. Each line gives length, number of hosts, and an unreduced numerator and denominator attaining the largest reverse ratio $E_\downarrow/\sum_g A_g$ at that length (convention $0/1$ for length one). The computation checks the charging map and sign, not the asymptotic inputs.

[Thomas Scheuerle's A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq) is covered. The separate [A371823 conjecture](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) asks for all two-deletion patterns to be distinct for every $n>6$, equivalently linear breadth at least four by [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25). The present argument concerns a one-sided boundary for all lengths, not that conjecture. No priority, external review, or formal verification is claimed.
