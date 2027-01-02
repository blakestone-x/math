# Generalized adjacency spectral determination of threshold graphs: every rational exterior parameter fails, with an exact four-run classification and infinitely many interior collisions

Blake Stone — January 2, 2027.

## Abstract

The recent threshold-graph survey asks for a structural explanation of spectral determination across graph matrices. We consider the entire continuous generalized-adjacency family \(A+sJ\). Every rational parameter \(s\notin[-1,0]\) has explicitly constructible nonisomorphic connected threshold graphs with the same spectrum, at infinitely many orders in an explicit arithmetic progression. We classify all such coincidences among connected threshold graphs with at most four canonical twin classes for \(s\ne-1,-1/2,0\), and prove that no coincidence in this class is possible for \(-1<s<0\), \(s\ne-1/2\). For each exterior rational parameter we also obtain the exact collision-bucket census and minimum order within this class. This is a single exact rational-parameter theorem, including the distance-matrix case \(s=-2\), rather than separate matrix identities. At irrational parameters spectral determination is the known consequence of the generalized characteristic polynomial and the adjacency determination theorem; the much stronger recent generalized spectral closedness of threshold graphs is expressly credited. At \(s=-1/2\), Seidel-cospectral threshold graphs were already known. We also give an elementary complete reconstruction of threshold graphs from the **maximum-endpoint** eccentricity spectrum used explicitly in the survey, and distinguish relative to threshold graphs from arbitrary cograph mates. We additionally construct connected collisions at every interior parameter $s=-R/(R+1)$ for integers $R\ge2$, and disconnected complementary collisions. The conventional minimum-endpoint eccentricity question and the complete rational interior collision set remain unresolved here.

## 1. Exact statements and scope

Let \(A_G\) be the adjacency matrix of a simple graph G, and \(J\) its all-ones matrix. A threshold graph is uniquely represented by its vertex creation sequence, with the first bit conventionally zero, and subsequent zero/one bits indicating respectively an isolated or a dominating new vertex. Let
\[
 \mathcal T(a,b,c,d)=(0^a,1^b,0^c,1^d)
\]
denote a connected threshold graph of order \(a+b+c+d\), where \(a\ge2,b,c,d\ge1\) are integers. The first isolated run has size at least two, so these are genuine four-run graphs, not three canonical twin classes encoded using a first singleton. Distinct tuples determine nonisomorphic graphs.

**Theorem 1 (all rational exterior parameters).** For every rational \(s\notin[-1,0]\), there are distinct connected threshold graphs \(G,H\) with identical \(A+sJ\) spectra at infinitely many orders. More precisely, choose relatively prime positive integers \(c_0,d_0\) with
\[
                     s=\frac{d_0}{c_0-d_0}.
\tag{1}
\]
This is possible for every stated parameter: for \(s=p/q>0\) in lowest terms take \(d_0=p,c_0=p+q\), and for \(s=-p/q<-1\) take \(d_0=p,c_0=p-q\). For every integer \(k\ge2\), the pair
\[
 \mathcal T(kc_0+1,kd_0,c_0,d_0),\qquad
 \mathcal T(c_0+1,d_0,kc_0,kd_0)
\tag{2}
\]
has common order \(1+(k+1)(c_0+d_0)\), is nonisomorphic, and is \(A+sJ\)-cospectral.

**Theorem 2 (complete genuine four-run collision criterion).** Let \(s\in\mathbb R\setminus\{-1,-1/2,0\}\). Distinct graphs \(G=\mathcal T(a,b,c,d)\) and \(H=\mathcal T(A,B,C,D)\) are \(A+sJ\)-cospectral if and only if there is a positive rational \(r\ne1\) with
\[
 \begin{gathered}
 b+d=B+D,\qquad b\ne B,\qquad c=rB,\quad C=rb,\\
                  a=rD+1,\qquad A=rd+1,\qquad s=\frac1{r-1},
 \end{gathered}
\tag{3}
\]
subject to the stated positive integer run lengths. In particular there are no such collisions for any \(-1<s<0\), \(s\ne-1/2\). The result alone concerns genuine four-run graphs; the subsequent Theorem 2b extends the exclusion and classification to all connected threshold graphs with at most four canonical twin classes. We do not exclude collisions involving a graph with more than four such classes.

The proof uses only elementary determinant identities, a two-dimensional update, and the ordinary first two spectral moments. We credit the classical Johnson–Newman generalized-adjacency dependence on the rank-one parameter, the established adjacency spectral reconstruction theorem for threshold graphs [LMT], and [D] on their distance-cospectrality. The survey [MMT] Open Problem 15.6 asks for a structural or algebraic criterion explaining spectral determination across the matrices studied there. Since \(D=2J-2I-A\) on connected threshold graphs, the special case \(s=-2\) of our theorem is distance-cospectrality, which was already known; since \(S=J-I-2A\), \(s=-1/2\) is the established Seidel-cospectrality case. The new result is the complete rational exterior family and sharp genuine-four-run parametrization, not first cospectrality for either of those named matrices.

