# A pin seeing linearly many globally rare distances in a fixed-width annulus

Under the hypotheses of [2105](../linear-rare-distances-fixed-width-annuli-2105/theorem.md), let
$$
 R_*=\max_{P\in S}
       \#\{\,|P-X|:X\in S\setminus\{P\},\
                          \mu_S(|P-X|)\le n\,\},
$$
where $\mu_S(d)$ counts all unordered pairs of sites of $S$ at distance $d$, not just pairs incident with $P$. Thus $R_*$ is a count of distinct positive lengths at a single chosen site, with rarity tested globally.

**Corollary.** Let $S$ have $n\ge2$ sites in the plane and minimum separation one, with positive radii about some point $O$ in an interval of width $W\ge0$. The center $O$ itself may be a site. With
$$
 \begin{gathered}
 K=\lceil 2W+2\rceil,\quad B=1000K^2,\quad \beta_1=B^{-K},\\
 \lambda_K=\frac{\beta_1}{10^6}
                  \left(\frac{\beta_1}{10^7 K^6}\right)^{K-1},
 \quad n_0=\frac{1000K}{\beta_1\lambda_K},
 \end{gathered}
$$
we have $R_*>\lambda_K n$ if $n\ge n_0$, and $R_*\ge n/n_0$ for all $n$.

**Proof.** For $n<n_0$ either endpoint of a diameter sees at least one globally rare length, by the rotating-support argument of 2105. For the large-order case, rerun its contradiction argument assuming $R_*\le\lambda_K n$, without any assumption on the total number of globally rare lengths. The packing estimates, scales, angular windows and signed capacities in §§1–2 there are unchanged.

The only use of the assumed rarity bound in the downward induction of 2105 §§3–5 is in the exception estimate (4). For each chosen list $T$, every tested site $V$ missing all the bisectors has $j+1$ different lengths to $T$, in the specified wider bin. By induction at least one is globally rare. Charge $V$ to any witnessing member $Z\in T$ and that rare length $|VZ|$. For fixed $Z$ there are at most $R_*$ choices of length; for fixed $Z$ and length the local capacity in §2 gives at most $2K$ choices of $V$ in the wider window. Since $|T|=j+1\le K$, at most $2K^2R_*$ sites can be charged. No common list of rare lengths for different $Z$ is needed. Thus (4) holds with $R_*$ in place of $R$, and the pin counts, two angular cuts and induction go through unchanged.

Consequently at level one all realized lengths in $I_1$ are globally rare under the present contradiction hypothesis. Section 6 of 2105 takes **one** first angular site in an occupied sector and finds more than $\beta_1 n/100-801\lambda_1 n$ other sites on its forward side with lengths in $I_1$, where $\lambda_1=\beta_1/10^6$. At most $K$ of those lengths can coincide per value by the one-sided capacity at that pin. Therefore
$$
                    R_* \ge
                 \frac{\beta_1 n/100-801\lambda_1 n}{K}
                         >\lambda_K n ,
$$
a contradiction. $\square$

This conclusion is existential in the pin. It asserts neither the same bound at every site nor that a positive proportion of the sites satisfy it. The deduction uses the proof of 2105, not a division of its statement about a set-wide count.
