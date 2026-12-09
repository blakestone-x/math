# Finite phase reduction for the C9 deficit multiplicities (4,3,1,1)

**Proposition.** The diameter-nine-cycle supports determining at most eight distances and with exactly four distinct turn deficits of multiplicities $(4,3,1,1)$ lie in a finite set up to similarity. After normalization and rotation their coordinates are algebraic. This applies to the nine core points themselves, without any assumption on ambient size or maximum diameter degree. It is a finite reduction, not an exclusion of those finite possibilities.

The two-block norm method and irreducible-curve calculations generalize the earlier [five-two packet](../c9-four-deficit-five-two-finite/README.md), but there is a new vertical factor whose admissible repeated phase must be considered.

## Two-block chart

Normalize the diameter to one. As in the [odd-trunk angle reduction](../diameter-odd-trunk-two-deficits.md), the nine positive deficits are individually less than $\pi/3$ and sum to $\pi$. Across a deficit $a$ the next unit direction is the previous one multiplied by $-\exp(-ia)$. Write $A$ for the fourfold deficit and $B$ for the threefold deficit; thus $0<A<\pi/4$ and $0<B<\pi/3$. Their steps are $u=-\exp(-iA)$ and $v=-\exp(-iB)$.

The two singleton turns separate the directions into two blocks whose internal words $x,y$ contain only $A,B$. Start at the shorter block, with at most three internal letters, and identify simultaneous reversal of the two words (reflection and rotation). There are 76 binary block charts. For a word, collect all prefix monomials in its step variables, including the empty prefix. Let $S,T$ be the respective sums for the blocks, and $a,b$ their last monomials. The shorter block contains at most four unit edges and has nonzero displacement: a zero sum of two or four unit vectors requires antipodal directions, whereas a zero sum of three requires an equilateral triple. No two proper diameter-star directions are parallel, because the sum of deficits on any nonempty proper turn path is strictly between zero and $\pi$. An equilateral triple of three consecutive directions would require an adjacent turn of magnitude $2\pi/3$, also excluded by the open physical range. A one-edge block is nonzero as well. Hence $T$ is nonzero in a physical cycle, by closure.

Taking the initial direction to be 1, the second block starts at $p=-S/T$. For a Laurent polynomial $L$, put $L^*=L(1/u,1/v)$. The closure equation in the two phases is $SS^*-TT^*=0$, a Laurent polynomial equation which is not identically zero because its value at $(1,1)$ is the difference of two unequal squared edge counts. The singleton steps are $p/a$ and $1/(pb)$, and all nine positions are partial sums of the corresponding ordered edge vectors. The original denominators in these rational expressions and their conjugates only involve monomials and the physical nonzero block sums.

## Exceptional vertical and horizontal factors

Four of the five vertical factors are $u^2+u+1$, whose roots have no physical $0<A<\pi/4$. The fifth is $\Phi_5(u)=u^4+u^3+u^2+u+1$, where $A=\pi/5$ does lie in the permitted aperture. This factor occurs only for $x=B$, $y=AAAABB$. On $\Phi_5=0$, exactly,
$$
S=1+v,\qquad T=u^4v(1+v),\qquad b=u^4v^2.
$$
The second singleton step is then $1/(pb)=-T/(Sb)=-1/v=\exp(iB)$, outside the open physical turn arc. Thus no vertical factor has any physical point. The three horizontal factors are all $v^2+v+1$, excluded by $0<B<\pi/3$.

## Exact norm factors and finite projection

The source factors the numerator of $SS^*-TT^*$ over $\mathbb Q[u,v]$. For each remaining irreducible factor $H$, it calculates the steps and squared-distance labels in $\mathbb Q(u)[v]/(H)$. One of the following results is certified:

| Outcome | Factors |
| --- | ---: |
| Vertical aperture / vertical singleton obstruction | 4 / 1 |
| Horizontal aperture | 3 |
| Two turn steps coincide identically | 27 |
| An identically zero deficit | 3 |
| A denominator vanishes identically | 2 |
| Two positions coincide or a noncycle chord is unit | 4 |
| At least nine formally distinct squared-distance labels | 51 |
| Total | 95 |

The denominator case is impossible because an original physical denominator is zero on that factor. Identical equalities in the curve field, on clearing the original denominators, hold on all physical points of $H$ by primitivity and Gauss's lemma, including fibers where intermediate reduced coefficients have poles. A noncycle unit chord is impossible: adjoining it to the odd cycle produces an even simple diameter cycle. The planar diameter crossing property rules out such a cycle.

For each of the 51 last factors, choose the first nine distinct formal squared labels in the computed list. To have at most eight labels, a physical support must give a zero of at least one of their 36 pair differences. Its numerator after clearing the original denominators is not divisible by $H$, so its resultant with $H$ in $v$ is a nonzero polynomial in $u$. There are finitely many such $u$ roots and all are algebraic. For any fixed one of them, $H$ cannot specialize identically to zero in $v$: otherwise its coefficients, polynomials over $\mathbb Q$ in $u$, would share the nonconstant minimal polynomial of that root, contradicting primitivity. Consequently only finitely many $v$ and normalized supports can occur. This does not project, isolate, or eliminate the individual roots.

## Replay

Run the accompanying Python checker using SymPy 1.14. Default checks all 76 charts. Optional lo and hi arguments check a half-open sorted chart range. The frozen receipt lists four disjoint runs, for 0 19, 19 38, 38 57, and 57 76.
