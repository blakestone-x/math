# Sharp second-order adjacency and distance spectral gaps in terms of the Dilworth width of cographs

## Abstract

Cographs have no adjacency eigenvalues in \((-1,0)\), and no distance eigenvalues in \((-2,-1)\) when connected. The wider uniform gaps valid for threshold graphs do not extend to all cographs. We give a different, quantitatively sharp statement: for every \(w\ge4\), the ordinary adjacency spectrum of every cograph of Dilworth number at most \(w\) avoids the two adjacent intervals \((0,g_w]\) and \([-1-g_w,-1)\), and the distance spectrum of every connected such cograph avoids \([-2-g_w,-2)\), where
\[
                         g_w=\frac1{2w+1+4/w}.
\]
In each of these three positions the infimum gap over connected cographs of width at most \(w\) is \(1/(2w+1)+O(w^{-3})\), with explicit same-width connected examples. The second-order constant is thus also sharp. The proof bounds scalar cotree responses using a sharper width-one induction and the fact that the widths of nontrivial children add. The previously reported negative answer to the uniform all-cograph distance-gap problem is credited; the contribution here is its asymptotically exact quantitative dependence on Dilworth width, including both adjacency sides. No exact finite-\(w\) extremizer or other matrix-gap classification is claimed.

## 1. Statements and actual source context

For a nonempty finite simple graph \(G\), let \(A=A(G)\) be its adjacency matrix, and, when connected, \(D=D(G)\) its usual distance matrix. A cograph is a \(P_4\)-free graph, equivalently obtained from singletons by disjoint union and join. Its Dilworth width \(w(G)\) is the maximum size of a set of incomparable vertices under the vicinal preorder \(u\preceq v\) defined by \(N(u)\subseteq N[v]\).

Mohammadian–Trevisan [MT] proved the classical cograph adjacency exclusion \((-1,0)\). Lou–Lin [LL] established the corresponding connected distance exclusion \((-2,-1)\), as well as their multiplicity bound. The all-threshold-graph stronger adjacency exclusion \([(-1-\sqrt2)/2,(-1+\sqrt2)/2]\setminus\{-1,0\}\) is Ghorbani's established 2018 theorem [Gh]. Manna–Mandal–Tura [MMT, Open Problem 14.2(i)] explicitly asks whether there is a uniform positive extension below \(-2\) of the distance-excluded interval over all connected cographs. The negative answer has already been reported by the Omega Institute's exact construction [OT]; we do not re-claim it. We strengthen the question by fixing the Dilworth width, obtaining the asymptotically exact distance extension and two linked adjacency extensions.

For integer \(w\ge1\), define the following infima over connected cographs with \(w(G)\le w\):
\[
\begin{split}
 \Delta_+(w)&=\inf\{\lambda:\lambda>0,\ \lambda\in\operatorname{spec}A(G)\},\\
 \Delta_-(w)&=\inf\{-1-\lambda:\lambda<-1,\ \lambda\in\operatorname{spec}A(G)\},\\
 \Delta_D(w)&=\inf\{-2-\mu:\mu<-2,\ \mu\in\operatorname{spec}D(G)\}.
\end{split}                                                            \tag{1}
\]
If a particular graph has no eigenvalue in the specified range it supplies no candidate to that set; our explicit examples below ensure all three sets are nonempty.

**Theorem 1.** For all \(w\ge4\), set
\[
              g_w=(2w+1+4/w)^{-1}.
\]
Every cograph \(G\) of width at most \(w\), including disconnected ones, satisfies
\[
 \operatorname{spec}A(G)\cap\big((0,g_w]\cup[-1-g_w,-1)\big)=\varnothing.
                                                                    \tag{2}
\]
For every connected such graph,
\[
             \operatorname{spec}D(G)\cap[-2-g_w,-2)=\varnothing.
                                                                    \tag{3}
\]
For every \(w\ge1\), the same exclusions hold with the weaker constant
\[
                        g'_w=(\sqrt{2w}+1)^{-2}.
                                                                    \tag{4}
\]
The latter makes no claim of optimality at small fixed widths. In particular the classical sharper threshold-graph gap at \(w=1\) is not replaced.

