# Relative degree for nonlinear polynomial automata: effective-prevariety decision and Ackermann completeness

Blake Stone — January 1, 2027

## Abstract

Lorenzo Clemente's 2025 Automata.Exchange problem 25.3 asks for an effective relative-degree test for rational series. The finite-dimensional rational problem has already been resolved, including fine-grained complexity, by Zixuan He (WRS-P012410, December 24, 2026). We extend this question to finitely presented nonlinear series without claiming priority for the rational answer. First, for any class closed effectively under left derivatives and admitting coefficient computation and zeroness testing, the longest common prefix of the support is effectively computable, and so is the existence and value of the relative degree. This includes the polynomial, shuffle, and infiltration automata classes studied by Clemente, as consequences of his effective-prevariety theorem. Second, determining relative-degree existence for ordinary polynomial automata over the fixed binary alphabet is exactly Ackermann-complete, even for a restricted family in which the only possible relative degree is one. The lower bound is an explicit finite-control polynomial encoding of the zeroness problem. The upper bound uses the original input's ideal-stabilization index to obtain one uniform bound on all needed suffix tests, rather than repeatedly applying an Ackermann procedure to already huge derived instances. The classical zeroness and effective-closure results are explicit antecedents.

## 1. Problem and known rational answer

Let \(\Sigma\) be an alphabet containing distinct symbols \(a,b\), and let \(f:\Sigma^*\to\mathbb Q\) be a formal series. Write \(\operatorname{supp}(f)=\{w:f(w)\ne0\}\). The relative degree in Clemente's precise binary formulation is a nonnegative integer \(r\) for which
\[
 \operatorname{supp}(f)\subseteq a^r\Sigma^*,\qquad f(a^r b)\ne0 .
 \tag{1}
\]
If the convention for \(\mathbb N\) is instead positive integers, discard \(r=0\). We will allow zero when stating the algorithm, since imposing positivity is then immediate. The fixed-alphabet lower bound below has only the possible value \(r=1\), and is unaffected by the convention. We use the literal support condition of the source, including words consisting only of \(a\)'s. Different conventions for Chen–Fliess relative degree ignoring such drift-only words are not silently substituted.

The original question is L. Clemente, **Automata.Exchange 25.3, Relative degree for rational series** (July 1, 2025), https://automata.exchange/25.3-relative-degree-for-rational-series/ . Its actual displayed definition on two-letter \(\{a,b\}\) is (1), followed by the decision question for rational series.

The rational question has already been answered by Z. He [1], WRS-P012410 (December 24, 2026). Its actual paper gives the finite test \(r<n\) for an \(n\)-dimensional linear representation, sharp violation-length bounds, and refined complexity classes for decision and verification. In particular we do not claim the finite-dimensional rational case as a new answer. The earlier proof of He explicitly scopes its results to rational linear representations, not succinct nonlinear polynomial automata. We study the latter extension.

**Theorem 1.** Let a class of series over a fixed finite alphabet admit finite effective representations, equality to the zero series, empty-word coefficient computation and effectively computable left derivatives by each letter. Then:
1. Given any represented nonzero series, its support has a computable longest common prefix. The zero series is separately recognized.
2. The relative degree (1) is decidable, unique when it exists, and computable.
3. The same holds simultaneously for any finite list of specified pairs \(a,b\) in the alphabet.
In particular this applies to every effective prevariety of series in Clemente's sense [2]. It applies to rational series and the polynomial, shuffle and infiltration automata of his Theorem 2, and more generally to classes given by effective derivative/zeroness representations for the special-product automata in [3]. The stronger class-level closure and equivalence theorems are already known; only the relative-degree/common-prefix consequence is proved here.

