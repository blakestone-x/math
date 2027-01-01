# Exact productive substitution spectrum of erasing finite-state transductions

Blake Stone — January 1, 2027

## Abstract

Sprunger, Tune, Endrullis and Moss (2014) prove preservation of substitution eigenvalues by non-erasing finite-state transducers and leave the erasing case as an explicit further problem. Erasure of an entire dominant component is a classical obstruction. For arbitrary morphic input and deterministic sequential finite-state transducer, including arbitrary empty outputs, we give a finite graph computation of the exact exponential and polynomial growth of its emitted prefix lengths. The productive strongly connected components of the annotated substitution determine both exponents, even when the visible letters depend on the transducer state. This also determines the sharp power-log order of the output length as a function of ordinary input length and decides finite output. For every infinite output we construct a proper coding-of-substitution representation whose dominant growth pair is the productive pair, up to a positive substitution power. Consequently the multiplicative exponential class of every non-ultimately-periodic output is effectively determined, and preservation of the input class (up to a power) is decidable. For eventually uniformly recurrent input an infinite transduct retains the full growth pair: this uses known recurrence preservation for finite transducers and gives the common-transduct obstruction for primitive substitutive inputs with multiplicatively independent growth classes. We do not claim preservation of an arbitrary specified eigenvalue without passing to a power. All classical closure, annotation, normal-form, Cobham and recurrence ingredients are credited.

## 1. Problem and definitions

A substitution is an endomorphism \(h:A^*\to A^*\) of the free monoid on a finite alphabet; empty images are allowed. It is prolongable on \(a\in A\) here if \(h(a)=au\), \(u\ne\varepsilon\), and \(|h^n(a)|\to\infty\). Thus the fixed word \(h^\omega(a)\) is the limit of its nested iterated prefixes. A morphic word \(x=c(h^\omega(a))\) additionally has a letter-to-letter coding \(c:A\to\Sigma\). This is the usual normal form for arbitrary morphic words. We remove unused letters, those not appearing in \(h^\omega(a)\). Equivalently retain exactly those reachable from \(a\) under substitution. A representation with this convention is called proper.

A deterministic sequential stream transducer \(T\) has finite state set \(Q\), initial state \(q_0\), transition function \(\delta:Q\times\Sigma\to Q\), and output function \(\lambda:Q\times\Sigma\to\Delta^*\). Each input letter is read once left-to-right, and the emitted finite words are concatenated. No minimum output length is imposed. On finite prefixes \(T\) starts from \(q_0\); there is no separate final output. For infinite input the concatenation can be finite, empty, or infinite.

Write
\[
 A_n=|h^n(a)|,\qquad B_n=|T(c(h^n(a)))|,\qquad B(m)=|T(x[0,m))|.
 \tag{1}
\]
Both \(A_n\) and \(B_n\) are nondecreasing; \(A_n\to\infty\), while \(B_n\) may be bounded. The finite maximal per-letter emission implies \(B_n\le L A_n\) and \(B(m)\le Lm\).

