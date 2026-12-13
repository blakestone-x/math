# What the next greedy insertions force at the current cut

## 1. A finite lookahead

From a fixed nonempty permutation seed, insert successive maxima and allow arbitrary cyclic shifts, maximizing the number $D$ of distinct standardized subsequence types at every step. Include the empty type. Any maximizing ties are allowed. Write $p_n$ for the actual linear row, $d(p)=2^{-|p|}D(p)$, $d_n=d(p_n)$. Positions start at 1, and a gap is indexed by the number of preceding positions. When $n$ is newly inserted let
$$
   \beta_n=\min_{v<n}\big(n-v+
       \operatorname{dist}^{\circ}_n(\mathrm{pos}_n(n),\mathrm{pos}_n(v))\big),
   \qquad
   \operatorname{dist}^{\circ}_n(a,b)=\min(|a-b|,n-|a-b|).
$$
The birth number $\beta_n$ sees close pairs even across the chosen seam.

For a linear word $P$ of size $m$, set $U=2^m$, write $\mathcal T(P)$ for its type set and $a(X)$ for the type of a mask $X$ of labels, read in position order. For a gap $g$ let $B_g(X)$ count selected positions before that gap. Write $a+r$ for the pattern obtained by inserting a maximum after $r$ letters of $a$. For $a\in\mathcal T(P)$ put
$$
 R_g(a)=\{B_g(X):a(X)=a\},\quad S_a=\{r:a+r\in\mathcal T(P)\},
 \quad n_a=|S_a|,\quad e_g(a)=|R_g(a)\setminus S_a|.
$$
Define the normalized rank excess and old conflicts by
$$
 \Psi(P,g)=U^{-1}\sum_a(|R_g(a)|-1),\quad
 \psi(P)=\max_g\Psi(P,g),\quad
 \Omega(P,g)=U^{-1}\sum_a|R_g(a)\cap S_a|.
$$
All type sums use the indicated word. Counts of types below are existential: a type with at least one required realization is counted once, independently of its number of masks. Let $c_x$ be the gap immediately before an existing label $x$. Let $b_P(g)$ be the minimum, over old labels, of **linear** position distance plus value distance from the new maximum in the unrotated insertion at $g$.

**Theorem.** There is an absolute constant $C$ such that on each path the following holds for every sufficiently large integer $j$ and all sufficiently late starting rows $s$ at this fixed $j$. Suppose
$$
              \beta_{s+i}>Cj^2\qquad(1\le i\le10j).               \tag{1}
$$
Then for $P=p_s$:

* The normalized rank excess satisfies
$$
                   \psi(P)\ll j^6\,2^{-j}.                       \tag{2}
$$
* At the two gaps just before the highest labels one has
$$
 \left|\Omega(P,c_s)-\tfrac12 d_s\right|
 +\left|\Omega(P,c_{s-1})-\tfrac14 d_s\right|
                        \ll j^6\,2^{-j}.                        \tag{3}
$$
* Across **every** gap of the current word one has the weaker but uniform bound
$$
              \sup_g|\Omega(P,g)-d_s2^{1-b_P(g)}|
                          \ll 2^{-\lfloor j/16\rfloor}.          \tag{4}
$$
The score of any unrotated insertion, divided by $2^{s+1}$, is therefore $d_s(1-2^{-b_P(g)})+O(2^{-\lfloor j/16\rfloor})$ uniformly in $g$.

The bounds use absolute implied constants; the lower threshold for $j$ may depend on the path's limiting density, and the starting threshold for $s$ may depend on the path and $j$. In particular on any subsequence where $\beta_{s+i}\to\infty$ for **each fixed positive** $i$, the errors in (2)–(4) all tend to zero. The hypothesis makes no demand on the birth into the current row, the preceding rows, the lengths of any rotations or the spacing of old labels at the outset. Nothing here establishes (1) at every late $s$ or resolves [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) for the [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq) rule.

### Strategy

Track the given cut **forward**, retaining the actual circular placements but not the intervening rotations. Far births keep this tracking competitive, so bit disagreements cannot vanish quickly. After the newest bands change, the same old site cannot stay near both bands. This deals with ambiguity counted by types but does not yet control a small family carrying many ranks. To handle it, mark an old maximum, follow the corresponding types forward, and erase the same label again. The resulting rank count is bounded by old extensions in the tracked history, most of which must have been born recently. Equations (2) and (3) require no spatial blocker asymptotics; the all-gap assertion (4) is proved separately. Direct inputs are pinned in [dependencies.md](dependencies.md).