For the nonlinear complexity result, use the ordinary polynomial automaton conventions of [4]. Its finite description consists of \(m\) rational-valued registers, an initial vector \(x_0\in\mathbb Q^m\), polynomial update maps \(p_c:\mathbb Q^m\to\mathbb Q^m\) for \(c\in\Sigma\), and a polynomial output \(\gamma:\mathbb Q^m\to\mathbb Q\). These maps are given explicitly by finite rational polynomials (or by polynomial-size arithmetic circuits, with the same singly-exponential degree and primitive-recursive evaluation bounds needed for the upper bound below). The value at \(w=c_1\cdots c_k\) is
\[
  f(w)=\gamma(p_w(x_0)),\qquad
  p_w=p_{c_k}\circ\cdots\circ p_{c_1},\quad p_\varepsilon=\operatorname{id}.
 \tag{2}
\]
All updates are total; no input constraints, rational division updates, nondeterminism, or partial transitions are used.

**Theorem 2.** Relative-degree existence in the sense of (1) for ordinary polynomial automata over \(\Sigma=\{a,b\}\) is Ackermann-complete in the sense and reduction convention of Benedikt–Duff–Sharad–Worrell [4]. It remains Ackermann-hard on the promised family
\[
            f(ab)=1,\qquad f(b)=0 ,
 \tag{3}
\]
so the only possible degree is one, and on that family checking existence is precisely checking relative degree one.

The upper bound also computes the degree when it exists, and a longest common support prefix when the series is nonzero, within the same time-scale bound. We do not assert a lower bound on producing the degree in a model that promises the degree exists; the hardness is a decision problem.

## 2. Effective longest common prefix and relative degree

For any finite word \(u\) the left derivative \(u^{-1}f\) is the series
\[
          (u^{-1}f)(v)=f(uv).
\]
It is computed by successive single-letter derivatives.

A nonzero support has a finite longest common prefix: choose any one nonzero word; no common prefix can be longer than that word. We give an algorithm that does not need its length in advance.

First check zeroness. If \(f=0\), report empty support and no relative degree, since the second condition of (1) always fails. Otherwise start with \(g=f\) and prefix \(u=\varepsilon\). Maintain the invariant that every support word of \(f\) begins with \(u\), and \(g=u^{-1}f\ne0\). At each iteration:
- if \(g(\varepsilon)\ne0\), stop;
- compute the derivatives \(c^{-1}g\) for every letter \(c\) and test them for zeroness;
- if at least two are nonzero, stop;
- otherwise precisely one is nonzero (since \(g(\varepsilon)=0\) and \(g\ne0\)); append its letter \(c\) to \(u\) and replace \(g\) by \(c^{-1}g\).

The support-prefix invariant is preserved because the empty coefficient and every other first-letter derivative vanish. The chosen derivative is still nonzero. At either stopping condition the current \(u\) is maximal, since the support has a word ending there or branches in at least two different next letters. Each non-stopping iteration increases \(|u|\) by one, while the invariant bounds this length by the length of any fixed nonzero word of \(f\). Therefore the algorithm terminates and gives the exact longest common prefix.

To obtain (1), let \(L\) be the longest common prefix of the nonzero support and let \(r\) be the length of its initial run of \(a\)'s, possibly zero. Every support word begins with \(a^r\), and not every word begins with \(a^{r+1}\). No degree \(s>r\) can satisfy the support condition. If \(s<r\), the word \(a^s b\) cannot begin with \(a^r\), so its coefficient vanishes; thus no smaller degree can satisfy the second condition. Consequently the **only** candidate is \(r\), and it exists exactly when \(f(a^r b)\ne0\) (with \(r>0\) if required by the convention). This proves Theorem 1, and also treats an all-\(a\) support: the same coefficient test rejects it.

Clemente [2, Definition of effective prevariety, Theorems 1–2] establishes the required derivative closure and equality computation for his concrete classes. In particular polynomial automata are effectively closed under left derivatives also directly from (2): replace \(x_0\) by \(p_c(x_0)\). For shuffle, infiltration and the more general special-product automata [3], their effective equivalence theorem and polynomial state transition semantics similarly supply the operations needed. We only use those existing constructions. There is no assumption of a finite-dimensional linear representation.

### A direct prefix test

