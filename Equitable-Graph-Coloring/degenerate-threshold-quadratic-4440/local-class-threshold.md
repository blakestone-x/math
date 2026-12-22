# Exact local independent-class threshold

## Sharp threshold for the individual independent-class obstruction

The counterexample coefficient B=(d+1)(d+2)/2 also has an exact extremal interpretation. Every d-degenerate n-vertex graph, for any chosen set T of d largest-degree vertices and every c∉T, satisfies α_c≥floor(n/B). Thus B is the least universal threshold for the local requirement that every vertex outside the prescribed top d have some independent class of the required minimum size. This does not ensure classes can be chosen simultaneously.

Proof. Assume n≥d+1, since otherwise there is no such c. Let h=|T∩N(c)|, Q=N(c)∖T with size q, and R=V(G)∖(T∪N[c]) with size r. Then n=d+1+q+r. At most d vertices of Q are adjacent to every member of T (otherwise T∪{c} and d+1 such vertices form a forbidden K_{d+1,d+1}). Others have at most d−1 neighbours in T. Write e(T,R) for crossing edges and e(T), e(R) for induced edges. Since every member of T has degree at least d(c)=q+h,
d(q+h)≤Σ_{v∈T}d_G(v)≤2e(T)+h+(d−1)q+d+e(T,R).
Thus q≤2e(T)+d−(d−1)h+e(T,R).

The induced graph on T∪R is d-degenerate, and therefore has at most d(d+r)−d(d+1)/2=dr+d(d−1)/2 edges. This standard bound holds also at r=0 (complete graph cap). Hence
e(T,R)≤dr+d(d−1)/2−e(T)−e(R).
Substitute and use e(T)≤d(d−1)/2 and h≥0 to find
n≤(d+1)r−e(R)+d²+d+1.
If α_c=1, c is universal and the d vertices of T are equally universal. Their clique together with c would contain K_{d+2} if any other vertex existed, so n=d+1; the claim is immediate. Otherwise put k=α_c−1≥1. The set R consists of non-neighbours of c, so α(R)≤k. (d+1)-colourability gives r≤(d+1)k. By Turán's theorem on the complement of the induced R graph, e(R)≥r²/(2k)−r/2. Consequently
(d+1)r−e(R) ≤ (d+3/2)r−r²/(2k) ≤ [(d+1)(d+2)/2]k = Bk;
the quadratic is increasing up to r=(d+1)k on this interval. Since d²+d+1<2B, we obtain n<B(k+2), so floor(n/B)≤k+1=α_c. This is the required inequality. The [lower construction](theorem.md) gives failure at s=B−1, establishing exactness of this local threshold. QED.

Root independent audit passed exact incidence, complement Turán and boundary cases. This is a local necessary condition, not an equitable coloring proof.