## 2. The comparison on a tracked word

If $P$ is any rotation of $p_m$ beyond the seed, let
$$
 \eta=d_m-d(P)\ge0,\quad
 \epsilon_m=2(d_{m+1}-d_m)_+,\quad
 \sigma=2(d_{m+1}-d(P))_+\le \epsilon_m+2\eta .
$$
Every rotation of $p_m$ was a legal competitor when it was chosen. Also an unrotated insertion into $P$ is admissible from $p_m$: use the corresponding circular gap and rotate to the required seam. At the seam itself either end can be realized. Erasing the newly inserted maximum identifies fresh types uniquely by their bases and slots, so the unrotated score is
$$
          D(P)+\sum_a e_g(a)=2D(P)+U(\Psi(P,g)-\Omega(P,g)).
$$
Consequently
$$
                         \sum_a(e_g(a)-1)\le \sigma U           \tag{5}
$$
for every gap. By [1346, §§2–3] and [1350], $\epsilon_m\to0$ and $d_m\to d_\infty>0$.

Here are the precise row-local estimates we use from [2361, §2]. For every sufficiently large integer parameter $B$, put
$$
 T=2^{80} B^3,\quad b_B=\lceil B+128\log_2 T\rceil,\quad
 R_B=10\left\lceil20\sqrt{4096 b_B T}\right\rceil.
$$
Call a gap safe at parameter $B$ if it is at least $R_B$ gaps from the gaps preceding all top $b_B$ labels in the given linear orientation. There is an absolute $A\ge2$ such that, for large $B$ and sufficiently large $m$ at this $B$,
$$
 b_B\le2B,\quad R_B\le AB^2,\quad
 \#\{\text{unsafe gaps}\}\le AB^3 .
$$
At a safe gap set $A_g=U^{-1}\#\{a:|R_g(a)|\ge2\}$ and $Z_g=U^{-1}\#\{a:e_g(a)=0\}$. Enlarging $A$ once, one has
$$
 A_g+Z_g+U^{-1}\sum_a(e_g(a)-1)_+
                       \le A(\sigma+2^{-B}).                    \tag{6}
$$
To detail the use on a rotation: substitute (5) for [2361, (2)] and $\sigma$ for its outgoing error. Its row-local proof uses this comparison and fair-mask estimates, not optimality of this orientation. Use $t=T$ and take $m$ large enough for its length-$4096T$ windows. Its (3) bounds the fraction of types having $n_a\ge2T$ by $O(\sigma+2^{-B})$, and its (5) bounds the discarded irregular fraction by $O(2^{-B})$. At a safe gap its (4) bounds $A_g$. In the proof there a regular low-count type with an old conflict at that gap raises its scattered safe mean to at least $11/7$, all other regular low-count types having baseline one. Averaging (5) over that set of safe gaps therefore bounds this conflict fraction by $7/4$ times the sum of $\sigma$ and the two discarded fractions. Indeed a type with zero fresh count has an old conflict, since its rank set is nonempty. This gives $Z_g$, and the positive excess is at most $\sigma+Z_g$ by (5). These are the local estimates before any good-row rate is substituted in [2361].

### Parameters and the full window

Choose an integer $K\ge 12+10\log_2(2A+2)$ and take
$$
                    C=100(A+1)(K+1)^2 .
$$
Fix $j$ sufficiently large and take $s$ beyond the seed, large enough for (6) at parameters $j,2j,4j,Kj$ at every row in the window, large compared to $Kj$, and so late that
$$
                  \epsilon_{s+i}\le 2^{-Kj}\quad(0\le i\le10j).
$$
This last bound follows eventually at fixed $j$ by convergence, not by assuming a global rate. Write $P_0=p_s$. For $1\le i\le10j$ obtain $P_i$ by inserting $s+i$ in the same circular gap as on the actual path, but **do not rotate**. Append if the gap is the tracked seam. Each $P_i$ is a rotation of $p_{s+i}$. Let $h_i$ be the insertion gap of $P_{i-1}$, $U_i=2^{s+i}$, and use $\eta_i,\sigma_i$ for the errors of $P_i$.