An equivalent version useful for the complexity proof avoids computing every letter of a general common prefix. For a nonzero \(f\) over \(\{a,b\}\), define
\[
 r=\min\{ k\ge0 : f(a^k)\ne0\ \text{or}\ 
                      (a^k b)^{-1}f\ne0\}.
 \tag{4}
\]
Every finite word is either \(a^k\) or \(a^k b v\) for some \(k,v\), so the set is nonempty and its minimum is the largest mandatory leading run of \(a\)'s. Formula (1) is now equivalent to \(f(a^r b)\ne0\). If \(\Sigma\) contains additional letters, include their first-occurrence derivatives in (4); the same proof applies.

## 3. Sharp lower bound for polynomial automata

We reduce the binary polynomial-automaton zeroness problem to the relative-degree existence problem. The former is Ackermann-hard by Benedikt–Duff–Sharad–Worrell's Theorem 1 [4]; the fixed-binary-alphabet scope is also explicitly noted in Clemente's LICS 2026 paper [3, Remark 32]. Let \(g\) be an arbitrary series represented by such an ordinary polynomial automaton. Construct
\[
 F(w)=\mathbf1_{\{w=ab\}}
      +\begin{cases}
          g(v),&w=bbv,\\
          0,&\text{otherwise}.
        \end{cases}
 \tag{5}
\]
The two terms have disjoint supports by their initial letters, so no cancellation is possible between them, even for arbitrary signed rational values of \(g\).

If \(g=0\), the support is exactly \(\{ab\}\), and degree one exists. If \(g\ne0\), some support word starts with \(bb\), while \(ab\) remains a support word. Thus no positive degree is possible, since some support word starts with \(b\). Degree zero also fails, because \(F(b)=0\). In both cases (3) holds. Therefore
\[
       g=0\quad\Longleftrightarrow\quad
          F\text{ has relative degree one}
          \quad\Longleftrightarrow\quad
          F\text{ has a relative degree}.
 \tag{6}
\]

We spell out the realization of (5) to ensure that the reduction stays within the ordinary total polynomial model, without appealing to a broader finite-control model that might have different complexity. Add six one-hot Boolean-valued registers encoding the statuses
\(s_0,s_A,s_B,s_{AB},s_{BB},s_\bot\). Start in \(s_0\). Their updates are the linear one-hot transition maps of the six-state deterministic prefix recognizer:
- \(s_0\) goes to \(s_A\) on \(a\) and \(s_B\) on \(b\);
- \(s_A\) goes to \(s_{AB}\) on \(b\) and to \(s_\bot\) on \(a\);
- \(s_B\) goes to \(s_{BB}\) on \(b\) and to \(s_\bot\) on \(a\);
- \(s_{AB}\) goes to \(s_\bot\) on either letter;
- \(s_{BB}\) stays there on either letter and \(s_\bot\) stays there.

Let \(x\) be the original register vector of the automaton for \(g\), initially \(x_0\). The new polynomial update for an input letter \(c\) is
\[
        x'=(1-s_{BB})x+s_{BB}p_c(x),
\]
using the old phase flag in the simultaneous update. Hence \(x\) is untouched through the prefix \(bb\) and then executes the original maps on its suffix; elsewhere its values are irrelevant. The output polynomial is
\[
             \gamma'(x,s)=s_{AB}+s_{BB}\gamma(x).
\]
All maps are total rational polynomials, the original polynomial description is enlarged only polynomially, and the alphabet remains exactly binary. In particular no operation tests whether a non-Boolean rational register value vanishes. This proves (5) by a direct induction on input length. The lower bound from (6) follows with a polynomial-time many-one reduction; it also proves the promised fixed-degree-one hardness.

## 4. Matching upper bound without nested Ackermann calls

An effective decision algorithm already follows from Section 2, but a naive complexity analysis using repeated zeroness queries on newly derived automata could overstate the upper bound. For example, the initial vectors after a very long prefix might themselves have enormous bit lengths, and substituting those lengths into another Ackermann bound is not justified. Instead we use one prefix-independent suffix bound on the original input.

### 4.1. The global ideal stabilization bound