**Theorem 2.** All three functions (1) satisfy the same sharp two-term asymptotic as \(w\to\infty\):
\[
 \Delta_+(w)=\frac1{2w+1}+O(w^{-3}),\quad
 \Delta_-(w)=\frac1{2w+1}+O(w^{-3}),\quad
 \Delta_D(w)=\frac1{2w+1}+O(w^{-3}).
                                                                    \tag{5}
\]
Equivalently each is \((2w)^{-1}-(4w^2)^{-1}+O(w^{-3})\). Both the leading scale and the universal second-order coefficient are exact. The examples are connected cographs of precisely width \(w\), not examples with a hidden constant-factor increase in width.

This is an extension at the specified outer endpoints of the known gaps, not a claim about every other hole in the union of cograph spectra, nor about exact finite-\(w\) optimality. Our proof uses an elementary cotree scalar recursion of the sort already used in our preceding equality-classification work [C]; its quantitative inequalities and asymptotic examples are the contribution here.

## 2. The cotree width and scalar response

Use the canonical rooted cotree of a cograph, whose internal nodes are labeled \(0\) for disjoint union or \(1\) for join, alternating labels between internal parents and internal children. Every internal node has at least two children. A leaf represents one vertex. Let \(G_v\) be the graph at node \(v\), \(\alpha_v\in\{0,1\}\) its label when internal, and \(I(v)\) its set of non-leaf children. The width obeys
\[
                   w_v=\max\left(1,\sum_{u\in I(v)}w_u\right),
 \qquad w_v=1\ \text{at leaves}.                                    \tag{6}
\]
Indeed in a disjoint union the non-singleton child components are connected, and their nonempty open neighborhoods are disjoint, so every vertex of such a child is incomparable with every vertex of another such child. Within each component comparabilities are unchanged. Isolated singleton children are comparable to every vertex and to one another, and therefore add nothing to the width when nontrivial components are present. This proves the union recurrence. For join, the vicinal preorder reverses under complement because \(N_{\bar G}(u)=V\setminus N_G[u]\) and \(N_{\bar G}[u]=V\setminus N_G(u)\); hence width is invariant and the same formula follows. In particular all subtree widths are at most the full graph's width, an internal node with width one has at most one internal child, and when it has one such child it has at least one singleton child too. When an internal node has no singleton children, it necessarily has at least two internal children. These facts will be used explicitly.

For real \(\xi>0\), write the standard shifted matrix for a **join** internal node as \(A(G_v)-\xi I\), and for a **union** internal node as \(A(G_v)-\xi I-J\). This corresponds to the incoming shift of each nonroot node in its alternating cotree. A child leaf of a join has incoming shift \(-1\), so its matrix is \((-1-\xi)\); a child leaf of a union has incoming shift zero, matrix \((-\xi)\). Both are invertible.

For any invertible symmetric \(M\), define its response \(s(M)=\mathbf1^\top M^{-1}\mathbf1\). If each child shifted matrix is invertible, their direct sum \(M_0\) is invertible, with response \(S=\sum_{\text{children}}s(M_u)\). Adding \(\tau J\) is invertible iff \(1+\tau S\ne0\), by the determinant lemma, and its response is then
\[
                      s(M_0+\tau J)=\frac{S}{1+\tau S}.             \tag{7}
\]
This follows also by direct multiplication: \((M_0+\tau J)M_0^{-1}\mathbf1=(1+\tau S)\mathbf1\). If \(1+\tau S=0\), the nonzero vector \(M_0^{-1}\mathbf1\) lies in the new kernel.

The actual off-block adjacency entries at a node labeled \(\alpha\) are \(\alpha\), so for arbitrary incoming shift \(t\) its matrix has decomposition
\[
                  A(G_v)-\xi I+tJ
       =\bigoplus_{u\text{ child}}(A(G_u)-\xi I-\alpha J_u)
                  +(t+\alpha)J.                                  \tag{8}
\]
For standard join \(t=0,\alpha=1\), the update is \(\tau=+1\); all internal children are union with their standard shift \(-1\) and all singleton children have response \(-1/(1+\xi)\). For standard union \(t=-1,\alpha=0\), the update is \(\tau=-1\); all internal children are join with standard shift zero and all singleton children have response \(-1/\xi\). Hence the standard responses are
\[
                       s_J=\frac{S}{1+S},\quad
                       s_U=\frac{S}{1-S}.                        \tag{9}
\]
Throughout the exclusion proof we prove invertibility at every stage, so there is no unaddressed division at a singular child. The explicit resonance constructions in Section 5 likewise check child invertibility at the parameters used.