## 2. A normalized two-dimensional determinant update

For a graph on \(n\) vertices, let
\[
 f(z)=\det(zI-A),\qquad
 g(z)=\mathbf1^T\operatorname{adj}(zI-A)\mathbf1,\qquad
 y(z)=f(z)+g(z).
\]
These polynomials have integer coefficients, and \(c(z)=g(z)/f(z)\) is the coronal where the inverse exists. The matrix determinant lemma gives the characteristic polynomial of the generalized adjacency matrix:
\[
                    \det(zI-A-sJ)=f(z)-s g(z)=(1+s)f(z)-s y(z).
\tag{4}
\]
All identities below are polynomial identities or identities of rational functions; no value at a pole is used as an inverse. For the empty graph use \(f=1,g=0\).

Append a vertex joined to every previous vertex with weight \(w\in\{0,1\}\) (zero means adding an isolate). The new determinant and coronal numerator satisfy
\[
             f'=z f-w^2g,\qquad
             g'=f+(z+2w)g .
\tag{5}
\]
For the first identity take the Schur complement of \(zI-A\) in the enlarged matrix. For the second, the new coronal is
\(c'=c+(1+w c)^2/(z-w^2 c)\), obtained by solving the two block equations for the inverse applied to the all-ones vector. Multiplying by \(f'=f(z-w^2c)\) gives (5), with the \(w^2g^2/f\) terms canceling.

In coordinates \((f,y)\), a zero-bit update is
\[
                  (f,y)\mapsto(zf,\ zy+f),
\]
and a one-bit update is
\[
              (f,y)\mapsto((z+1)f-y,\ (z+1)y).
\]
In a sequence with Z zero bits and O one bits, normalize both coordinates by \(z^Z(z+1)^O\). Set the two formal rational functions
\[
                         u=z^{-1},\qquad v=(z+1)^{-1}.
\]
Then an entire zero run of length a is the shear \((f_*,y_*)\mapsto(f_*,y_*+a u f_*)\), and an entire one run of length b is \((f_*,y_*)\mapsto(f_*-b v y_*,y_*)\), where stars denote these normalized coordinates. This follows by repeated application of the corresponding unipotent shear. Starting from \((1,1)\) for the empty graph and applying the four shears gives, for \(\mathcal T(a,b,c,d)\) with \(Z=a+c,O=b+d\),
\[
 \begin{split}
 f_*&=1-(b+d)v-[ab+d(a+c)]uv
                 +bcd\,uv^2+abcd\,u^2v^2,\\
 y_*&=1+(a+c)u-bc\,uv-abc\,u^2v .
 \end{split}
\tag{6}
\]
For example, after the initial two runs the coordinates are \(1-bv-abuv\) and \(1+au\). The next zero run adds \(cu\) times the first coordinate to the second; the final one run subtracts \(dv\) times this second coordinate from the first. This directly verifies every term and sign of (6).

In particular the generalized polynomial (4) factors as \(z^{Z-2}(z+1)^{O-2}\) times the degree-four polynomial
\[
 P_s(z)=z^2(z+1)^2\bigl((1+s)f_*(z)-s y_*(z)\bigr).
\tag{7}
\]
This is a convenient polynomial normalization even in special cases where the degree-four factor itself has a trivial eigenvalue.

## 3. Exact necessity and sufficiency for four runs

Suppose \(G=\mathcal T(a,b,c,d)\) and \(H=\mathcal T(A,B,C,D)\), with \(a,A\ge2\), are cospectral for \(A+sJ\) and \(s\notin\{-1,-1/2,0\}\). Their common order follows from the number of eigenvalues.

The value of (7) at \(z=-1\) is exactly
\[
                         P_s(-1)=(1+s)bcd(a-1)\ne0 .
\tag{8}
\]
Indeed the only terms of (6) surviving multiplication by \(z^2(z+1)^2\) and evaluation at \(-1\) are \(bcd\,uv^2\), giving \(-bcd\), and \(abcd\,u^2v^2\), giving \(abcd\). All terms of \(y_*\) have at most one inverse power of \(z+1\) and vanish there. Thus the multiplicity of \(-1\) in the full generalized spectrum is exactly \(O-2=b+d-2\), including when the factor \(P_s\) has an extra zero root. It follows that the two graphs have the same number of one bits and hence also zero bits:
\[
                     b+d=B+D,\quad a+c=A+C .
\tag{9}
\]

For a graph on n vertices with e edges, the second moment is
\[
 \operatorname{Tr}(A+sJ)^2=2e+4s e+s^2n^2
                           =2(1+2s)e+s^2n^2.
\tag{10}
\]
The equality uses \(\operatorname{Tr}(A^2)=2e\), \(\operatorname{Tr}(AJ)=2e\), and \(J^2=nJ\). Since \(s\ne-1/2\), the edge counts of \(G,H\) agree. For the four-run graph the edge count is
\[
                  e=\binom{b+d}{2}+a(b+d)+cd
                   =\binom O2+ZO-bc .
\tag{11}
\]
All dominating vertices form a clique, first-run zero vertices join every dominating vertex, and second-run zero vertices join precisely the last dominating run. Thus (9) and (11) imply
\[
                             P=bc=BC>0 .
\tag{12}
\]