For the given polynomial automaton (2) define
\[
 I_k=\left\langle \gamma\circ p_w: |w|\le k\right\rangle
                    \ \subseteq \mathbb Q[X_1,\ldots,X_m].
 \tag{7}
\]
These are exactly the increasing output-observation ideals used by Benedikt–Duff–Sharad–Worrell [4, Section V, Theorem 3]. The sequence stabilizes by Hilbert's basis theorem. The equality \(I_k=I_{k+1}\) implies that all future ideals agree, because \(I_{k+1}\) is generated by \(I_k\) and its pullbacks under the finitely many letter update maps, each a ring homomorphism. Thus at a stabilization index \(N\),
\[
 \forall x\in\mathbb Q^m:\quad
 [\,\gamma(p_w(x))=0\text{ for every }|w|\le N\,]
   \quad\Longleftrightarrow\quad
 [\,\gamma(p_w(x))=0\text{ for every }w\,].
 \tag{8}
\]
The quantifier over every starting vector is important. Indeed evaluation at any \(x\) is a ring homomorphism, so vanishing on generators of \(I_N\) is equivalent to vanishing on the entire ideal, which contains every future output polynomial. Conversely, full vanishing clearly gives the finite conditions. This is the same global observation ideal, independent of the initial vector.

The cited authors' Section V (Theorems 2–4) supplies an Ackermannian upper bound on this stabilization index as a function of the original dimension and degree bound, using their controlled-chain length argument. It is a bound on the ideals, **not** merely on a shortest witness from the particular starting point \(x_0\). Their proof of Theorem 4 then tests output on all words up to that bound to establish Ackermann membership of zeroness. We use precisely this prior stabilization estimate. Equivalently choose any explicit upper bound \(N_*\ge N\) given by that argument. The degree of a composition grows at most exponentially in word length in the fixed input degree bound, as in their proof; no newly computed prefix coordinates enter the bound. Below we use \(N_*\), abbreviated to \(N\).

For clarity on resources, in the fast-growing hierarchy convention of [4], this length bound is bounded by an Ackermann function of a primitive-recursive function of the original input length. Enumerating finitely many words of lengths at most \(2N+1\) and evaluating the rational polynomial updates exactly has overhead at most a fixed primitive-recursive function of \(N\) and the original input size. Such a fixed overhead preserves the Ackermann upper-bound class: enlarging the primitive-recursive argument of \(F_\omega\) absorbs a fixed finite-level fast-growing function applied to its output, by domination of the increasing finite levels in the diagonal Ackermann definition. This is the same resource accounting used for enumeration and evaluation of words up to \(N\) in [4], with only a constant-factor length increase.

### 4.2. Finite prefix and suffix enumeration

First check whether every word of length at most \(N\) has coefficient zero. By (8) with \(x=x_0\) this decides zeroness. If zero, no degree exists.

Otherwise some support word has length at most \(N\). Thus the number \(r\) in (4) is at most \(N\). For each \(0\le k\le N\), test
\[
 f(a^k)\ne0,\qquad
 \exists v,\ |v|\le N:\ f(a^k b v)\ne0 .
 \tag{9}
\]
By (8) applied to the starting vector \(x=p_{a^kb}(x_0)\), the latter finite existential test is exactly equivalent to \((a^k b)^{-1}f\ne0\). We need not treat that large vector as the input to a separate zeroness solver. We evaluate the output of the **original automaton** on the concatenated word \(a^kbv\) of length at most \(2N+1\).

The least \(k\) for which either test in (9) holds equals (4); at least one exists. Test \(f(a^k b)\ne0\) for this unique candidate, and, if positive degree required, \(k\ge1\). This decides existence and outputs the degree. Its runtime consists of the original uniform length bound and the single finite enumeration of original-automaton evaluations just discussed. Hence it lies in the same Ackermann class as the zeroness algorithm of [4], proving the matching upper bound.

To obtain the full longest common prefix after a nonzeroness test, use the algorithm in Section 2 but decide each derivative test by (8) enumerating suffixes of length at most the same original \(N\). The prefix has length at most \(N\), so all total evaluation words still have length at most \(2N+1\). This proves the stated computation guarantee. No Ackermann-time claim relies on repeatedly composing the cost of independent zeroness computations on enlarged inputs.