Under (1) each $h_i$ is safe at $Kj$. Otherwise the birth number would be at most $2Kj+R_{Kj}+1\le Cj^2$, using circular distance at most the linear distance after insertion. By the unrotated lower bound $D(P_i)\ge2D(P_{i-1})-U_{i-1}Z_{h_i}$,
$$
 0\le\eta_i\le\tfrac12(\sigma_{i-1}+Z_{h_i})
              \le(A+1)(\eta_{i-1}+2^{-Kj}).
$$
Starting at zero this gives $\eta_i\le(2A+2)^i2^{-Kj}\le2^{-12j}$ for the entire window. Thus $\sigma_i\le3\cdot2^{-12j}$ there, and at each $h_i$ the left side of (6) is at most
$$
                           q_*=4A\,2^{-12j}.                     \tag{7}
$$

## 3. Membership disagreement persists forward

Write $G_i(x)$ for the fraction, with denominator $U_i$, of types in $P_i$ having two witnesses that disagree on membership of label $x$. If $x$ is old at step $i$,
$$
                          G_i(x)\ge G_{i-1}(x)-q_* .             \tag{8}
$$
Indeed every disagreeing type still occurs with the same disagreement by omission of the new label. Except on at most $q_*U_{i-1}$ types, every witness of that type has the same rank at the insertion gap, and that rank gives a fresh extension by (6)–(7). Adding the maximum to both witnesses now gives another disagreeing type. These extensions are distinct from all the old types and from one another by maximum erasure. Dividing the count by $2U_{i-1}$ proves (8).

Set $b=b_{4j}\le8j$. If both gaps incident to $x$ are safe at parameter $4j$ in row $P_i$, then $G_i(x)\le 2A(\sigma_i+2^{-4j})$, since disagreement at a position requires ambiguous prefix count at one of the two gaps. We claim
$$
              \max_x G_i(x)\le C_1 2^{-4j}\quad(0\le i\le2j)     \tag{9}
$$
for an absolute $C_1$. In fact for any such $i,x$, either the two gaps are safe there or both are safe at $i+b$. Otherwise at each time there is a witness in the corresponding top $b$ labels within circular position distance $R_{4j}+1$ of $x$. The bands are disjoint; the later witness was born after $i$ and by $i+b\le10j$. Each insertion can increase an old circular distance by at most one and never decreases it, since one edge is subdivided. At time $i+b$ the two witnesses are within circular distance $2(R_{4j}+1)+b$, and their labels differ by at most $2b$. The later witness therefore had birth number at most $2(R_{4j}+1)+3b\le Cj^2$. This is impossible, proving the claim by (8) backward from $i+b$ if necessary, since $bq_*=o(2^{-4j})$.

For $1\le i\le2j$ the insertion gap itself has small **total** rank excess:
$$
                 \Psi(P_{i-1},h_i)
       =2(d(P_i)-d(P_{i-1}))+2G_i(s+i)
       \le C_2 2^{-4j}.                                         \tag{10}
$$
The types realized both with and without the new label are precisely the old conflicts at $h_i$ in the preceding word, so their number is $U_iG_i(s+i)$. This proves the identity by the exact score formula. Use (9) and $2(d(P_i)-d(P_{i-1}))\le\sigma_{i-1}$ for the bound. Merely knowing the ambiguous **type fraction** at $h_i$ would not imply (10).

## 4. A high label recovers the missing ranks

Put $q=2^{-j}$ and $t=2j$. For every family $\mathcal A\subseteq\mathcal T(P_0)$ with $|\mathcal A|\le qU_0$ we will prove
$$
                U_0^{-1}\sum_{a\in\mathcal A}n_a(P_0)
                                \ll j^3 q .                     \tag{11}
$$
Choose one mask for each of the indicated old extension types $a+r$. These masks are distinct by erasure. At most $qU_0$ miss all top $j$ labels. Fix one of the top $j$ labels $x$ and retain just the chosen masks with **selected maximum exactly $x$**. Let $F_x$ be their number.

For $0\le i\le t$ use two families in $P_i$:

* $\mathcal B_i$ consists of the types of masks formed from those $F_x$ masks by adding any subset of the first $i$ inserted labels.
* $\mathcal A_i$ consists of the types formed from **all** original masks of types in $\mathcal A$, likewise adding any subset of the first $i$ inserted labels. In particular $\mathcal A_0=\mathcal A$.

Every mask in the construction of $\mathcal B_i$ becomes a mask in the construction of $\mathcal A_i$ upon erasing $x$. The two families have opposite bounds:
$$
  |\mathcal B_t|/U_t\ge F_x/U_0-tq_*,
  \qquad |\mathcal A_t|/U_t\le q+C_2 t2^{-4j}\le 2q.            \tag{12}
$$
For the first, in each step every current type in $\mathcal B_{i-1}$ stays, and all but $q_*U_{i-1}$ also give distinct fresh extensions by adding the maximum to a witness **in the construction**, exactly as in (8). For the second, each base in $\mathcal A_{i-1}$ gives at most one omitted output plus its number of possible insertion ranks. Thus $|\mathcal A_i|\le 2|\mathcal A_{i-1}|+U_{i-1}\Psi(P_{i-1},h_i)$, so use (10). Both estimates count distinct types, not masks.

Let $z$ be the gap before $x$ in $P_t$. For a mask in $\mathcal B_t$ erase $x$ and retain the type $a$ and prefix count at $z$ of the erased mask. These data and the number $\ell\in[0,t]$ of selected later labels determine the unerased type: insert at that slot a letter having exactly $\ell$ larger letters. This works because $x$ was the largest selected **original** label, though it need not be largest in $P_t$. Hence
$$
                 |\mathcal B_t|\le (t+1)
                         \sum_{a\in\mathcal A_t}|R_z^{P_t}(a)|. \tag{13}
$$

We bound the sum on the right. The gap $z$ is safe at parameter $j$: all top $b_j\le 2j$ labels in $P_t$ were inserted during these $t$ steps. If one were within $R_j$ of $x$ in position, its birth number would have been at most $R_j+3j\le Cj^2$ by the same distance monotonicity and the bound on the difference in labels. Thus (6) gives
$$
 \sum_{a\in\mathcal A_t}|R_z^{P_t}(a)|
 \le |\mathcal A_t|+O(q U_t)+\sum_{a\in\mathcal A_t}n_a(P_t).    \tag{14}
$$

To estimate the last term, extend $n_a$ and $e_g(a)$ by zero when the base is absent. In a step **without rotation**,
$$
         n_a(P_i)= n_a(P_{i-1})+e_{h_i}^{P_{i-1}}(a).             \tag{15}
$$
Old extension types stay and the new ones are exactly the fresh ranks. A previously absent base cannot acquire an extension in this step: an occurrence omitting the new maximum was already old, and one selecting it leaves the base in $P_{i-1}$ on erasure. For the fixed final family $\mathcal A_t$, at any prior step its fresh count is at most $|\mathcal A_t|+q_*U_{i-1}$ by (7), including the absent bases. Also $\sum_a n_a(P_0)=D(P_0)-1\le U_0$ by erasing the largest letter. Therefore
$$
        U_t^{-1}\sum_{a\in\mathcal A_t} n_a(P_t)
           \le 2^{-t}+t|\mathcal A_t|/U_t+q_*\sum_{i=1}^t 2^{i-1-t}
           \le 2^{-t}+2tq+q_* .                                 \tag{16}
$$
There is no replacement of the actual orientations by a chain of freshly optimized words in (15).

Combining (12)–(16) gives $F_x/U_0\ll (t+1)^2 q$. Sum over the $j$ possible $x$, and add back the masks missing the band. This proves (11).

## 5. Rank excess in the starting row

For each gap $g$ of $P=P_0$ move left to the nearest safe gap $z$ at parameter $2j$, allowing $0$ whether safe or not. At most $A(2j)^3$ positions intervene. Call a type ambiguous at $g$ when $|R_g(a)|\ge2$. This needs ambiguity at $z$ or a membership disagreement at one of those intervening positions. By (6) and (9) the family $\mathcal A$ of these types satisfies
$$
       |\mathcal A|/U_0\le A(\sigma_0+2^{-2j})
                    +A(2j)^3 C_1 2^{-4j}\le q .