## 3. Uniform quantitative response bounds

### 3.1. All widths: a simple invariant interval

Fix an integer \(w\ge1\), set \(K=1+\sqrt{2w}>1\) and let
\[
                     c=\frac K{K+1}>\tfrac12,\qquad
                     M=\frac{2K}{K-1}>2.
\]
Then \(w M+K=2w+1+2\sqrt{2w}=(\sqrt{2w}+1)^2\). Suppose \(0<\xi\le g'_w=1/(wM+K)\). We claim that at every standard internal node of any tree of width at most \(w\), the shifted matrix is invertible and
\[
                   s_J\in(1,M],\qquad s_U\le-c<0.                \tag{10}
\]
Prove this bottom-up, using that the leaf responses are as in Section 2.

At a join, every singleton child has response \(-1/(1+\xi)\le-c\), since \(\xi\le1/K\). Every internal child is union and has response at most \(-c\) by induction. There are at least two children, so \(S\le-2c<-1\). In (9) the denominator is nonzero and \(s_J>1\), with upper bound \(2c/(2c-1)=M\). This is valid whether or not any child is internal.

At a union having no singleton children, there are at least two join children and their responses exceed one, so \(S>2\), its denominator \(1-S\) is nonzero, and \(s_U<-1\le-c\). If it has at least one singleton child, then it has at most \(w\) internal children by (6), and
\[
                  S\le wM-\xi^{-1}\le-K .
\]
This gives \(s_U\le-K/(1+K)=-c\), again invertible. This includes unions with no internal children; nothing requires a nonempty join-child set in this last argument. The induction proves (10).

### 3.2. Sharper invariant for \(w\ge4\)

Now assume \(w\ge4\) and
\[
                  0<\xi\le g_w=\frac1{2w+1+4/w}\le\frac1{10}.
\]
The following sharper invariants hold at every standard internal node of width \(\delta\) (where \(1\le\delta\le w\)):
\[
\begin{array}{ll}
\text{join, width }1:&1<s_J\le 2+2\xi+10\xi^2,\\
\text{join, width }\delta\ge2:&1<s_J\le 2\delta,\\
\text{union, width }1:&s_U\le-1+\xi+\tfrac32\xi^2,\\
\text{union with no singleton children}:&s_U<-1,\\
\text{union with a singleton child, width }\delta:&
s_U\le-\dfrac{K_\delta}{1+K_\delta},
\quad K_\delta=\xi^{-1}-(2+2\xi+10\xi^2)\delta .
\end{array}                                                        \tag{11}
\]
In all cases these matrices are invertible. Some union conditions overlap, and we prove both corresponding bounds. A key elementary inequality is
\[
 K_\delta\ge \frac{3}{2w}+2(w-\delta)>0.                            \tag{12}
\]
Indeed \(1/\xi\ge2w+1+4/w\) and \(2w\xi\le1,\ 10w\xi^2\le 5/(2w)\). Thus
\[
 K_w\ge 2w+1+4/w-2w-1-5/(2w)=3/(2w),
\]
and the difference \(K_\delta-K_w=(2+2\xi+10\xi^2)(w-\delta)\) is at least \(2(w-\delta)\).

We give all cases in the bottom-up proof of (11).

**Width-one union.** It has no more than one internal child, which if present is a join. If none is present it has at least two leaves and \(S\le-2/\xi\). Then
\(s_U=-1+(1-S)^{-1}\le-1+\xi/2\).
Otherwise there is exactly one join child, itself width one, and at least one singleton child. By induction,
\[
                     S\le 2+2\xi+10\xi^2-\xi^{-1}<0.
\]
Thus
\[
 s_U=-1+\frac1{1-S}
 \le -1+\frac{\xi}{1-\xi-2\xi^2-10\xi^3}
 \le -1+\xi+\tfrac32\xi^2 .                                      \tag{13}
\]
For the last inequality, the denominator is at least \(0.87\) when \(0<\xi\le0.1\), and
\[
 \frac{\xi}{1-\xi-2\xi^2-10\xi^3}-\xi
 =\frac{\xi^2(1+2\xi+10\xi^2)}{1-\xi-2\xi^2-10\xi^3}
 \le\frac{1.3}{0.87}\xi^2<\tfrac32\xi^2 .
\]
Both cases are invertible. A width-one union cannot have no singleton children, by (6).

**Width-one join.** If no internal child is present, all children are leaves, numbering at least two, and \(S\le-2/(1+\xi)<-1\). Then \(s_J\le2/(1-\xi)\le2+2\xi+10\xi^2\), by the geometric expansion or direct multiplication. If exactly one internal child is present, it is width-one union, and at least one singleton child is present too. Using (13) and \(-1/(1+\xi)\le-1+\xi\), their combined response is at most \(-2+2\xi+\frac32\xi^2<-1\), with any additional leaves making it lower. Hence \(1<s_J\le2+(2\xi+\frac32\xi^2)/(1-2\xi-\frac32\xi^2)\). For \(\xi\le0.1\), this is at most \(2+2\xi+10\xi^2\), since the excess over \(2+2\xi\) is
\[
 \frac{(11/2)\xi^2+3\xi^3}{1-2\xi-(3/2)\xi^2}
 \le\frac{5.8}{0.785}\xi^2<10\xi^2 .
\]
This proves the width-one join bound, including all leaf-only cases.

**Union of arbitrary width.** With no singleton child the argument in (10) applies: \(S>2\), \(s_U<-1\), and the node is invertible. When at least one singleton child is present, the sum of the widths of all internal children is at most \(\delta\) (equal to \(\delta\) if at least one is present). Summing the join upper bounds, each of which is at most \((2+2\xi+10\xi^2)\) times that child's width, and subtracting at least one \(\xi^{-1}\), gives \(S\le-K_\delta<0\). Hence \(s_U=S/(1-S)\le-K_\delta/(1+K_\delta)\), proving the final line of (11) also for unions already subject to the stronger width-one test above.

**Join of width \(\delta\ge2\).** There is at least one internal child, because with only singleton children one would have width one. If there are at least two internal children, each has width at most \(\delta-1\le w-1\). By (12) any such union child with singleton children has \(K_{\delta'}\ge2\), giving response at most \(-2/3\); a union child without singleton children has response \(<-1\). Thus at least two contributions are each at most \(-2/3\), and all others are negative; \(S\le-4/3<-1\), giving \(1<s_J\le4\le2\delta\).

If there is exactly one internal child, it has width \(\delta\) and there is at least one singleton child. For \(\delta<w\), (12) gives \(K_\delta\ge2\) at the child if it has singleton children, so in all cases that child has response at most \(-2/3\). Combining with a leaf response \(\le-1+\xi\) gives
\[
 S\le-1-\frac23+\xi\le-1-\frac1{2\delta-1}<-1
\]
because \(\xi\le0.1,\ \delta\ge2\). For \(\delta=w\), the child either has response \(<-1\) or its magnitude is at least \(3/(2w+3)\) by (12). The exact comparison
\[
          \frac3{2w+3}\ge\frac1{2w}+\frac1{2w-1}
                            \ge \xi+\frac1{2w-1}\quad(w\ge4)        \tag{14}
\]
holds: clearing positive denominators in the first inequality gives \(4w^2-16w+3\ge0\), valid at \(w=4\) and increasing thereafter. The second uses \(\xi\le1/(2w)\). Thus again \(S\le-1-1/(2\delta-1)\), giving \(1<s_J\le2\delta\), as this upper endpoint is exactly \(S/(1+S)\) evaluated at \(S=-1-1/(2\delta-1)\). All denominators are nonzero. This completes the induction of (11).

The essential improvement over a single common interval for all child responses is the factor \(\delta\) in the width-\(\delta\) join bound and the separate sharp width-one expansion. These yield \(\xi^{-1}=2w+1+O(w^{-1})\) rather than \(2w+O(\sqrt w)\).

## 4. Passing the standard recursion to the three actual spectral exclusions

The response proof so far used standard incoming shifts of internal nodes. Consider a full cograph. If its root is a singleton, its adjacency eigenvalue is zero and the assertion about positive \(\xi\) is immediate; the matrix \(A-J\) has eigenvalue \(-1\), so no positive \(\xi\) there either. For an internal root, obtain its child blocks exactly as in the standard update (8), so the proved internal-child invertibility remains valid.

For \(A(G)-\xi I\), a join root uses its standard update \(+1\) and a union root uses update zero (its matrix is simply the direct sum of its child blocks). Both are invertible under either range in Section 3. Thus no positive adjacency eigenvalue lies at or below the obtained gap.

For \(A(G)-J-\xi I\), a union root uses its standard update \(-1\) and a join root update zero. Again both are invertible. But by complementation
\[
              A(\bar G)-(-1-\xi)I=J-A(G)+\xi I
                                  =-(A(G)-J-\xi I) .               \tag{15}
\]
The complement is still a cograph of the same width. Consequently no adjacency eigenvalue lies in the mirror interval immediately below \(-1\), with the same gap.

For the distance case take \(G\) connected. For a singleton \(D=0\) and there is no issue. For every other connected cograph the root is a join, and its diameter at most two implies exactly \(D=2J-2I-A\). The proposed distance eigenvalue \(\mu=-2-\xi\) would require
\[
                      D-\mu I=-(A-2J-\xi I)
\]
singular. Here the join root has incoming shift \(t=-2\), hence update \(\tau=-1\) in (8), rather than its standard \(+1\). Every child shifted matrix is invertible, and their responses are all strictly negative: the internal children are union, with the bounds in (10) or (11), while singleton children have response \(-1/(1+\xi)\). Therefore \(S<0\), and \(1-S>0\); the actual root update is invertible by (7). This proves the distance exclusion (3) and its weaker all-width form (4). The endpoints are included because the invariants used only closed inequalities for the positive input \(\xi\), with strict avoidance of every dangerous denominator at its derived bounds. Theorem 1 is proved.

## 5. Exact same-width constructions and second-order sharpness

Fix \(w\ge4\) for the asymptotic formulas, and set
\[
                C_w=K_1\sqcup wK_2,\qquad X_w=K_1\vee C_w,\qquad
                Y_w=X_w\sqcup K_1,\qquad Z_w=K_1\vee Y_w .
\]
The union \(C_w\) has exactly \(w\) nontrivial components, each an edge of width one; its isolated singleton adds nothing to width. Adding a universal vertex or an isolated singleton preserves the width of any nonempty graph, either by (6) after merging cotree labels or directly by comparability, and taking complement preserves it. Thus \(X_w,\bar Y_w,Z_w\) are all **connected** cographs of width exactly \(w\): \(X_w\) and \(Z_w\) have a universal apex, and \(\bar Y_w\) is connected since \(Y_w\) is a disjoint union of two nonempty graphs. These are the three witness families.

### 5.1. A small positive adjacency eigenvalue

Consider first \(X_w\). On its apex write the unknown eigenvector coordinate as \(1\); on the isolated singleton of \(C_w\) its coordinate is \(1/\xi\), and on each vertex of each edge of \(C_w\) its coordinate is \(1/(\xi-1)\). The apex adjacency equation is exactly
\[
                        \xi=\frac1\xi+\frac{2w}{\xi-1}.          \tag{16}
\]
On \((0,1)\) the function \(\xi-1/\xi-2w/(\xi-1)\) is continuous strictly increasing, with limits \(-\infty,+\infty\) at the two endpoints. Thus it has a unique root \(x_w\in(0,1)\), giving an actual eigenvector as specified. Rewriting gives
\[
       \frac1{x_w}=\frac{2w}{1-x_w}+x_w,\qquad x_w<\frac1{2w}.
                                                                    \tag{17}
\]
This eigenvalue is the first positive eigenvalue: the vertex differences within each edge give eigenvalue \(-1\), and differences of equal coordinates on different edges give eigenvalue \(1\). On the residual three-dimensional quotient (apex, isolated vertex, equal edge-vertex amplitudes), an eigenvalue in \((0,1)\) must have nonzero apex coordinate, since if the apex is zero both other coordinates vanish by their own eigen-equations. It must therefore solve (16), proving uniqueness of any eigenvalue in that open interval. Zero is not an eigenvalue: zero at the isolated vertex's eigen-equation forces the apex coordinate zero, then the edge eigen-equations force all edge coordinates zero, and finally the apex equation forces the isolated coordinate zero. This argument also excludes eigenvectors outside the displayed quotient at zero by the listed local eigenvalues. Finally the coordinate sum of the eigenvector at \(x_w\), using (16), is \(1+x_w\ne0\).

The lower bound already proved gives \(x_w>g_w\); combining it with \(x_w<1/(2w)\) yields \(x_w\sim1/(2w)\) and \(2w x_w=1+O(1/w)\). Expanding (17) without any uncontrolled small error,
\[
                1/x_w=2w+2w x_w+O(w x_w^2)+x_w
                      =2w+1+O(1/w).                             \tag{18}
\]
Thus \(x_w=1/(2w+1)+O(w^{-3})\), proving the needed upper estimate for \(\Delta_+\).

### 5.2. A response used in both remaining sharp examples

Write
\[
 s_X(\xi)=\mathbf1^\top(A(X_w)-\xi I)^{-1}\mathbf1,\qquad
                   0\le\xi<x_w.
\]
By the preceding eigenvalue analysis this is well-defined and finite on \([0,x_w)\). The derivative on \((0,x_w)\) is \(\mathbf1^\top(A(X_w)-\xi I)^{-2}\mathbf1>0\), so it is strictly increasing. Its limit as \(\xi\uparrow x_w\) is \(+\infty\): the contribution of the \(x_w\)-eigenspace to its spectral-resolvent representation is a positive weight divided by \(x_w-\xi\), since the eigenvector just found has nonzero coordinate sum; all other terms remain finite. It follows that
\[
                      T(\xi)=s_X(\xi)-1/\xi
\]
is strictly increasing continuously from \(-\infty\) to \(+\infty\) on \((0,x_w)\).

The explicit internal response formula on that interval is also useful. The standard union \(C_w\) has one singleton leaf and \(w\) join nodes each consisting of two leaves. Each edge has response \(2/(1-\xi)\) in its adjacency shift (this can be read on its all-ones eigenvector). Hence the standard union pre-response and response are
\[
                  S=\frac{2w}{1-\xi}-\frac1\xi,\qquad
                  r=\frac{S}{1-S}.                             \tag{19}
\]
The standard join \(X_w\), including its additional singleton apex, has pre-response
\[
                     h=-\frac1{1+\xi}+r,\qquad s_X=\frac h{1+h}.
                                                                    \tag{20}
\]
All expressions are legitimate on \((0,x_w)\). To see this directly, \(S\) is strictly increasing in \(\xi\) and equals \(-x_w<0\) at \(x_w\) by (16). Thus \(S<-x_w<0\) before it; \(1-S>0\). At \(x_w\), \(r=-x_w/(1+x_w)\) and \(h=-1\); both terms forming \(h\) are increasing, so \(h<-1\) for \(0<\xi<x_w\). Therefore no child inverse or root inverse used in (19),(20) is singular there. In particular \(s_X>1\) on this interval.

### 5.3. An adjacency eigenvalue just below \(-1\)

On \(Y_w=X_w\sqcup K_1\), the matrix \(A(Y_w)-J-\xi I\) has the standard union decomposition: its child adjacency blocks \(A(X_w)-\xi I\) and \((-\xi)\) are invertible for \(0<\xi<x_w\), and its rank-one update coefficient is \(-1\). Its pre-response equals \(T(\xi)\). By strict monotonicity above, there is a unique \(y_w\in(0,x_w)\) with \(T(y_w)=1\). At this value the determinant factor \(1-T(y_w)\) vanishes, so \(A(Y_w)-J\) has an actual eigenvalue \(y_w\). Formula (15) gives the actual adjacency eigenvalue \(-1-y_w\) of the connected complement \(\bar Y_w\).

The exclusion in Theorem 1 forces \(y_w>g_w\). Since \(y_w<x_w<1/(2w)\), \(y_w\sim1/(2w)\) and \(2w y_w=1+O(1/w)\). At this value \(s_X(\xi)=1/\xi+1\). Inverting (20) (the value \(s_X>1\) is finite) gives
\[
                   h=\frac{s_X}{1-s_X}=-1-\xi .
\]
Thus \(r=h+1/(1+\xi)=O(\xi)\), a negative quantity tending to zero. Inverting (19) gives \(S=r/(1+r)=O(\xi)\) for small \(\xi\). Substituting the expression for \(S\) in (19), at \(\xi=y_w\) this says
\[
                       \frac1{y_w}=\frac{2w}{1-y_w}+O(y_w)
                                   =2w+1+O(1/w).                \tag{21}
\]
The last equality uses \(2w y_w=1+O(1/w)\) and the expansion as in (18). This proves the matching second-order upper estimate for \(\Delta_-\) without taking two disjoint copies of a width-\(w\) graph.

### 5.4. A distance eigenvalue just below \(-2\)

The outer join \(Z_w=K_1\vee Y_w\) has two children, \(Y_w\) with incoming shift \(-1\) and its added singleton with shifted response \(-1/(1+\xi)\). For the matrix \(A(Z_w)-2J-\xi I\), its root update coefficient is \(-1\) as in Section 4. For any \(0<\xi<x_w\) with \(T(\xi)\ne1\), the first child's shifted matrix \(A(Y_w)-J-\xi I\) is invertible, with response
\[
                              \frac{T(\xi)}{1-T(\xi)}.
\]
The outer pre-response equals one precisely when
\[
       \frac{T(\xi)}{1-T(\xi)}-\frac1{1+\xi}=1
                   \quad\Longleftrightarrow\quad
             T(\xi)=\frac{2+\xi}{3+2\xi}.                       \tag{22}
\]
The right side is continuous decreasing in \(\xi>0\), strictly between zero and one. Since \(T\) increases from \(-\infty\) to \(+\infty\) on \((0,x_w)\), a unique root \(z_w\) exists in that interval. In particular \(T(z_w)<1\), so the child shifted matrix really is invertible: its determinant factor \(1-T(z_w)\) is nonzero. The second child is also invertible, and the full outer rank-one update has a zero determinant factor because its pre-response equals one. Consequently \(A(Z_w)-2J\) has the exact eigenvalue \(z_w\), and \(D(Z_w)\) has the exact eigenvalue \(-2-z_w\). This is a connected cograph with width \(w\) as above.

Again \(g_w<z_w<x_w<1/(2w)\) from the lower exclusion and the construction, so \(z_w\sim1/(2w)\) and \(2w z_w=1+O(1/w)\). At the solution (22),
\[
                s_X(\xi)=\xi^{-1}+(2+\xi)/(3+2\xi).
\]
It follows from (20) that \(h=s_X/(1-s_X)=-1+O(\xi)\), whence \(r=h+1/(1+\xi)=O(\xi)\); from (19), \(S=r/(1+r)=O(\xi)\). These inversions are legitimate for small \(\xi\) because \(s_X>1\) and \(r\to0\). Exactly as in (21),
\[
                         1/z_w=2w+1+O(1/w).                    \tag{23}
\]
We have proved the matching upper bound for \(\Delta_D(w)\) with no uniform width loss.

Combining (18),(21),(23) with the lower bound \(g_w=1/(2w+1+4/w)=1/(2w+1)+O(w^{-3})\) proves (5) for all three infima. In particular the uniform left gap below \(-2\) over all connected cographs is zero, as already reported in [OT], and its optimal bounded-width analogue decays to zero at the stated precise rate.

## 6. Sources, distinctions and audit status

[MT] A. Mohammadian and V. Trevisan, *Some spectral properties of cographs*, Discrete Mathematics 339 (2016), 1261–1264, DOI 10.1016/j.disc.2015.11.005, actual article https://www.sciencedirect.com/science/article/pii/S0012365X15004045 . Theorem 5 is the classical adjacency exclusion \((-1,0)\), not a new claim.

[Gh] Ebrahim Ghorbani, *Eigenvalue-free interval for threshold graphs*, arXiv:1807.10302, actual https://arxiv.org/abs/1807.10302 , gives the larger fixed threshold interval with endpoints \((-1\pm\sqrt2)/2\). His *Cographs: Eigenvalues and Dilworth Number*, arXiv:1803.00246v2, https://arxiv.org/html/1803.00246v2 , treats the nontrivial multiplicity and the vicinal width. Both are antecedents. Our \(w=1\) estimate is not meant to improve his sharp threshold result.

[LL] Zhenzhen Lou and Huiqiu Lin, *Distance eigenvalues of a cograph and their multiplicities*, Linear Algebra and its Applications (2021), actual article https://www.sciencedirect.com/science/article/pii/S002437952030389X . The abstract and [MMT, Theorems 6.4 and 6.5] directly credit the classical gap \((-2,-1)\) and nontrivial distance multiplicity bound.

[MMT] Pallabi Manna, Santanu Mandal and Fernando C. Tura, *The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix*, arXiv:2611.06981v1, November 4, 2026, actual https://arxiv.org/html/2611.06981v1 . Section 14, Open Problem 14.2(i) poses the all-width uniform extension below \(-2\). Section 6.1 recalls the known threshold and cograph distance intervals. We address the stronger quantified question at every width and do not claim to be first to answer its unquantified unrestricted form.

[OT] Omega Institute, *The distance spectrum of connected cographs has no uniform left gap at −2*, actual https://the-omega-institute.github.io/trureturing-mdbook/Problems/manna-mandal-tura-2026-cograph-distance-left-gap.html . The earlier kernel-checked negative answer to [MMT, OP14.2(i)] is explicitly credited. Its actual Route gives precisely the family \(X_r=K_1\vee(K_1\sqcup rK_2)\) (also the survey's r=3 example), with distance quotient shifted determinant \((t+1)(t-1)(t-3)+(6-4t)rt\), \(t=\mu+2\), and locates a negative root in \((-1/r,0)\). This formula already implies a width-scale upper bound with leading constant \(1/2\) by expansion: writing \(t=-x\) gives \(3+x-3x^2-x^3-6rx-4rx^2=0\) and hence \(x=1/(2r)-1/(12r^2)+O(r^{-3})\). We make no first claim for this family, the absence of a width-independent gap, or this leading-order upper bound. Our exact lower bound for all width-bounded graphs and the sharper second-order upper constructions \(\bar Y_w,Z_w\) establish (5). The related *Eccentricity eigenvalue density of connected cographs* actual https://the-omega-institute.github.io/trureturing-mdbook/Problems/manna-mandal-tura-2026-cograph-eccentricity-density.html reports a related family based on a universal vertex joined to singletons and edges. We acknowledge that close family precedent; our new matching lower bound and response-based second-order estimates, not a claim of first use of that type of cograph, are the main contribution.

[C] Blake Stone, *Exact cotree equality criteria for the Dilworth multiplicity bound of cographs*, January 2, 2027, preceding companion, immutable https://github.com/blakestone-x/math/tree/f909ff167ebbf63c96b9bc33670dac58f0560829/Graph-Theory/MannaMandalTura-LouLin-Ghorbani-CographDilworthMultiplicity-ExactCotreeEqualityForAllRankOneShifts-20270102 . It supplies the full singular rank-one cotree response and equality classification, crediting Ghorbani–Lou–Lin–Li–Wang–Brunetti and our earlier heterogeneous-potential universal sensor result. Its scalar nonsingular update is rederived above. The present new ingredient is the sharp width-dependent quantitative induction, plus the exact gap-matching response constructions. No claim about the previous equality classification is counted twice.

The mathematical proof uses only elementary scalar inequalities, exact matrix identities, and cotree structure. It does not claim exact finite-width infima, Seidel or eccentricity gap refinements, full spectral density, or any restriction on eigenvalue gaps far from the named endpoints. Independent cold mathematical audits by comb_0740 (29,752-byte mathematical core) and prior_0740 (30,344-byte attribution-integrated manuscript) both reconstructed the proof with no gap. Fresh 03:10 UTC live WRS 14,045 / AIRR 5,322 records and targeted current source gate: actual WRS-P007109 addresses creation-sequence Seidel and eccentricity gaps, not the width-dependent ordinary adjacency/distance theorem. Direct [OT] prior is credited above. Own latest canonical recursive tree 7b5a7353619573a5eb26cb0b33e5a822d0d1a930 broad cograph spectral density/gaps/Seidel/distance/eccentricity and Lou–Lin/Manna–Mandal zero except adjacent Ghorbani sensor result at 82f52b38 (multiplicity, not gaps). Director final independent cold audit of the complete 31,249-byte manuscript likewise reconstructed the full width recurrence, both invariant constants, all three matrix conversions and exact matching second-order constructions with no gap. Final frozen mathematical and prior receipts complete.