## 5. Relation to the original rational question and scope

For a rational series represented linearly as \(f(w)=u A_w v\) with \(n\)-dimensional state space, the usual reachable-column span is spanned by \(A_wv\) for \(|w|<n\). Thus one may implement (4) by finite linear-algebra support tests for \(k<n\) and check \(f(a^k b)\). This is the elementary finite-dimensional specialization of the general algorithm; the original problem of Clemente and its fine-grained complexity were already handled in [1]. We do not repackage that rational result as new.

Theorem 2 shows that the nonlinear extension is genuinely different in computational complexity, despite sharing the same formal support definition. The only degree that might exist in the lower-bound family is known in advance. This quantitative separation from polynomial-time rational methods is independent of the subtle question of whether minimization of nonlinear representations is possible.

The effective-prevariety part uses only effective derivatives and zeroness. More specialized upper/lower bounds for shuffle or infiltration automata are not asserted here; their different representation operations can affect complexity, and the ordinary polynomial model has the closest established uniform output-ideal length bound needed above. No unconditional result about zero testing for arbitrary real analytic or rational-function update systems is claimed.

## References

[1] Zixuan He, *Short witnesses and rank tests for the relative degree of a rational series*, WRS-P012410 v1 (December 24, 2026), actual primary PDF https://worldresearchstate.com/research/papers/WRS-P012410/v/1/paper.pdf . The paper answers Clemente's rational problem, including a finite degree bound, violation witnesses and refined complexity for linear representations. Its stated scope excludes succinct nonlinear models. Full rational attribution is mandatory; Sections 1 and 5 above use it only as prior context, not a theorem claimed anew.

[2] Lorenzo Clemente, *The commutativity problem for effective varieties of formal series, and applications*, arXiv:2503.21697v2 (May 16, 2025), https://arxiv.org/pdf/2503.21697v2 . Actual §I defines effective prevarieties with left/right derivatives, and Theorem 2 proves this property for polynomial, shuffle and infiltration automata. Our Theorem 1 uses their existing closure/equivalence results. His exact source open question is Automata.Exchange 25.3, July 1, 2025, https://automata.exchange/25.3-relative-degree-for-rational-series/ .

[3] Lorenzo Clemente, *Commutative Algebras of Series*, LICS 2026, DOI 10.4230/LIPIcs.LICS.2026.29, https://drops.dagstuhl.de/storage/00lipics/lipics-vol380-lics2026/html/LIPIcs.LICS.2026.29/LIPIcs.LICS.2026.29.html . Actual Section 5(D), Lemma 31 and Remark 32 give decidable equivalence for special-product automata and credit binary Hadamard/poly-automata zeroness Ackermann-completeness. We do not claim those results as new.

[4] Michael Benedikt, Timothy Duff, Aditya Sharad, James Worrell, *Polynomial automata: zeroness and applications*, LICS 2017, 1–12, DOI 10.1109/LICS.2017.8005101, https://ora.ox.ac.uk/objects/uuid%3Af341421b-2130-42d7-bb21-52442bad0b80 . Primary author manuscript also indexed at https://www.mimuw.edu.pl/~sl/teaching/21_22/JAiO-II/LITERATURA/poly-aut.pdf . Actual Theorem 1 gives Ackermann hardness of zeroness, Section V Theorem 3 defines and bounds stabilization of (7) using Theorem 2's length-function estimate, and Theorem 4 gives Ackermann membership. We use those exact prior tools, not a new general zeroness algorithm. The new point is the relative-degree reduction in both directions, with the upper bound reusing the original global observation ideal to avoid unjustified composition of Ackermann computations.

The contemporary rational-series result [1] is stronger than the finite-dimensional specialization given here. In the nonlinear polynomial-automaton literature inspected, the established zeroness and commutativity/effective-prevariety results [2–4] do not give the relative-degree complexity classification in Theorem 2.
