# An elementary asymmetric pair of examples

This separate example concerns the projections of the two slot ranks, not the sharp extremal construction in [theorem.md](theorem.md). It rules out charging the total number of first-rank choices solely to the value-order cost, or vice versa. The stronger combined-cost obstruction is in [high-breadth.md](high-breadth.md).

Let $q,r\ge1$ and $m=2q+2r+1$. Set
$$
 E_i=2i,\quad O_i=2i-1\ (1\le i\le q),\qquad
 L_j=2q+j,\quad H_j=2q+r+1+j\ (1\le j\le r),\qquad
 z=2q+r+1 .
$$
The host in position order is
$$
 E_1\cdots E_q,\ z,\ O_1\cdots O_q,\ H_1,L_1,\ldots,H_r,L_r .
$$
We study masks of type $a$, the increasing pattern of length $q+r$. For any such mask $Y$, a pivot site $w\notin Y$ gives a unique mask $Y+w$ (the only occurrence of its standardized type). Its two slot ranks are the numbers of elements of $Y$ before $w$ in position and value order, respectively. Let $P_Y,Q_Y$ be the projections of its pivot rank pairs onto their first and second coordinates, taking the empty sets if no such pivot exists. Put $v(a)=\sum_h(|V_h(a)|-1)$ where $V_h(a)$ consists of the counts of selected labels $\le h$ across all masks of type $a$. Define $p(a)$ similarly for positions.

**Base fiber.** Without $z$, a mask can use at most one of $E_i,O_i$ at each $i$ (these form an inversion), and likewise one of $H_j,L_j$ at each $j$. To reach $q+r$ it must use exactly one at every pair. The assembled sequence is increasing precisely for the masks
$$
 Y_{t,u}=\{E_i:i\le t\}\cup\{O_i:i>t\}
 \cup\{L_j:j\le u\}\cup\{H_j:j>u\},
 \qquad 0\le t\le q,\ 0\le u\le r:
$$
an earlier index choosing an odd followed by a later choosing an even would invert the values in position order, and a high followed by a low is likewise impossible. With $z$, neither an odd nor a low label can be used. The masks are therefore obtained from the increasing sequence $E_1,\ldots,E_q,z,H_1,\ldots,H_r$ by dropping any one element other than $z$. Dropping $z$ would repeat the already included $Y_{q,0}$. Thus the total is $(q+1)(r+1)+q+r$.

**A rectangle of private pairs.** Every $Y_{t,u}$ with $t<q$, $u>0$ has pivot $z$ with ranks $(t,q+u)$. To see this, a second occurrence of the enlarged type would, after erasing its element in position $t+1$, leave a base mask whose erased element has these same ranks. If the base avoids $z$ and one inserts any even or odd, its value rank is at most $q$; if one inserts a high or low, its position rank is at least $q$. Insertion of $z$ determines $t,u$ and thus the mask. If the base contains $z$, a missing even has value rank at most $q$; an odd, high or low lies after the selected evens and $z$, at least $q$ sites. No second occurrence is possible. Consequently $\sum_Y |P_Y|,\sum_Y |Q_Y|\ge qr$.

**Rank costs.** At $h=2i$ the avoiding bases give count $i$ and the containing bases give $i$ or $i-1$. At $h=2i-1$ the avoiding counts are $i-1,i$ and the containing counts are $i-1$ and, when $i\ge2$, $i-2$. This contributes $3q-1$ in total. At $h=L_j$, the avoiding counts are $q+\min(j,u)$, the containing counts $q-1,q$, giving excess $j+1$. At $h=z+i$ ($0\le i\le r$) the avoiding counts are $q+\max(i,u)$; the containing counts equal $q+i$ or $q+i+1$ (the latter possible only when $i<r$), giving excess $r-i$. Hence
$$
 v(a)=3q+r^2+2r-1,\qquad
 p(a)=3r+q^2+2q-1.
$$
The second equality follows by inverting the host and reversing both orders, which swaps $q,r$ while exchanging the two rank costs and retaining the increasing base. Indeed the low and high indices in the final alternating block become the initial even run and the following odd run; the two original runs become the final alternating block, and $z$ takes the new intervening position.

Taking $q=r^3$ gives $\sum_Y|P_Y|/v(a)\to\infty$, and swapping $q,r$ does the same to $\sum_Y|Q_Y|/p(a)$. For instance $q=60,r=12$ already gives $720>2(347)$. The rectangle alone does not show a failure for the combined cost: $qr\le(p(a)+v(a))/2$.