The growth pair of a proper substitution means its spectral radius \(\alpha\ge1\) and polynomial multiplicity \(d\ge0\), specified by
\[
 A_n=\Theta(n^d\alpha^n).
\]
The case \(\alpha=1\) necessarily has \(d\ge1\) for infinite input. The pair can be read from the incidence graph as shown below. We call a word \(\gamma\)-substitutive in the source convention if it has a proper coding-of-substitution representation with dominant eigenvalue \(\gamma\), including \(\gamma=1\) for polynomial growth. The term multiplicative class groups positive exponents greater than one when \(\gamma^p=\gamma'{}^q\) for positive integers \(p,q\); the exponent 1 forms its own polynomial class. We explicitly distinguish class preservation, equivalently preservation after some positive substitution power, from preservation of the precise original eigenvalue.

**Theorem 1 (exact growth and normal form).** From \(h,a,c,T\), construct the finite annotated substitution of §2 and its directed incidence graph. Give each vertex the output length of its state-letter annotation. A vertex is productive if reachable from the starting annotation and capable of reaching a vertex with strictly positive output length. On this productive graph:

* If the graph has no directed cycle, then \(B_n=0\) for all \(n\) (including the case of an empty productive graph).
* Otherwise let \(\beta\) be the maximum spectral radius of its strongly connected components, and let \(j\) be the maximum number of distinct components of radius \(\beta\) on a directed path from the starting annotation to a positive-output vertex, counted along the condensation graph. Set \(e=j-1\). Then \(\beta\ge1\) and
\[
                   B_n=\Theta(n^e\beta^n).
 \tag{2}
\]
In particular the output is finite exactly when it is empty as in the first case or when \(\beta=1,e=0\). The finite word itself can also be found effectively.

In the infinite-output case, \(\beta\le\alpha\), and if \(\beta=\alpha\), \(e\le d\). For all sufficiently large ordinary input lengths \(m\),
\[
 B(m)=
 \begin{cases}
 \Theta\!\left(m^\theta(\log m)^{e-d\theta}\right),
       &\alpha>1,\quad\theta=\dfrac{\log\beta}{\log\alpha},\\[4pt]
 \Theta(m^{e/d}), &\alpha=1 .
 \end{cases} \tag{3}
\]
In the second case \(\beta=1\). In particular exponentially growing input can have infinite output of polylogarithmic length, and equal exponential rates need not imply positive output density.

For infinite output there is an effective proper coding representation with substitution growth pair \((\beta^r,e)\) for some positive integer \(r\). Hence the output is \(\beta^r\)-substitutive, with no spurious unreachable component inflating its eigenvalue.

**Theorem 2 (class preservation and common outputs).** In the infinite-output case:

1. If the output \(y=T(x)\) is not ultimately periodic, its multiplicative exponential class is uniquely determined by the computed \(\beta\), irrespective of any other proper coding-of-substitution representation of \(y\). In particular \(y\) is \(\alpha^r\)-substitutive for some \(r\ge1\) if and only if \(\alpha,\beta\) belong to the same multiplicative class. This condition refers to the existence of a representation at some positive power.
2. It is decidable whether the infinite output is ultimately periodic and, more generally, whether it is \(\alpha^r\)-substitutive for some integer \(r\ge1\). Ultimately periodic output always passes the latter test.
3. If \(x\) has an eventually uniformly recurrent suffix, every infinite output has \(B(m)=\Theta(m)\) and the full growth pair is unchanged, \((\beta,e)=(\alpha,d)\), not merely the multiplicative class. Consequently if two eventually uniformly recurrent morphic inputs have multiplicatively independent exponential growth rates, any common infinite transduct by arbitrary deterministic sequential finite-state machines is ultimately periodic. This assertion includes primitive substitutive inputs. The uniform recurrence ingredient used for this consequence is existing work of Pritykin and Berthé et al.

The exact eigenvalue \(\alpha\) without allowing a positive power, or universal preservation by all erasing transducers of a given non-uniformly-recurrent word, is not claimed. A full comparison of arbitrary transducer degrees remains a larger question.

The source [STEM], extended version §5, directly asks to weaken the non-erasing restriction and analyze how the annotation construction interacts with erasures. Its non-erasing Theorem 46 does not itself give the productive criterion. The author's current problem list records this question under 2014. The general failure of erasing preservation is not new, as [STEM, §1 observation (3)] and [Dur, after Corollary 6] already explain. The new scope concerns the exact *remaining* growth and class for an arbitrary specified erasing machine, even when output length is sublinear and depends on the state.

## 2. Exact finite annotation

We reproduce the finite annotation of [STEM, §4, Definition 38 and Lemmas 39–40] in a form convenient for the computation. Absorb \(c\) into the transducer's input maps so that it reads letters of \(A\). For a finite word \(w\in A^*\), let \(D_w:Q\to Q\) be its state transformation, with \(D_{wv}=D_v\circ D_w\). For every generation \(n\), the simultaneous tuple \((D_{h^n(b)})_{b\in A}\) evolves by a deterministic map on a finite set of tuples of transformations of \(Q\), since \(h^{n+1}(b)\) is the concatenation of the \(h^n\)-images of the letters of \(h(b)\). Hence this tuple sequence is effectively ultimately periodic. Find a preperiod \(t\ge0\) and period \(p\ge1\) by iterating until a repeat.

For arbitrary finite \(w\), define its transformation profile
\[
 \Theta(w)=(D_{h^i(w)})_{0\le i<t+p}.
\]
It is computed multiplicatively from the letter profiles. The operation \(\Theta(w)\mapsto\Theta(h(w))\) is the shift of components with the last entry replaced by the entry at index \(t\). It is well-defined for every word by the simultaneous periodicity of the letter tuples and the concatenation formula. There are finitely many profiles.

For every annotated letter \((b,\Theta(w))\), with \(h(b)=b_1\cdots b_\ell\), set
\[
 \widehat h(b,\Theta(w))=
 (b_1,\Theta(h(w)))\,
 (b_2,\Theta(h(w)b_1))\cdots
 (b_\ell,\Theta(h(w)b_1\cdots b_{\ell-1})).
 \tag{4}
\]
If the image is empty, so is this image. Concatenation of profiles and the shift above make the definition independent of a representative word \(w\); in particular it can be computed without recovering a representative. Start from \(\widehat a=(a,\Theta(\varepsilon))\), and retain the finite reachable alphabet \(\widehat A\). It is found by iterating the finite image construction until it closes. Define the emitted word of an annotated letter to be
\[
 \varphi(b,\Theta(w))=\lambda(D_w(q_0),b),
 \tag{5}
\]
using the transducer after absorbing \(c\). This is well-defined by the index-zero profile entry.

Let the projection \(\pi:\widehat A\to A\) forget the profile. Induction on \(n\) in (4) proves that \(\widehat h^n(\widehat a)\) consists exactly of the letters of \(h^n(a)\) labeled by the profiles of their preceding prefixes. The induction uses that the next generation's prefix preceding the expansion of a letter is \(h(w)\), and inside it the earlier letters are \(b_1,\ldots,b_{i-1}\). In particular \(\widehat h\) is prolongable on \(\widehat a\), because the image of \(a\) begins with \(a\) and the empty prefix profile is unchanged under \(h\). Equations (4)–(5) give the exact identities
\[
 \pi(\widehat h^n(\widehat a))=h^n(a),\qquad
 \varphi(\widehat h^n(\widehat a))=T(c(h^n(a))).
 \tag{6}
\]
By nesting, every reachable annotated letter occurs in the fixed word. This is the classical finite annotation, not a new closure theorem.

Let \(M\) be its incidence matrix, using column \(j\) for the multiplicities of child letters in the expansion of letter \(j\). Let \(\ell_j=|\varphi(j)|\). Then
\[
 A_n=\mathbf1^T M^n e_{\widehat a},\qquad
 B_n=\ell^T M^n e_{\widehat a}. \tag{7}
\]
The second equality's weighted visible vector is essential: a large subalphabet can be effectively silent only in some states, so looking merely at which raw input letters have a nonempty possible output is not correct.

## 3. Positive path growth and the exact ordinary-time law

We prove the matrix fact with periodic strongly connected components and possibly zero output weights included. For a finite directed multigraph (parallel edges count separately), root \(s\), and nonnegative integral terminal weight \(\ell_v\), let \(L_n\) be the sum over length-\(n\) walks from \(s\) of \(\ell_v\) at their endpoint. Suppose \(L_n\) is nondecreasing. Remove all vertices not reachable from \(s\) or unable to reach a terminal of positive weight. This changes no counted walk. If this productive graph is empty or acyclic, all sufficiently long counts are zero, so monotonicity implies all zero.

Otherwise decompose the productive graph into strongly connected components. Its condensation graph is acyclic, so a walk visits each component at most once. Every cyclic component has spectral radius at least one; a one-vertex component without a loop has radius zero. Let \(\beta>0\) be the largest radius and \(j\ge1\) the largest number of radius-\(\beta\) components on one root-to-terminal condensation path. Every component is productive and therefore lies on such a path.

For the upper bound, fix a condensation path and the finitely many entry and exit choices and intercomponent edges along it. A dwell of length \(m\) in an irreducible cyclic component of radius \(\rho\) has at most \(C\rho^m\) walks between any prescribed vertices: use the positive Perron vector, or compare each nonnegative matrix entry to the corresponding weighted row sum. This holds for every \(m\), including when the component is periodic. In an acyclic singleton component only the dwell length zero is possible. Factor out \(\beta^n\). A dwell in any smaller-radius component has weights bounded by \(C(\rho/\beta)^m\), whose sum over \(m\ge0\) is finite; acyclic singleton is harmless as just stated. With the lengths in those components fixed, the \(j'\ge1\) maximal components on the chosen path have at most \(O((n+1)^{j'-1})\) possible nonnegative dwell length tuples summing to the remaining length. If \(j'=0\), summing all subcritical weights is uniformly bounded, without a free maximal component. Summing over the finitely many condensation paths and connecting edges proves
\[
 L_n\le C(n+1)^{j-1}\beta^n.
 \tag{8}
\]

For the matching lower bound, choose a path passing through \(j\) maximal components; fix actual paths to enter, connect, and leave them to a positive-weight terminal. Within each maximal component choose an entry and exit vertex and restrict dwell lengths to one admissible progression \(m_i=m_i^0+D t_i\), \(t_i\ge0\), where \(D\) is a common multiple of their periods and the bases \(m_i^0\) are sufficiently large. Such a progression exists by irreducibility. Perron–Frobenius applied to the primitive cyclic-class blocks (or the usual periodic PF formula) gives at least \(c_i\beta^{m_i}\) internal walks for every such length. The connector lengths are fixed. For all large total lengths on the resulting progression \(n=n_0+D t\), the number of dwell choices is the number of weak compositions of \(t\) into \(j\) parts, \(\binom{t+j-1}{j-1}=\Theta((n+1)^{j-1})\). Their contributions are distinct walks because the dwell boundaries between successive components are uniquely determined by the walk. The same fixed edge choices are used throughout. Multiplying the internal counts and the positive terminal weight proves the lower bound \(c(n+1)^{j-1}\beta^n\) along this progression. Monotonicity of \(L_n\) extends it to every sufficiently large \(n\), since a previous progression point lies within a bounded number of steps and \(\beta\ge1\). This final step matters when particular visible components have periodic phases.

Apply this fact to each expression in (7). For \(A_n\) all vertices reachable from \(\widehat a\) are terminal with weight one. Alternatively use the original substitution graph with all weights one. Both define the same sequence. Its positive growth pair is \((\alpha,d)\). For \(B_n\) we obtain (2), with the stated finite-output classification. When finite nonzero, \(\beta=1,e=0\) implies bounded counts and hence eventual constant counts, so the nested output prefixes stabilize. They can be found by computing future visible occurrences in the annotation. Specifically find a positive integer power \(r\) making all Boolean reachability relations \(M^{rn}\) constant for \(n\ge1\), as in §4. For the chosen power compute \(\widehat h^r(\widehat a)=\widehat a v\) using prolongability. Its suffix \(v\) generates the successive appended factors \(\widehat h^{ri}(v)\). If \(v\) can reach a positive-output letter at any positive power of \(\widehat h^r\), then by the stabilized Boolean support it can do so at every positive power; every such round adds a positive output, a contradiction. Thus no such reachability exists. The stabilized output must therefore already equal \(\varphi(\widehat h^r(\widehat a))\), including any initial emissions. This gives a finite effective stopping criterion rather than merely waiting for two equal counts. Empty output is of course already detected. The eigenvalues of finite nonnegative integer matrices are exact algebraic numbers; SCC decomposition and longest count of given-radius components in the condensation DAG are finite exact computations. No polynomial-time bound is claimed for the size of the annotation or stable power.

The per-letter output bound \(B_n\le L A_n\) implies \(\beta\le\alpha\) and \(e\le d\) if the exponential rates coincide. For ordinary length \(m\), choose the largest \(n\) with \(A_n\le m\). Then \(A_n\le m<A_{n+1}\), and the nesting of input and output prefixes gives \(B_n\le B(m)\le B_{n+1}\). In the infinite-output case \(B_n\asymp B_{n+1}\) eventually by (2); likewise \(A_n\asymp A_{n+1}\asymp m\). If \(\alpha>1\), this implies \(n\asymp\log m\) and
\[
 \alpha^n\asymp m\,n^{-d},\quad
 \beta^n=(\alpha^n)^\theta\asymp m^\theta n^{-d\theta}.
\]
Thus \(B(m)\asymp m^\theta(\log m)^{e-d\theta}\), including \(\beta=1,\theta=0\), in which case \(B(m)\asymp(\log m)^e\). If \(\alpha=1\), \(n\asymp m^{1/d}\) and \(\beta=1\), giving \(B(m)\asymp m^{e/d}\). This proves (3). All implied constants can depend on the fixed substitution and machine.

The upper and lower growth estimates exploit *both* the maximal productive spectral radius and the number of productive components of that radius traversed in sequence. Considering only an eigenvalue would miss, for example, a factor \(\log m\) in the output density even when \(\beta=\alpha>1\).

## 4. Effective output representation with the correct growth pair

We now construct a genuine coding representation of the infinite output using the productive count, not the full annotation's radius. This supplements the standard morphic-closure construction of [STEM, §3, Proposition 21 and §4] and [Dur, Theorem 5] with the growth calculation. For this section use \(g=\widehat h\), \(a_0=\widehat a\), and let \(\varphi\) be the annotation's possibly erasing output morphism. Call a letter visible if \(\varphi(b)\ne\varepsilon\).

There is an effective integer \(r\ge1\) such that the support of \(g^{rn}(b)\) is independent of \(n\ge1\) for every letter \(b\). Indeed the Boolean powers of the incidence relation are a finite deterministic sequence. Find its preperiod \(t\) and period \(p\), and take a positive multiple \(r\) of \(p\) with \(r\ge t\). Equivalently, use the support vectors of all letters simultaneously. Put \(G=g^r\). Let \(D\) be the set of letters which are invisible themselves and remain invisible at every positive \(G\)-iterate. By the support stabilization this is exactly the set of invisible letters whose \(G\)-image has no visible letter. It is forward closed under \(G\): if \(d\in D\) had a child outside \(D\), then that child would be visible either now or after some positive \(G\)-iterate, giving a visible descendant of \(d\), impossible.

Erase all letters in \(D\) from the alphabet and substitution, yielding \(G'\) on \(\widehat A\setminus D\). The deletion morphism intertwines \(G\) with \(G'\) because \(D\) is forward closed, and does not alter \(\varphi\). Every \(G'(b)\) is empty or contains a visible letter. To see this, if \(G(b)\) has no visible letter, the stabilized support makes every \(G^n(b)\) invisible for \(n\ge1\). Each child of \(b\) is then invisible and remains so under all positive iterates, hence lies in \(D\). Its \(G'(b)\) is empty. In the other case at least one visible letter survives. The seed \(a_0\notin D\) (the output is infinite), and after deletion \(G'\) still has the property that \(G'^n(a_0)\) are nested prefixes with unbounded visible length.

For each remaining letter \(b\), partition the finite word \(G'(b)\) into consecutive blocks containing exactly one visible letter, or no blocks if it is empty. To be entirely explicit, attach any initial invisible letters to the first visible letter, and attach the invisible letters between successive visible letters, and after the last visible letter, to the preceding visible letter. Let \(\mathcal B(b)\) be the block word thus obtained, over the finite alphabet of all distinct blocks that occur in these finitely many images. Extend \(\mathcal B\) as a morphism by concatenation. Write \(\operatorname{cat}\) for concatenation of the block payloads, and define
\[
 \tau(W)=\mathcal B(\operatorname{cat}(W))
 \quad\text{for each block letter }W,\qquad
 \psi(W)=\varphi(\operatorname{cat}(W)).
 \tag{9}
\]
Every \(\psi(W)\) is nonempty because \(W\) contains exactly one visible letter. The identity \(\operatorname{cat}(\mathcal B(b))=G'(b)\) gives \(\tau\circ\mathcal B=\mathcal B\circ G'\), so with the nonempty seed word \(v=\mathcal B(a_0)\) we have, for every \(n\ge0\),
\[
 \tau^n(v)=\mathcal B(G'^n(a_0)),\qquad
 \psi(\tau^n(v))=\varphi(g^{r(n+1)}(a_0)).
 \tag{10}
\]
Here \(v\) is nonempty because otherwise the output would be finite by the stabilized support. The first words in (10) are nested: \(G'^n(a_0)\) are nested and \(\mathcal B\) is a monoid morphism. Their lengths are between \(1/L'\) and 1 times the original output length in (10), where \(L'=\max_W|\psi(W)|\ge1\). It follows that
\[
             |\tau^n(v)|=\Theta(n^e(\beta^r)^n).
 \tag{11}
\]
In particular their limit is infinite. This construction does not retain the alphabets of permanently erased dominant components; such components do not appear as unused states of the final representation.

We turn the seed word into a single prolongable letter and the non-erasing output map into a coding, with exact growth preserved. Because \(\tau(v)\) has \(v\) as a prefix, write \(\tau(v)=v z\). Here \(z\ne\varepsilon\), since \(\tau(v)=v\) would make (11) bounded. Introduce a fresh letter \(*\), set \(\sigma(*)=*z\), and use \(\sigma(W)=\tau(W)\) on old block letters. Define the non-erasing output morphism \(\psi'(*)=\psi(v)\), \(\psi'(W)=\psi(W)\). Then for every \(n\ge0\)
\[
 \sigma^n(*)=*z\tau(z)\cdots\tau^{n-1}(z),\qquad
 \psi'(\sigma^n(*))=\psi(\tau^n(v)).
\]
The second equality follows by expanding the identity \(\tau(v)=vz\), and the product with zero factors at \(n=0\) just means the seed. Restrict to the reachable alphabet of \(\sigma\).

For each reachable letter \(b\) let \(s_b=|\psi'(b)|\ge1\) and give it the distinct expansion \(\chi(b)=(b,0)(b,1)\cdots(b,s_b-1)\). Define a substitution \(f\) and coding \(c'\) by
\[
 f(b,0)=\chi(\sigma(b)),\qquad
 f(b,i)=\varepsilon\ (i>0),\qquad
 c'(b,i)=\psi'(b)_i .
 \tag{12}
\]
This is the standard non-erasing-output encoding technique of [STEM, Definition 22 and Theorem 28]. Starting at \((*,0)\), \(f\) is prolongable and for every \(n\ge1\),
\[
 f^n((*,0))=\chi(\sigma^n(*)),\qquad
 c'(f^n((*,0)))=\psi'(\sigma^n(*))
              =\varphi(g^{r(n+1)}(a_0)).
 \tag{13}
\]
Indeed \(f\circ\chi=\chi\circ\sigma\), because the first slot expands to the full encoded image and the other slots vanish, which proves the first identity by induction. The first image begins \((*,0)\) since \(\sigma(*)\) begins \(*\), and its length is unbounded along iterations by (11) and nonempty letter outputs. The second identity follows by applying coding to each slot. After restriction to reachable letters this is a proper coding representation, with no artificial unused letters. Taking limits yields \(y=c'(f^\omega((*,0)))\).

By (2) and (13), its prefix lengths are exactly the specified output lengths at a generation progression, with asymptotic order \(n^e(\beta^r)^n\). Applying the matrix growth statement of §3 with all terminal weights one to this proper reachable incidence graph identifies its dominant pair as \((\beta^r,e)\). This proves the remaining assertion of Theorem 1. It also handles a polynomial-growth infinite output (\(\beta=1,e\ge1\)); no Perron eigenvalue greater than one is inserted artificially by a hidden letter or start symbol. The new seed has at most a self-loop, and (13) independently certifies its actual growth.

## 5. Exponential class, periodicity, and recurrence preservation

### 5.1 Uniqueness of the class for a nonperiodic word

Suppose a non-ultimately-periodic infinite word has two proper coding representations of growth rates \(\gamma,\gamma'>1\). The dominant eigenvalue of a general nonnegative integer matrix may have same-modulus peripheral conjugates. However some positive power of each rate is a Perron number in the strict algebraic sense, as needed in [Dur, Theorem 1]. To check, choose an irreducible maximal-radius component and take the power equal to its period. Its cyclic-class blocks are primitive positive-power matrices, with unique strictly dominating eigenvalue \(\gamma^p\), which is therefore a strict Perron algebraic integer (conjugates are also eigenvalues). Replacing a prolongable substitution by any positive power leaves its fixed word unchanged, with eigenvalue raised to that power. If \(\gamma,\gamma'\) are multiplicatively independent then these powers remain independent, so [Dur, Theorem 1] implies ultimate periodicity, a contradiction. Thus positive exponential rates of a nonperiodic word belong to one multiplicative class.

Nor can a nonperiodic word have both a polynomial-growth and an exponential-growth proper coding representation. This is the polynomial–exponential Cobham theorem of Durand–Rigo [DR, Theorem 26 and Corollary 27]. For clarity, it can be applied directly via their abstract numeration system corollary, including exponential representations with zero polynomial multiplicity. For any prolongable substitution \(s\) with \(s(b)=bu\), its word is
\[
                 b\,u\,s(u)\,s^2(u)\cdots .
\]
Represent the first position by the empty word. Represent the letters of \(u\) by their ordered positions, then the letters in \(s^n(u)\) by extending these positions by the sequence of ordered child indices along substitution paths of length \(n\). Use a finite ordered alphabet of indices, a finite automaton whose state records the current letter, and allow a digit only when that index of its image exists. The valid language consists exactly of the empty word and these nonempty paths. It is regular; paths of each length in lexicographic order enumerate exactly the corresponding block \(s^n(u)\), with no leaf omitted or repeated. Thus the genealogical order (first increasing length, then lexicographic) enumerates the fixed word exactly. Coded letter classes are accepted by finite automata on the same representation language, by labeling terminal states with their coding, including the empty-word state. This is an abstract numeration system on an infinite regular language. Its cumulative number of paths through length \(n\) is \(|s^n(b)|\), so the language is polynomial-growth or exponential-growth precisely as the substitution prefixes are. If the same coded word had a representation of the other type, each letter's position set would be recognizable in one polynomial and one exponential abstract numeration system. By [DR, Corollary 27] each is ultimately periodic (a finite union of arithmetic progressions with possible finite initial pieces). The word on its finite alphabet is then ultimately periodic. This shows the distinction between the polynomial class and all positive exponential classes without any assumption of primitivity or uniform recurrence.

Theorem 1 now shows that for a nonperiodic \(y\) the computed \(\beta\) determines its multiplicative class. If \(\alpha,\beta>1\) belong to the same class, say \(\alpha^p=\beta^q\), raising the output representation with radius \(\beta^r\) to the \(q\)-th power gives a power of \(\alpha\): its radius becomes \(\beta^{rq}=\alpha^{rp}\). If \(\alpha=\beta=1\), the output already has radius 1. Conversely if the classes differ, the preceding two Cobham theorems exclude any proper \(\alpha^k\) representation for nonperiodic output. These conclusions establish Theorem 2(1), with the stated caveat that they establish an exponent class and a positive power, not necessarily the exact original eigenvalue itself.

### 5.2 Effective decision

Ultimate periodicity of a specified morphic word is decidable by the established HD0L ultimate periodicity theorem [Per, Durand 2013]. Theorem 1 constructs its required representation effectively. For an ultimately periodic output \(uv^\omega\), every input infinite word can be mapped to that output by a finite-state non-erasing transducer emitting exactly one letter per input letter, with a finite initial counter for \(u\) and cyclic counter for \(v\). Applying Theorem 1 to this machine gives the output a proper representation with radius \(\alpha^r\) for some \(r\ge1\); indeed the output length on every input prefix is exactly the input length. This also follows directly from [STEM]'s non-erasing closure theorem. Thus the class test always succeeds for ultimately periodic infinite output.

For nonperiodic output the test reduces to membership of the same multiplicative class. Exact algebraic computations already give \(\alpha,\beta\). If one equals 1 and the other does not, classes differ; if both equal 1, classes agree. Otherwise use the effective multiplicative relation computation for algebraic numbers (e.g. Ge [Ge]; standard number-field unit and principal ideal arithmetic also suffice). To detail why this is an actual decision and not an unbounded search for equal powers, place the algebraic numbers in a common number field, compute their principal ideal valuations at the finitely many relevant prime ideals, and find the integer kernel of this valuation matrix. If the kernel has rank zero, no relation is possible. If rank one, test its generator's product for torsion; all others are multiples. If rank two, the two numbers are units and their relations are given by the integer coordinates in a computed basis of the finitely generated unit group together with the finite torsion group. Effective number-field algorithms compute these data, with no complexity claim here. For positive real numbers greater than one a nonzero multiplicative relation must have exponents of opposite signs, yielding exactly equal positive powers. This proves Theorem 2(2).

### 5.3 Eventually uniformly recurrent inputs

Use the known preservation theorem for finite transducers: an infinite word with a uniformly recurrent suffix has an infinite transduct with uniformly recurrent suffix whenever the output is infinite. This is due to Pritykin (building on Semënov et al.), and in stronger effective form is [BGKPV, Theorem 5.1]. Apply it to the letter-to-letter state-recording transducer on the input \(x\), whose output at each time is the pair of actual input letter and current state before reading it. This is always infinite even if the original machine emits finitely many letters. Hence the state-recording word has a uniformly recurrent suffix. If the original output is infinite, at least one of its finitely many emitting state-letter pairs occurs infinitely often, hence occurs in this uniformly recurrent suffix. Such a pair has bounded gaps there by definition. Each occurrence emits at least one letter, proving for some positive constant \(c\) and all sufficiently large \(m\) that \(B(m)\ge c m\); the per-letter bound gives \(B(m)\le L m\). This is a direct consequence of the existing recurrence result, not a claim of a new recurrence preservation theorem.

For this case \(B_n\asymp A_n\); the two growth laws force equality of both corresponding growth exponents \(\beta=\alpha,e=d\). For two eventually uniformly recurrent morphic inputs, each common infinite output then has the class of each source. If their exponential rates are multiplicatively independent, §5.1 forces ultimate periodicity. Primitive substitution fixed words and their codings are uniformly recurrent (classical); this includes them. The special Thue–Morse/Mephisto Waltz full transducer incomparability is already proved in the October 2026 note of Claude–Endrullis [CE, Theorem 4.11]; we credit that result rather than claiming it first. Our exact productive-spectrum calculation gives a general criterion encompassing it and many nonprimitive, even non-uniformly-recurrent situations, including sparse emissions.

## 6. Exact examples and verification

These examples use the one-state erasure machine unless otherwise specified. In each case a displayed letter \(\#\) is an ordinary additional alphabet symbol, and the transducer erases it.

1. **Exponent drop.** Take \(a\mapsto ab\#,\ b\mapsto ba\#,\ \#\mapsto\#\#\#\), starting at \(a\). Input length is \(3^n\); the unerased word is the \(n\)-th Thue–Morse substitution prefix of length \(2^n\). So the exact output rate is \(\beta=2,e=0\), and \(B(m)=\Theta(m^{\log 2/\log 3})\). The classical non-erasing obstruction and general padding erasure method are already in [Dur, after Corollary 6] and [STEM, §1]; this is merely an illustration of the productive calculation, not a new counterexample principle.

2. **Same exponential class, zero density.** Instead set \(\#\mapsto\#\#\). Then the input generation length is \(2^n+n2^{n-1}\) and the visible length is exactly \(2^n\). There are two radius-two components on the input path, but only its Thue–Morse component can reach the visible letters. Thus \(\alpha=\beta=2,d=1,e=0\). The output is nonperiodic with unchanged exponential class but \(B(m)=\Theta(m/\log m)\). Merely assuming sublinear emission does not decide whether the exponential class drops.

3. **Exponential to polynomial.** Set \(a\mapsto ab\#,\ b\mapsto bc\#,\ c\mapsto c\#\#,\ \#\mapsto\#\#\#\). The input lengths are \(3^n\); erasing \(\#\) gives the fixed word of \(a\mapsto ab,b\mapsto bc,c\mapsto c\), whose visible lengths are \(1+n(n+1)/2\). The productive graph has three radius-one components on a path, so \(\beta=1,e=2\), and \(B(m)=\Theta((\log m)^2)\). The output is \(a\, b\, bc\, bcc\, bccc\cdots\), nonperiodic because the \(b\)'s have unbounded gaps. This is an exact polynomial-class rather than positive-exponential-class transduct.

4. **State-selected sparse emission.** Take \(a\mapsto ab,\ b\mapsto bc,\ c\mapsto cc\), input length \(2^n\). A two-state machine remembers whether the preceding letter was \(b\), and emits the current input letter if so; otherwise it emits the empty word. Every input letter has a possible state in which it emits, but the output-generating events are precisely positions immediately after a \(b\). The number of \(b\)'s in the \(n\)-th input prefix is \(n\); its last letter is \(c\) for \(n\ge2\), so the output length is \(n\) then. Thus \(\beta=1,e=1\), \(B(m)=\Theta(\log m)\). The annotated graph, not the raw visible alphabet, identifies the correct productive components.

5. **Polynomial input.** Take \(a\mapsto ab,b\mapsto bc,c\mapsto c\), and erase \(c\). Then \(A_n=1+n(n+1)/2\), \(B_n=n+1\), giving the ordinary-length law \(B(m)=\Theta(\sqrt m)\).

6. **Periodic productive component.** Take \(a\mapsto ab,b\mapsto cc,c\mapsto bb\), emitting only \(b\). The input length is \(2^n\), but the emitted length is \(\sum_{0\le i<n,\ i\ {\rm even}}2^i\). The two-step phase plateau does not alter the order \(2^n\); the radius-two SCC has period two. This illustrates why the lower estimate must use a progression and then monotonicity, rather than assume nonvanishing counts of all individual path lengths.

An accompanying standalone exact JavaScript diagnostic `ErasingTransducerProductiveSpectrumDiagnostic.js` constructs the finite transition profiles and reachable annotation, calculates integer generation counts by its incidence recurrence, and compares them to independently expanded explicit words for all these examples plus finite and empty output. It also constructs the stable-power erasure alphabet and verifies its exact output-word identities and nested prefixes for five generations in each case. There are 104 exact generation comparisons and 40 exact erasure-normal-form word/prefix comparisons. All checks pass. These finite checks are reproducibility diagnostics, rather than substitutes for the general proofs.

## 7. Scope and closest antecedents

The finite annotation (4) is the construction of [STEM], building on Dekking's morphic closure. The use of maximal spectral radius and polynomial growth of matrix powers is classical Perron–Frobenius theory, also central to Durand–Rigo [DR, §4] and Durand [Dur, Proposition 3, with a power to handle phases]. The erasure block construction in §4 follows the standard closure-normalization method of [STEM, Definition 18 and Proposition 21] and [Dur, Theorem 5]; the important quantitative step is identifying the growth pair from the productive, not the whole, annotation. In particular the general erasure cannot be presumed to preserve the original dominant eigenvalue; [Dur] gives the explicit independent 3-versus-2 example after Corollary 6, and [STEM] already points to the broad automatic-padding negative example. We do not assert a new generic counterexample or a new morphic closure theorem. Existing recurrence preservation and Cobham theorems are direct ingredients, credited above.

The new statement is the exact effective pair for arbitrary specified morphic input and arbitrary erasing finite-state transducer, its full ordinary-prefix power-log sparsity law, a proper representation with precisely the resulting class, and the resulting decidable class-preservation criterion. The current author problem lists the general erasure question, not the narrower class question exactly; we answer the eigenvalue problem up to positive powers, with a precise algorithm for each given transduction. We do not claim exact preservation of a given original eigenvalue merely because its multiplicative class is preserved. We do not decide whether some unspecified transducer maps one given morphic word to another. All results concern sequential deterministic machines with finite output words and no terminal output.

## References

[STEM] David Sprunger, William Tune, Jörg Endrullis, Lawrence S. Moss, *Eigenvalues and Transduction of Morphic Sequences*, DLT 2014, pp.239–251, DOI 10.1007/978-3-319-09698-8_21; extended version arXiv:1406.1754. https://arxiv.org/abs/1406.1754 . Extended §1 observation (3), §3 Definition 18, Proposition 21, Definition 22, Theorem 28, Remark thereafter, §4 Definition 38, Lemmas 39–40, Theorem 46, §5 explicit erasure eigenvalue direction. Current author questions: https://joerg.endrullis.de/research/finite-state-transducers/ .

[AS] Jean-Paul Allouche, Jeffrey Shallit, *Automatic Sequences: Theory, Applications, Generalizations*, Cambridge University Press, 2003. In particular the classical morphic erasure closure/padding in §7.7.

[Dur] Fabien Durand, *Cobham's theorem for substitutions*, JEMS 13 (2011), 1799–1814, DOI 10.4171/JEMS/294. Theorem 1, Theorem 5, Corollary 6 and explicit erasing counterexample immediately thereafter. https://arxiv.org/abs/1010.4009 ; https://ems.press/journals/jems/articles/4506 .

[DR] Fabien Durand, Michel Rigo, *Syndeticity and independent substitutions*, Advances in Applied Mathematics 42 (2009), 1–22, DOI 10.1016/j.aam.2008.02.001. Growth order and normal forms §4, polynomial–exponential Cobham Theorem 26 and Corollary 27. https://arxiv.org/abs/0907.4583 .

[Per] Fabien Durand, *Decidability of the HD0L ultimate periodicity problem*, RAIRO Theoretical Informatics and Applications 47 (2013), 201–214. https://arxiv.org/abs/1111.3268 ; https://www.numdam.org/articles/10.1051/ita/2013035/ .

[Ge] Guoqiang Ge, *Algorithms related to multiplicative representations of algebraic numbers*, Ph.D. thesis, University of California, Berkeley, 1993. https://math.berkeley.edu/publications/algorithms-related-multiplicative-representations-algebraic-numbers .

[BGKPV] Valérie Berthé, Herman Goulet-Ouellet, Toghrul Karimov, Dominique Perrin, Mihir Vahanwala, *Preservation Theorems for Transducer Outputs*, 2026 author manuscript. §5 Theorem 5.1 proves effective uniform recurrence of a suffix of an arbitrary infinite transduct, explicitly crediting preceding Pritykin/Semënov work. https://people.mpi-sws.org/~mvahanwa/publications/preservation-BG-OKPV.pdf .

[CE] Claude (Anthropic), Jörg Endrullis, *Results on the transducer degrees, formalized in Lean 4*, October 2026, Theorem 4.11. https://joerg.endrullis.de/assets/research/transducer-degrees-note.pdf .
