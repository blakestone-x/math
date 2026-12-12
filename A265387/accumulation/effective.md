# Effective bounds for lagged ratios

**Companion to [Infinitely many ratio limits](README.md) · 12 December 2026**

For either recurrence in the main note, from arbitrary positive integer seeds, put $s_i=x_{i+1}/x_i$. Fix any integer $p\ge1$ and set

$$
S=2+16^p,\qquad
\delta=2^{-S-4},\qquad T=2/\delta.
$$

**Proposition.** Every block of $S+6+pT$ consecutive indices starting at $m\ge7$ contains an $i$ with

$$
|s_{i+p}-s_i|>\frac{\delta^2}{4p}.
$$

These constants are large in the block length and small in the separation. The point is a formula for arbitrary lags. For special lags the earlier [finite graph bounds](../phase_paths.tex) are considerably sharper.

## A finite obstruction to a return

Use $\ell_i$ for the common bit length and, in this note, use $U_i=a_i/2^{\ell_i}$ and $V_i=b_i/2^{\ell_i}$ for the actual integer sequences normalized separately at every time. By Section 1 of the main note, $\ell_i\ge i-4$ and $4V_{i+2}=U_i+2U_{i+1}$ for $i\ge7$. Write $\Delta W_i=W_{i+p}-W_i$.

Fix $n\ge S+6$. The first $S$ bits of the two rows $V_n,V_{n+1}$ cannot both agree with the respective prefixes of $V_{n+p},V_{n+p+1}$. If they did, the $p$ rows from $n$ through $n+p-1$ could be read cyclically at every depth through $S$. Their prefix carries from Section 2 of the main note would lie in $[-4,3]$ even at the wrap, by the exact normalized recurrence and the two prefix agreements. Since $\ell_n\ge S+2$, the Gray rule on all these prefixes holds without a boundary correction.

There are at most $8^p 2^p=16^p$ states of the carries and current bits. Depths $2$ through $S$ give $16^p+1$ states. Repeating the columns between equal states gives a periodic trajectory exactly as in Section 2, a contradiction.

For some $i\in\{n,n+1\}$ the two $V$ rows first differ at a digit $j\le S$. Pad both rows with zeros. The real Gray value of each differs from its corresponding $U$ by either zero or $2^{-\ell-1}$, according to its last integer bit. The difference of these corrections has absolute value at most $2^{-S-3}$. The jump estimate (3) gives

$$
|\Delta U_i|+\tfrac32|\Delta V_i|\ \ge\ \tfrac78\,2^{-S}. \tag{7}
$$

## Separating each coordinate

Set $r=S+3$ and $n=m+r$ with $m\ge7$. For either choice $W=U,V$, there must be an index $h\in[m,n+2]$ with $|\Delta W_h|>\delta$.

Indeed, if $|\Delta U_h|\le\delta$ throughout, then $|\Delta V_i|\le3\delta/4$ for both $i=n,n+1$ by the recurrence, contradicting (7). If $|\Delta V_h|\le\delta$ throughout, iterate

$$
\Delta U_i=2\Delta V_{i+1}-\tfrac12\Delta U_{i-1}
$$

back $r$ times for $i=n,n+1$. Since $|\Delta U_{i-r}|\le1$, this gives $|\Delta U_i|\le4\delta+2^{-r}=6\delta$, again contradicting (7).

## Passing to ratios

Choose $h$ as above for the desired sequence. Let $d_j=\log W_{j+p}-\log W_j$. Since $1/2\le W_j\le1$, $|d_h|>\delta$. Also $s_j=2W_{j+1}/W_j\ge1$, so

$$
|d_{j+1}-d_j|=|\log s_{j+p}-\log s_j|\le |s_{j+p}-s_j|.
$$

If all the lagged ratio differences for $h\le j<h+pT$ had absolute value at most $\delta^2/(4p)$, each $d_{h+tp}$ for $0\le t<T$ would differ from $d_h$ by at most $\delta/2$. They would all have the same sign and absolute value greater than $\delta/2$. Their sum would have absolute value greater than $T\delta/2=1$, although it telescopes to $\log W_{h+pT}-\log W_h$ of absolute value at most $\log2$. This proves the proposition.

## A terminating search for the general block statement

For any requested $K$, the following finite searches at increasing depths also give an algorithm for finding witnesses $N,L,\varepsilon$ to the main theorem. This is a computability observation with no reasonable running-time bound.

At depth $t=2,3,\ldots$, enumerate all arrays of $2t+2$ rows of $t$ bits each starting with $10$. Form the Gray prefixes and discard an array if any carry $4F_{i+2}(t)-E_i(t)-2E_{i+1}(t)$ lies outside $[-4,3]$ for three consecutive rows. For either coordinate let $x,y$ be two successive prefix integers. Use the closed ratio enclosure

$$
[2y/(x+1),\ 2(y+1)/x].
$$

Stop if, in every remaining array, each coordinate has $K$ of its ratio intervals at pairwise distances at least $2^{-t}$. The choices of intervals may differ between the coordinates. This certifies $N=t+5$, $L=2t+1$ and $\varepsilon=2^{-t}$, since every actual array from that starting index has at least $t$ bits per row and meets the carry constraints.

If the search never stopped, choose failing arrays with $t$ tending to infinity and the same failing coordinate. Center the arrays at row $t$ with rows numbered from zero, pad digits on the right by zeros, and extract a coordinatewise limit as in Section 1. The carry bound divided by $2^t$ tends to zero, so the limiting rows satisfy the exact recurrence at every fixed offset. The enclosures at fixed offsets shrink to their limiting ratios. Section 5 supplies $K$ distinct ratios at fixed offsets, forcing the failing arrays to pass for those offsets at large $t$. This contradiction proves termination. The argument uses the full infinitude proof. Lag separation alone would still allow a nonperiodic sequence on a finite alphabet.