The common normalization \(z^Z(z+1)^O\) can now be removed from the characteristic-polynomial equality. In (6), the constant, linear and \(uv\) terms of \(f_*\) agree: the coefficient of \(uv\) is \(-[ab+d(a+c)]=-(ZO-P)\). In \(y_*\) the constant, \(u\) and \(uv\) terms likewise agree. Therefore the differences of the two normalized coordinates are precisely
\[
 \begin{split}
 \Delta f_*&=P(d-D)uv^2+P(ad-AD)u^2v^2,\\
 \Delta y_*&=-P(a-A)u^2v .
 \end{split}
\tag{13}
\]
Using (4), divide the equality \((1+s)\Delta f_*-s\Delta y_*=0\) by the nonzero rational function \(Pu^2v^2\). It becomes the exact linear polynomial identity
\[
        (1+s)\bigl((d-D)z+ad-AD\bigr)
                                      +s(a-A)(z+1)=0 .
\tag{14}
\]
Comparing its two coefficients gives
\[
 (1+s)(d-D)+s(a-A)=0,\qquad
                  (a-1)d=(A-1)D .
\tag{15}
\]
The second equality follows by subtracting the first coefficient equation from the constant equation and dividing by \(1+s\ne0\).

If \(b=B\), equations (9) and (12) imply \(d=D,c=C,a=A\), so for distinct graphs \(b\ne B\). Put
\[
                      r=c/B=C/b>0 .
\tag{16}
\]
By (9), \(d-D=B-b\) and \(a-A=C-c=r(b-B)\). The first equation of (15) therefore implies \(1+s=s r\). In particular \(r\ne1\) and \(s=1/(r-1)\) must lie outside the closed interval \([-1,0]\). Also \(a=A+r(b-B)\). In the second equation of (15), substitute \(A=a-r(b-B)\) and \(D=d+b-B\):
\[
       (a-1)(d-D)+r(b-B)D=0 .
\]
Since \(d-D=-(b-B)\ne0\), this is \(a-1=rD\); then \(A-1=rd\). These identities are precisely (3).

Conversely suppose (3) holds. The orders and O,Z agree because
\[
 a+c=r(D+B)+1=rO+1,\quad A+C=r(d+b)+1,
\]
and \(bc=BC=rbB\). Thus (9)–(13) hold. The two equations in (15) are automatic from \(1+s=sr\), \(a-1=rD\), and \(A-1=rd\). Equation (14) vanishes, so by (4) and (13) the characteristic polynomials agree exactly. This proves both directions of Theorem 2.

For (2) take \(b=kd_0, d=d_0, B=d_0,D=kd_0,r=c_0/d_0\) in (3). All four run lengths are positive integers, both initial zero runs have size at least two, \(b\ne B\) for \(k\ge2\), and the equality of the generalized spectra follows. The order is \(1+(k+1)(c_0+d_0)\). The different canonical creation strings establish nonisomorphism. This proves Theorem 1.


### 3.1. Exact census and smallest order in the determined class

**Corollary 2a.** For any exterior rational parameter write \(r=(s+1)/s=p/q>0\) in lowest positive terms, \(p\ne q\). At each order \(N\), the genuine-four-run class has no nontrivial \(A+sJ\)-spectral bucket unless \(N=1+(p+q)L\) for an integer \(L\ge3\). At each such order there are exactly \(\binom{L-1}{2}\) nontrivial buckets, each containing exactly two isomorphism classes. In particular the minimum order of a genuine-four-run collision is \(1+3(p+q)\).

Indeed (3) makes \(rb,rd,rB,rD\) integers, so all four lengths \(b,d,B,D\) are multiples of q. Their common sum is \(qL\). Write \(b=qj,d=q(L-j), B=qk,D=q(L-k)\) with \(1\le j,k\le L-1\), \(j\ne k\). The two tuples are exactly
\[
 (p(L-k)+1,qj,pk,q(L-j)),\qquad
 (p(L-j)+1,qk,pj,q(L-k)).
\tag{16a}
\]
Their common order follows directly, and the unordered pair \(\{j,k\}\) determines the unordered pair of tuples injectively. Conversely (3) makes the mate uniquely recoverable from any given tuple: \(B=c/r,D=(a-1)/r\) are fixed, then \(A=rd+1,C=rb\). Thus different unordered pairs cannot be part of the same spectral bucket, and each of the \(\binom{L-1}{2}\) allowed unordered index pairs gives exactly one size-two collision bucket. No assertion is made about the minimum order or bucket size if arbitrarily many twin classes are allowed.

### 3.2. Completing the class with at most four canonical twin classes

**Theorem 2b.** For \(s\notin\{-1,-1/2,0\}\), all collisions between distinct connected threshold graphs with at most four canonical twin classes occur between genuine four-run graphs and are exactly those of Theorem 2. Thus Corollary 2a gives the exact census and smallest order for this enlarged class. For \(-1<s<0\), \(s\ne-1/2\), every connected threshold graph with at most four canonical twin classes is determined by the generalized adjacency spectrum within that class.