$$
Gap zero has no ambiguity. At a safe $z$ use (6) and (11) to bound
$$
 \sum_{a\in\mathcal A}|R_z(a)|
       \le |\mathcal A|+A(\sigma_0+2^{-2j})U_0
                         +\sum_{a\in\mathcal A} n_a(P_0)
       \ll j^3 q U_0 .
$$
If $z=0$, every type has just one rank and this bound is immediate. Now $|R_g(a)|\le(1+A(2j)^3)|R_z(a)|$ since the increment counts selected intervening positions. Only $\mathcal A$ contributes to $\Psi(P,g)$. This proves (2) uniformly.

## 6. The first two incident gaps without a separation assumption

This section uses just a finite word $P$ of size $s\ge2$, $U=2^s$ and $\psi=\psi(P)$. Deleting a specified subset of labels cannot increase the **unnormalized** total rank excess at any projected gap compared with a lift of that gap to $P$: each mask in the smaller word is still a mask in $P$ with the same rank at the lift. Put $D^{(i)}=D(P\!\restriction [s-i])$, keeping the cut. In passing from the restriction with one more top label removed to the next larger word, the selected branch has size between $D^{(i+1)}$ and $D^{(i+1)}+U\psi$ by maximum erasure. Its intersection with the omitted branch has size at most $2U\psi$, since membership disagreement requires ambiguity at an incident gap in that word. Hence
$$
       |D^{(i)}-2D^{(i+1)}|\le2U\psi,\qquad
       |D^{(i)}-2^{-i}D(P)|\le 2U\psi.                          \tag{17}
$$
The second inequality follows by iteration.

A mask is blocked at $g$ if an old label $v$ exceeds every value of the mask and there are no selected positions strictly between $v$ and the inserted maximum. This is the simple overlap of [1613, §4]: adding $v$ to that mask already realizes the proposed extension. Let $B(g)$ count distinct types with such a witness. Then
$$
                    0\le U\Omega(P,g)-B(g)\le2U\psi.            \tag{18}
$$
Indeed, if an unambiguous type has an old conflict at its unique rank $r$, erase the maximum $v$ of an old realization of that extension. The remaining mask has rank $r$ at $c_v$ and also at $g$ by uniqueness. It omits $v$, so there is no selected position between $v$ and the inserted letter. The ambiguous types cost at most $\sum_{|R_g(a)|\ge2}|R_g(a)|\le2U\psi$.

At $c_s$ a blocked mask necessarily omits $s$, and every mask omitting $s$ works. Thus $B(c_s)=D^{(1)}$. At $c_{s-1}$ every mask omitting $s,s-1$ works using blocker $s-1$. A further blocked type not so obtained must have a witness selecting $s-1$ and omitting $s$, with blocker $s$. Since no selected position intervenes and the gap is immediately before $s-1$, there is no selected position strictly between the two old labels either. Exchanging $s-1$ for $s$ preserves the pattern, giving membership disagreement at $s$. Hence
$$
                 D^{(2)}\le B(c_{s-1})\le D^{(2)}+2U\psi.
$$
Together (17)–(18) bound the sum in (3) by $10\psi$. This proves (3) from (2), even when the position of the highest label might change which old label is nearest to the proposed insertion.

## 7. The spatial envelope

Return to $P=p_s$ under (1) and keep $\psi=\psi(P)$. We need quantitative counts of distinct types satisfying prescribed bits near high labels. Use $k=2j$. Call a gap local if within $k$ gap steps of $c_v$ for some top-$k$ label $v$, and a site local if its following gap is local.

For any family $\mathcal A$ of types and gaps $g,w$ with $g$ local, the number of different records
$$
                    (a(X),B_g(X),B_w(X)),\quad a(X)\in\mathcal A
$$
is at most $O(k^4)(|\mathcal A|+U\psi)$. Indeed add the witnessing high label $v$ if absent. The resulting type lies in a family of size at most
$$
          |\mathcal A|+k(2k+1)\sum_{a\in\mathcal A}|R_g(a)|
              \le |\mathcal A|+k(2k+1)(|\mathcal A|+U\psi)
$$
since $v$ has one of the top $k$ selected ranks by value and its slot differs from $B_g(X)$ by at most $k$. The number of records of the resulting type with the prefix count at $w$ costs at most this bound plus $U\psi$. To recover the original triple further specify the selected value rank of $v$, whether it was added and $B_g(X)-B_{c_v}(X)$. There are at most $2k(2k+1)$ such choices. The position of $v$ in the new type gives $B_{c_v}(X)$, the addition flag gives the correction at $w$, and one erases $v$ if added. This proves the record bound.

