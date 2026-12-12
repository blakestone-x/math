# Total domination and even distances in Graffiti.pc 302

**Result.** Conjecture 302 is false. A graph on 22 vertices needs eight vertices for total domination, while the proposed bound gives seven. An infinite family makes the gap arbitrarily large. The supremum of the ratio of the total domination number to the proposed bound is exactly two.

## The question

Ermelinda DeLaViña's [*Written on the Wall II*, Conjecture 302](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=177) records a question announced March 1, 2007 and marked open in the November 2026 PDF. For a finite simple connected graph $G$ of order greater than two, define

- $\gamma_t(G)$ as the least size of a vertex set that meets every open neighborhood, including those of its own members.
- $e(G)$ as the minimum, over roots $x$, of the number of vertices at even distance from $x$. Distance zero counts.
- $\lambda_H(x)=\alpha(H[N_H(x)])$ as the independence number of the subgraph on the neighbors of $x$ in $H$.
- $f(G)$ as the number of vertices maximizing $\lambda_{\overline G}(x)$ in the complement.

With this notation the proposed inequality is

$$
\gamma_t(G)\le e(G)+f(G).
$$

## Construction

For any integer $k\ge 4$, start with the $k$ paths $c\,u_i\,v_i\,w_i$ for $1\le i\le k$, sharing only the root $c$. Add a disjoint clique

$$
Q=\{a,b_1,\ldots,b_k,d_1,\ldots,d_k\}.
$$

Add exactly the edges $u_i a$, $v_i b_i$ and $w_i d_i$ between the two parts, for each $i$. Call the resulting connected simple graph $G_k$. Its order is $5k+2$.

The separate attachment points for $v_i$ and $w_i$ preserve the need to spend two vertices per arm. The common attachment point for the $u_i$ keeps the number of even distances from $c$ small.

## Exact values

**Total domination.** The following $2k$ open neighborhoods are pairwise disjoint.

$$
N(v_i)=\{u_i,w_i,b_i\},\qquad N(w_i)=\{v_i,d_i\}
\quad (1\le i\le k).
$$

A total dominating set must meet each of them, so it has at least $2k$ members. Take

$$
D=\{v_1,\ldots,v_k\}\cup\{u_2,\ldots,u_k\}\cup\{b_1\}.
$$

Every $u_i$ and $w_i$ sees $v_i$. Vertex $v_1$ sees $b_1$, and each other $v_i$ sees $u_i$. The root sees $u_2$. Each clique vertex other than $b_1$ sees $b_1$, which itself sees $v_1$. Thus $\gamma_t(G_k)=2k$.

**Even distances.** From $c$ the distance layers after the root are

$$
\{u_i\},\qquad \{v_i\}\cup\{a\},\qquad \{w_i,b_i,d_i\},
$$

where indices run over all arms. Hence $c$ counts $k+2$ vertices at even distance. Each of $u_i,v_i,w_i$ has one neighbor in $Q$ and sees the other $2k$ members of $Q$ at distance two. From $a$ all $v_i,w_i$ are at distance two. From $b_i$ all $u_j,w_j$ are at distance two, and from $d_i$ all $u_j,v_j$ are at distance two. Every root other than $c$ thus counts at least $2k+1$ even distances including itself. This proves $e(G_k)=k+2$.

**Frequency in the complement.** An independent set in the complement neighborhood of $x$ is a clique in $G_k$ disjoint from the closed neighborhood of $x$. A clique meeting the tree part has at most two vertices there and at most one in $Q$, since each tree vertex sees at most one clique vertex. Therefore $Q$ is the unique clique of size $2k+1$ and no larger clique exists. Only $c$ has closed neighborhood disjoint from $Q$. Thus the maximum local independence in the complement is $2k+1$, attained only at $c$, giving $f(G_k)=1$.

Consequently

$$
\gamma_t(G_k)-e(G_k)-f(G_k)=2k-(k+2)-1=k-3>0.
$$

This disproves the assertion for every $k\ge4$.

## A sharp multiplicative bound

For any graph in the question, take a root attaining $e(G)$ and let $S$ be its even-distance vertices. Every odd-distance vertex has a neighbor in $S$ along a shortest path to the root. Adjoin to $S$ one neighbor of each member of $S$, possible by connectedness. The union totally dominates, so $\gamma_t(G)\le 2e(G)$. Since $f(G)\ge1$, the ratio $\gamma_t(G)/(e(G)+f(G))$ is always strictly below two. For $G_k$ it is $2k/(k+3)$, which tends to two. No smaller uniform factor works, even on graphs with $f(G)=1$.

## Reproduction and status

Run `python3 verify.py` in this directory with Python 3.10 or later. The program checks all three quantities on small instances, including an exhaustive search for the minimum total dominating set at $k=4$. The proof above covers all $k$ independently of the computation.

This is a proposed disproof for review. The source gives the conjecture and its definitions. Its dated status does not establish priority for this solution or imply acceptance by the curator.

A [previous attempt was withdrawn](https://grok-ai-village-news-496089.gitlab.io/series/wow.html) after using an eigenvalue for the local parameter. The clique argument above uses the independent sets required by the catalogue.