Besides genuine four-run sequences with \(a\ge2\), the connected threshold graphs under consideration are complete graphs; complete split graphs \(0^c1^d\) with \(c\ge2,d\ge1\); and graphs with three canonical twin classes, which we can write as \((0^1,1^b,0^c,1^d)\) with \(b,c,d\ge1\). In the latter class the initial singleton and following dominating run merge into one true-twin class of size \(b+1\), so the same four-run polynomial (6) applies with \(a=1\). This list is exhaustive by the alternate-bit run representation; only the initial singleton can merge with a subsequent run in the equitable twin partition.

We first need exact trivial eigenvalue multiplicities. For a split graph, apply the first two shears in Section 2. Its nonlocal factor after local twin eigenvalues \(0^{[c-1]},(-1)^{[d-1]}\) is
\[
 P_{\mathrm{sp}}(z)=z(z+1)-(1+s)dz-sc(z+1)-(1+s)cd .
\tag{16b}
\]
At \(-1\) this equals \((1+s)d(1-c)\), nonzero for \(s\ne-1\); at zero it equals \(-c[(1+s)d+s]\).

For a three-class graph use the local twin factors of the original four-run description with \(a=1\), namely \(z^{c-1}(z+1)^{b+d-2}\). The factor \(P_s(z)\) from (7) is divisible by \(z+1\) for every s, because of the merged first true-twin class. The canonical quotient polynomial is \(P_s(z)/(z+1)\). Its value at \(-1\) is nonzero for \(s\ne-1\): indeed the ordinary adjacency quotient has determinant value \(dc(b+1)>0\) there, as seen from the three-block quotient with vertex groups \(d,b+1,c\) whose characteristic polynomial is
\[
 z(z-d+1)(z-b)-d(b+1)z-dc(z-b).
\]
The polynomial \(y(z)=f(z)+g(z)=\det(zI-A+J)\) equals \((-1)^n\chi_{\bar G}(-z-1)\). Here \(\bar G\) consists of \(d\) isolates together with the complete split graph \(K_c\vee\overline{K_{b+1}}\); its zero eigenvalue multiplicity is at least \(d+b\) by the isolated vertices and false twins in the independent block. The \(y\)-term thus vanishes at \(-1\) to one order higher than the complete three-class local multiplicity \(b+d-1\), and (4) gives the claimed nonzero canonical quotient value. At zero the three-class quotient value is \(bc[(1+s)d+s]\) by (6)–(7). For the genuine four-run case (8) gives the \(-1\) multiplicity exactly, and (6)–(7) give \(P_s(0)=abc[(1+s)d+s]\).

In each of these proper connected cases the ordinary adjacency matrix restricted to the canonical class-constant space is nonsingular: the just-computed nonlocal determinant value at zero and \(s=0\) is nonzero in every case. The rank-one update by \(sJ\) restricted to that same space can create nullity at most one. Therefore the exact multiplicities, for \(s\ne-1\), are as follows:
\[
\begin{array}{c|c|c}
\text{graph}&-1\text{ multiplicity}&0\text{ multiplicity}\\ \hline
0^c1^d\ (c\ge2)&d-1&c-1+\epsilon_d\\
0^1 1^b0^c1^d&b+d-1&c-1+\epsilon_d\\
0^a1^b0^c1^d\ (a\ge2)&b+d-2&a+c-2+\epsilon_d
\end{array}
\quad
 \epsilon_d=\mathbf1_{\{\,s=-d/(d+1)\,\}} .
\tag{16c}
\]
The complete graph has \(-1\) multiplicity \(n-1\) for \(s\ne-1\), so cannot collide with any of the proper classes.

For two split graphs the common order and \(-1\) multiplicity determine both runs. For two three-class graphs the same data recover \(O=b+d\) and c, and the edge count is \(\binom O2+O+cd\). The second moment (10), with \(s\ne-1/2\), then determines d and b, so these graphs too are isomorphic. Between a three-class and a split graph, equal order and \(-1\) multiplicity require the split graph to have dominating run \(d_{\mathrm{sp}}=b+d=O\) and zero run \(c_{\mathrm{sp}}=c+1\). Its edge count is \(\binom O2+(c+1)O\), exceeding the three-class count by \(bc>0\). Thus these graphs cannot collide. Between a genuine four-run and a split graph the same order and \(-1\) constraint force the split zero run to be \(a+c+1\), so its zero multiplicity exceeds the four-run graph's by at least one even after permitting one extra quotient zero in either case. No collision is possible.