### Counting local prescriptions

For any consistent prescription on $f$ distinct local sites, the number of types admitting such a mask is
$$
              2^{-f}D(P)+O\big((j^6\psi+2^{-j})U\big).           \tag{19}
$$
The constant is independent of $f$. To see this, keep any preceding prescriptions, let $N$ be their count of types, and let $N_0,N_1$ be the counts after specifying one more local site $z$. Then $0\le N_0+N_1-N\le2U\psi$ by membership disagreement. Adding $z$ to one witness per type in the zero class gives $N_0\le N_1+U\psi$: the output type and prefix count through $z$ recover the input by deleting that selected letter.

Conversely omit $z$ from one mask per type in the one class. To recover the input type use the resulting type, the prefix count through $z$ and the number of selected values below the omitted label. Take the $j$ values immediately below it as proxies, or all smaller values if fewer. When the list has size $j$, discard inputs selecting none, at cost at most $2^{-j}U$. Every retained output mask has either a largest selected proxy or, on a short list with none, a zero lower count. In the former case that proxy's selected value rank equals the desired count. It is the entry of the output type at the prefix count through the proxy.

Except for a family of $O(j\psi U)$ output types, all counts through the proxies and $z$ are unique, as are the proxy membership bits. This follows by a union bound on the corresponding rank and membership disagreements. Thus each nonexceptional output type gives at most one retained input type. Over the exceptional family use the two-rank record bound with the following gaps of $z$ and the largest selected proxy, summing over at most $j$ choices of proxy. If none is selected in a short list just use the single rank through $z$. The resulting total is $O(j^6\psi U)$. This proves $N_1\le N_0+O((j^6\psi+2^{-j})U)$. Hence either bit gives $N/2$ to within that error. The errors in successive prescriptions sum with geometric weights $1,1/2,1/4,\ldots$, proving (19).

### Separation and counting blockers

Put $r=\lfloor j/16\rfloor$. The top $r$ labels must be pairwise more than $2r$ apart in linear position. Otherwise select one of a close pair, omit the other and omit everything strictly between them in either order. At most $3r+2$ local sites are prescribed. By (19) and (2) there are at least
$$
                   2^{-3r-2}D(P)-O(j^{12}2^{-j}U)
$$
types admitting such a witness. Switching the label choice preserves the type and changes that bit. This contradicts the membership bound $2U\psi$ for all sufficiently large $j$, using $d_s\ge d_\infty/2>0$ for large $s$.

At any gap restrict the blockers in (18) to the top $r$ labels within position distance $r$ of the proposed new maximum. Discarded witnesses cost at most $3\cdot 2^{-r}U$: a lower blocker requires omission of the top $r$ labels, and one farther in position requires omission of the nearest $r$ old positions on one side of the new maximum. A side too short has no such blocker.

At most one restricted candidate remains by the separation just proved. If present, denote its position-plus-value distance from the new maximum by $b'$. No higher label is interposed since it too would be a candidate. Thus the required omissions are $b'-1$ distinct local sites: all labels at or above the candidate and separately the old positions strictly between it and the new letter. By (19) the count is $2^{1-b'}D(P)+O(j^{12}2^{-j}U)$. If $b_P(g)\le r$ a minimizer is restricted, so $b'=b_P(g)$. Otherwise $2^{1-b_P(g)}\le2^{-r}$ and the restricted count, even if a candidate exists, is at most $2^{-r}D(P)+O(j^{12}2^{-j}U)$. This and (18) prove (4). The score assertion follows by the identity preceding (5). $\square$

## 8. Reproduction

The [integer checks](verify.py) verify finite identities, witness injections and inequalities; they do not test an infinite history or replace the proof. They include all unrotated two-insertion histories from words of sizes one through five, disjoint-band comparisons on all seven-letter words, and the two-rank code on all words through size five. Neither maximizing nor any asymptotic rank estimate is assumed by these checks. Compare with [replay.txt](replay.txt) using Python 3.9+ and assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

No claim of historical priority, external review or an explicit cutoff for the OEIS question is made.