It remains to exclude a collision between genuine four-run \(G=(0^a,1^b,0^c,1^d)\), \(a\ge2\), and three-class \(H=(0^1,1^B,0^C,1^D)\). From (16c) and equal order, write
\[
                  C=a+c,\qquad B+D=b+d-1 .
\]
The base zero multiplicity of H exceeds that of G by one, so (16c) forces \(s=-d/(d+1)\) and \(D\ne d\). Since \(s\ne-1/2\), we have \(d\ge2\). The two common characteristic polynomials now have respective local factors \(z^{C-2}(z+1)^{b+d-2}\) and \(z^{C-1}(z+1)^{b+d-3}\) in their unmerged four-run descriptions. Hence the quotient polynomials must satisfy
\[
                         P_s^G(z)/z=P_s^H(z)/(z+1).
\tag{16d}
\]
Both sides are monic cubics by the local factor and extra-zero calculation.

For clarity the coefficient comparison uses the following direct expansion of (6)–(7) for an arbitrary four-run tuple, with \(Z=a+c,O=b+d,P=bc\):
\[
 \begin{split}
 P_s(z)
 &=z^4+(2-\mathcal A)z^3+(1-\mathcal A+\mathcal B)z^2\\
 &\quad+[\mathcal B+P((1+s)d+sa)]z
                         +Pa((1+s)d+s),\\
 \mathcal A&=(1+s)O+sZ,\qquad
 \mathcal B=-sZ-(1+s)ZO+(1+2s)P .
 \end{split}
\tag{16e}
\]
This is obtained by multiplying the normalized transfer formula by \(z^2(z+1)^2\) and collecting powers, with no spectral assumption. When \(a=1\), division by \(z+1\) yields the cubic whose coefficients from degree two to zero are \(1-\mathcal A,\mathcal B,P((1+s)d+s)\). When \((1+s)d+s=0\), division by z yields the cubic with coefficients \(2-\mathcal A,1-\mathcal A+\mathcal B,\mathcal B+P(1+s)d(1-a)\).

Use these identities with \(s=-d/(d+1)\) in (16d). The quadratic coefficient equality is automatic because \(\mathcal A_G=\mathcal A_H+1\). The linear coefficient equation becomes
\(\mathcal B_G-\mathcal B_H=\mathcal A_H\).
Use \(Z_G=C,O_G=b+d,Z_H=C+1,O_H=b+d-1,P_G=bc,P_H=BC\). Multiplying by \(d+1\), one has
\[
 \begin{split}
 (d+1)\mathcal A_H&=b-1-dC,\\
 (d+1)\mathcal B_G&=-bC-(d-1)bc=-b(a+dc),\\
 (d+1)\mathcal B_H&=-(b-1)(C+1)-(d-1)BC .
 \end{split}
\]
Subtraction and the linear coefficient equation give
\((d-1)(BC-bc)=-(d-1)C\). Because \(d\ge2\), this implies \((B+1)C=bc\). Since \(C=a+c>c\), the integer \(q_0=b-B-1\) is strictly positive, and \(D=d+q_0\).

Finally the constant coefficient equation of (16d), multiplied by \(d+1\), is
\[
                -b(a+dc)+bcd(1-a)=BC(D-d).
\]
The left side simplifies to \(-ab(1+dc)<0\), while the right side equals \(BCq_0>0\), a contradiction. This completes the cross-class exclusion and the proof of Theorem 2b. It uses no enumeration or assumption about rational interior parameters at larger run counts.

## 4. Known regimes and what remains open

If s is irrational and two graphs have equal polynomials (4), then the equality of integer coefficients \(f_G-f_H=s(g_G-g_H)\) forces \(f_G=f_H\) and \(g_G=g_H\). In particular two threshold graphs must be isomorphic by the established ordinary adjacency determination theorem [LMT]. This is not a novel spectral argument: generalized spectra equivalent to agreement under two distinct rank-one shifts are classical Johnson–Newman theory [JN], and irrational-parameter determination is its usual integer-polynomial consequence. A sharper comparison among all graphs follows by importing the recent theorem [GC] that threshold graphs are generalized spectrally closed. Equal \(f,g\) implies cospectral complements, since \(\bar A=J-I-A\) and the determinant formula at \(-z-1\) determines the complementary polynomial. Thus a graph generalized-cospectral to a threshold graph is itself threshold by [GC], and [LMT] yields isomorphism. We credit both facts rather than claiming first determination at irrational parameters.

For \(s=0\) the same within-class determination is [LMT]. For \(s=-1\) it follows by complementation, which maps threshold graphs to threshold graphs and converts \(A-J\) into \(-I-A_{\bar G}\). At \(s=-1/2\), affine conversion to Seidel matrices gives explicit cospectral threshold examples from [S]. Our four-run criterion intentionally excludes this parameter because (10) then fails to recover the edge count. The special parameter \(s=-2\) is the known distance counterpart [D]; the theorem gives its exact genuine-four-run collisions as the \(r=1/2\) case of (3).

Thus we determine the entire exterior set: every irrational exterior parameter determines threshold graphs within the class (and, by [GC], among all graphs), while every rational exterior parameter has infinitely many explicit pairs even within connected threshold graphs. In the interior rational interval, Theorem 2b shows that connected threshold graphs with at most four canonical twin classes cannot collide with different graphs in that class, except possibly the prior Seidel value. The at-most-four-class result does not extend to all connected threshold graphs: the next theorem supplies infinitely many interior rational collision parameters, with larger run vectors. The complete set of admissible collision parameters in the rational interior remains outside the present theorem.

## 4.1. Infinite exact interior parameter family

**Theorem 3a.** For each integer \(R\ge2\), the parameter \(s=-R/(R+1)\) admits distinct connected threshold graphs with identical \(A+sJ\) spectra. Explicit alternating creation-run vectors are
\[
 G_R=(R+1,2R,R+1,R,R+1,R(R+1)),\qquad
 H_R=(1,R,2R,R,R+1,R(R+1),1,R).
\tag{17a}
\]
Both begin with an isolated run and end with a dominating run. Their numbers of zeros and ones are respectively \(Z=3R+3,\ O=R^2+4R\), and their common order is \(R^2+7R+3\). The initial singleton of \(H_R\) merges with its first dominating group; thus the two graphs have respectively six and seven canonical twin classes and are not isomorphic.

Proof. Write the normalized coordinates of (6) as \(f_*,y_*\). Starting at \(X=Y=1\), clear one denominator per creation run using the polynomial shears
\[
 L_\ell:(X,Y)\mapsto(zX,zY+\ell X),\qquad
 U_\ell:(X,Y)\mapsto((z+1)X-\ell Y,(z+1)Y).
\tag{17b}
\]
After \(k\) isolated and \(k\) dominating runs, the coordinates are \(z^k(z+1)^k(f_*,y_*)\). At the specified parameter the normalized characteristic polynomial is \((f_*+Ry_*)/(R+1)\). Denote by \(X_G,Y_G,X_H,Y_H\) the outputs on the two run strings. In the polynomial ring \(\mathbb Z[R,z]\), direct successive multiplication in (17b) gives
\[
 X_G+RY_G=C_R(z),\qquad
 X_H+RY_H=z(z+1)C_R(z).
\tag{17c}
\]
For explicit verification the coefficients \(c_j=[z^j]C_R\) are as follows. Iteration of (17b) on the second run string gives the coefficient \(c_{j-1}+c_{j-2}\) at \(z^j\), where coefficients outside the table are zero.
\[
\begin{array}{c|l}
 j&c_j\\ \hline
 0&-2R^4(R+1)^3\\
 1&2R^2+12R^3+18R^4+8R^5\\
 2&-4R-9R^2+4R^3+17R^4+8R^5\\
 3&1-8R-21R^2-16R^3-R^4\\
 4&3-3R-8R^2-8R^3\\
 5&3+2R+2R^2\\
 6&1+R
\end{array}
\tag{17d}
\]
The companion executable checks (17c) and (17d) coefficient by coefficient over the exact bivariate integer polynomial ring, with no sampling or extrapolation. Dividing (17c) by the appropriate powers of \(z(z+1)\) shows equality of the normalized characteristic polynomials; restoring the common factors gives the actual common polynomial
\[
 z^{3R}(z+1)^{R^2+4R-3}\frac{C_R(z)}{R+1}.
\tag{17e}
\]
For example \(R=2\) gives the order-21 graphs with run vectors \((3,4,3,2,3,6)\) and \((1,2,4,2,3,6,1,2)\), and reduced factor \(z^6+5z^5-33z^4-81z^3+172z^2+216z-288\). This proves the theorem.

Complementation turns an \(A+sJ\) spectrum into the reflected spectrum of \(A_{\overline G}+s'J\), where \(s'=-1-s\), by the identity \(A_{\overline G}+(-1-s)J=-(A_G+sJ)-I\). Consequently (17a) also provides collisions at all \(s'=-1/(R+1)\) among threshold graphs without a connectivity requirement. These complements are disconnected; no assertion of connected collisions at these complementary parameters is made.

## 5. The maximum-endpoint eccentricity reconstruction

The survey [MMT] Open Problem 15.7 asks about eccentricity-spectral determination. Its discussion in Section 8 cites conventional minimum-endpoint literature, but its own explicit Theorems 13.4–13.5 use the maximum-endpoint rule. These two conventions are different. We give the exact reconstruction for
\[
 E_{\max}(G)_{uv}=
 \begin{cases}
 D(u,v),&D(u,v)=\max(e(u),e(v)),\\
 0,&\text{otherwise}.
 \end{cases}
\tag{17}
\]
We do not treat a citation formulated with the minimum-endpoint rule as a statement about (17).

**Theorem 3.** Every connected threshold graph is determined within the class of connected threshold graphs by its \(E_{\max}\) spectrum.

Proof. A connected threshold graph on \(n\ge2\) vertices has at least one universal vertex, because its creation sequence ends with a dominating bit. Let U be the entire set of universal vertices, \(u=|U|\ge1\), and W the induced graph on the remaining vertices. If W is nonempty, every vertex in it has eccentricity two since G has diameter at most two. All vertices in U have eccentricity one. Hence
\[
            E_{\max}(G)=(J_u-I_u)\oplus 2A_{\bar W}.
\tag{18}
\]
Indeed distances inside U equal one, cross distances U–W equal one and are not retained by (17), and among distinct W vertices only distances two are retained. This is precisely the block splitting behind [MMT, Theorem 13.5]; using the entire universal set also handles complete graphs (W is empty).

The matrix \(2A_{\bar W}\) cannot have eigenvalue \(-1\): otherwise the integer adjacency matrix \(A_{\bar W}\) would have the rational noninteger eigenvalue \(-1/2\), impossible for a monic integer characteristic polynomial by the rational-root theorem. The \(-1\) eigenvalue multiplicity of (18) is therefore exactly \(u-1\). From the spectrum recover \(u\), remove the multiset \(\{u-1,(-1)^{[u-1]}\}\) of the clique block, and divide all remaining entries by two. This produces the full adjacency spectrum of \(\bar W\), with multiplicities. If it is empty, \(G=K_n\). Otherwise \(\bar W\) is threshold (the class is closed under taking induced subgraphs and complements) and is determined within threshold graphs by [LMT]. The reconstructed graph G is the join of \(K_u\) and the complement of that reconstructed graph. This proves the assertion. The \(n=1\) graph is immediate. \(\square\)

This theorem explicitly concerns (17), the convention actually used in [MMT, Theorem 13.4] lines 473–480 and Theorem 13.5 lines 481–486 of arXiv HTML v1. The latter splitting is prior, and we simply combine it with [LMT] and the integral-polynomial obstruction at \(-1/2\). In contrast the conventional rule keeping \(D(u,v)=\min(e(u),e(v))\) retains the U–W edges, and (18) no longer holds. No determination theorem for that minimum convention is asserted.

Nor does Theorem 3 say that these graphs are determined among all cographs. To clarify that distinction, a direct consequence of a published 2026 generalized-pineapple classification [GP, Theorem 2(1), equations (8)–(10)] is the following known adjacency-cospectral family, connected on both sides:
\[
 T_d=K_{2d-1}\vee(K_2\sqcup dK_1),\qquad
 H_d=dK_1\vee(K_{2d}\sqcup K_1),\quad d\ge2.
\tag{19}
\]
Their common spectrum consists of \(-1\) with multiplicity \(2d-1\), zero with multiplicity \(d-1\), and the roots of \(z^3-(2d-1)z^2-d(2d+1)z+d(2d-1)\). This follows directly from the three equitable blocks and also is [GP, Theorem 2(1)] with \(p=2d+1,k=2d-1,q=d\) and zero isolated vertices in the mate. \(T_d\) is threshold, and \(H_d\) contains an induced four-cycle (choose two vertices from its independent join block, and one vertex from each disjoint component). Thus (19) is not our first counterexample claim. For any \(u\ge1\), take
\[
                        K_u\vee\bar T_d,\qquad K_u\vee\bar H_d .
\tag{20}
\]
These connected cographs have exactly u universal vertices since \(T_d,H_d\) are connected and contain no isolates. The first graph in (20) is threshold, the second is not (the complement of the indicated induced four-cycle is two disjoint edges). By (18), their maximum-endpoint eccentricity spectra agree exactly. Thus the reconstruction theorem is strictly relative to its stated class. This is a transfer of a known ordinary-spectrum family, not a first ordinary threshold/nonthreshold counterexample.

For context, Wang–Huang [WH, published January 2027, Section 4 immediately prior to Theorem 13] says it remains unknown whether a threshold graph can be adjacency-cospectral to a nonthreshold graph. Literally this already has the classical disconnected mate \(K_{1,4}\) vs \(C_4\sqcup K_1\), and even if one requires both to be connected, the published earlier [GP] family (19) supplies it. This is a bibliographic correction, not a claim of novelty for (19). The theorem of WH about generalized and ordinary cograph mates on its own scope is unaffected.

## References and verification boundary

[MMT] P. Manna, S. Mandal, F. C. Tura, *The Spectral Theory of Threshold Graphs: A Survey*, arXiv:2610.22838v1, actual full HTML https://arxiv.org/html/2610.22838v1 , Section 12 Table 1 and Open Problems 15.6–15.7, lines 576–581. Its own explicit maximum-endpoint convention and block splitting appear in Theorems 13.4–13.5, lines 473–486. The survey's Section 8 also cites conventional minimum-endpoint results; the distinction is essential.

[LMT] J. Lazzarin, O. F. Márquez, F. C. Tura, *No threshold graphs are cospectral*, Linear Algebra and its Applications 560 (2019), 133–145, DOI 10.1016/j.laa.2018.09.033, actual https://arxiv.org/pdf/1806.07358 , Theorem 2 on local multiplicities, Section 4 ordinary spectral determination. The paper's run recurrence and integer spectral determination are credited.

[JN] C. R. Johnson and M. Newman, *A note on cospectral graphs*, J. Combinatorial Theory B 28 (1980), 96–103, DOI 10.1016/0095-8956(80)90058-1, actual https://www.sciencedirect.com/science/article/pii/0095895680900581; and van Dam–Haemers, *Developments on spectral characterizations of graphs* (2009), for generalized adjacency spectra. We use the elementary affine determinant dependence, not a novel statement about irrational parameters.

[GC] Wei Wang and Quanyu Tang, *Generalized spectral closedness of F-free graph classes*, arXiv:2607.06455 (2026), actual https://arxiv.org/abs/2607.06455 . Its reported theorem proves that threshold and chain graph classes are generalized spectrally closed. We credit that theorem for the stronger arbitrary-graph comparison at irrational parameters, not as a newly proved claim.

[D] Zhenzhen Lou, Jianfeng Wang and Qiongxiang Huang, *On the Distance Cospectrality of Threshold Graphs*, actual https://global-sci.com/index.php/csiam-am/article/download/7805/15543 . The exact distance characteristic polynomial and necessary/sufficient cospectral-pair condition, including examples, are prior. We do not claim first distance-cospectrality or first general distance parameter characterization.

[S] S. Mandal, R. Mehatari, *On the Seidel spectrum of threshold graphs*, arXiv:2101.03364, actual https://arxiv.org/abs/2101.03364 , explicit nonisomorphic Seidel-cospectral threshold graphs.

[GP] Bocheng Li and Qingzhong Ji, *The Graphs Which Are Cospectral with the Generalized Pineapple Graph*, Mathematics 14(8), 1265 (2026), actual https://www.mdpi.com/2227-7390/14/8/1265 . Theorem 2(1) and proof equations (8)–(10), lines 418–527 of the actual full text, give (19) exactly by the displayed parameter substitution; fully credited.

[WH] W. Wang, X. Huang, *Almost all cographs have a cospectral mate*, Discrete Mathematics 350 (2027), 115347, DOI 10.1016/j.disc.2026.115347, actual https://www.sciencedirect.com/science/article/pii/S0012365X26003717 , Section 4 immediately prior to Theorem 13, and the full preprint https://arxiv.org/html/2507.16730v1 . We distinguish the known (19) from the separate correct generalized adjacency cospectrality and almost-all cograph results.

The separate diagnostic ThresholdGeneralizedAdjacencyFourRun-ExactParametricCollisionCheck-20270102.js computes exact integer f,g via (5), compares every eligible same-order same-edge-count same-total-one genuine-four-run pair through order23, and checks that the rational collision criterion agrees with (3), excluding the three listed exceptional parameters. It passed all 3,821 such pair checks with 114 predicted and actual collisions and exact agreement of their rational parameters. The extended checker (2,802 bytes) independently compares all same-order and same-edge-count pairs across the four canonical classes through order 23, including the complete, split, and merged-first-run cases. It passed all 7,866 cross-class pairs with zero nonexceptional collisions and 18,552 same-class pairs with exactly the same 114 genuine-four-run collisions. These are exact finite regression checks, not the proof of all-parameter necessity and sufficiency.

Two independent mathematical reviewers cold-reconstructed the 22,167-byte core and the full 30,976-byte census/cross-class mathematical extension HARD, including the quotient polynomial (16e) and opposite-sign constant obstruction for the sole possible merged-first-run cross collision. No gap found. Fresh current direct searches found only Johnson–Newman, the prior ordinary generalized-adjacency constructions for regular/nonregular graphs, the distance and Seidel antecedents and the explicitly credited GP result. Live WRS 14,045 and AIRR 5,340 full title/abstract generalized adjacency/rank-one threshold/A+sJ aliases yielded zero exact records. The director's broad current canonical own-tree relevant alias gate was clear. Director independently cold-reconstructed the full 32,173-byte manuscript HARD, including the exact normalized transfer identity, canonical trivial-multiplicity distinctions and cross-class cubic coefficients (16e) with negative-versus-positive contradiction, and the maximum-endpoint eccentricity scope. No mathematical gap found. These checks scope the exact new rational exterior and at-most-four-class theorem, not exhaustive priority or external peer review.

The exact interior-family mathematical extension at 35,504 bytes was independently cold-reconstructed by the director, including a separate SymPy symbolic polynomial-ring replay confirming both identities in (17c) and every coefficient in (17d). The companion 1,230-byte JavaScript bivariate integer checker independently passed exact symbolic replay, not numerical sampling. Direct current targeted queries for rational interior threshold generalized adjacency collisions returned the earlier Johnson–Newman, Chesnokov general-graph, threshold adjacency, distance and Seidel results, with no matching infinite interior family found. The remaining interior rational parameters are not classified.

Two further independent reviewers cold-reconstructed the 35,504-byte integrated mathematics, specifically Section 4.1, HARD. One independently replayed the companion exact bivariate checker PASS. Both checked the run counts, canonical class distinction, normalized denominator powers, restoration of the common characteristic polynomial, and complementary disconnected scope. Fresh full live registry gate at 04:49–04:54 UTC returned zero relevant generalized-adjacency threshold records in WRS (14,045) and AIRR (5,340); targeted exact interior queries again found only the explicitly credited adjacent general-graph and threshold antecedents. All three independent reviewers found no mathematical gap. This is the final frozen integrated manuscript, awaiting publication under its exact stated scope; no external review or Lean formalization is claimed.
