# Low cohomology of the ordered off-diagonal rank-drop space


28 December 2026 · Internal investigation, with a remaining obstruction after imposing the code equations.
For $D=5,n=11$ and a generic Hermitian tuple, let $N$ be ordered pairs of projective lines $x,y$ with $x^*A_jy=0$ for $0\le j\le4$. Write
$$L=\{(x,y)\in N:\dim(\mathcal Vx+\mathcal Vy)=9\}.$$
Then $H^1(L)=H^3(L)=0$ over any field. The same holds for the resolution of the closed rank-drop locus that remembers a line in the kernel. For the singular closed locus itself degree-three vanishing would also follow from connectedness of the deeper rank-drop locus. These statements concern the ordered off-diagonal space before equality of the four diagonal expectations.

Write $P=x\oplus y$ and $B=[B_1\ \cdots\ B_4]:P^{\oplus4}\to P^\perp$ with $B_j=\Pi_{P^\perp}A_j|_P$. Then $\dim(\mathcal V P)=2+\operatorname{rank}B$. At fixed orthogonal $x,y$, the four mixed entries and all four complementary blocks vary freely and independently with the Hermitian tuple. Thus parametric transversality gives smooth $N$ and transversality of $B$ to ranks, with real codimension $2e(e+1)$ for defect $e=\dim\ker B$. Likewise the ordered triple incidence $M$ is smooth by independently varying mixed entries at an orthogonal frame.

Forget the third line in $M$. Over defect $e$ the fiber is the projective space of the $(e+1)$-dimensional cokernel $W$. Consequently the strata $e\ge2$ have codimension at least eight in $M$, and deleting them preserves cohomology through degree six. This follows by transversality to a smooth stratification or duality with supports. Write $M^\circ$ for the result. The inverse image $E$ of $L$ is a closed codimension-two submanifold with maps $j:E\to M^\circ$, $r:E\to L$.

The normal bundle of $L$ in $N$ is $\operatorname{Hom}(K,W)$ with $K=\ker B$. In local coordinates eliminate a nonsingular seven-square block. The remaining column $v\in\operatorname{Hom}(K,W)$ is a normal coordinate by transversality. The incidence choosing the third line is the blowup that remembers the image line of $v$, obtained by taking the orthogonal complement of the chosen cokernel line in $W$. Thus the normal bundle of $E$ in $M^\circ$ is a complex line of degree $1$ or $-1$ along each projective line fiber of $r$. Orient it consistently using that complex structure. The self-intersection formula gives
$$r_*j^*j_*r^*\beta=\pm\beta.$$
Hence $H^{i-2}(L)$ injects into $H^i(M^\circ)$. By the affine persistence lemma $H^i((\mathbb{CP}^{10})^3,M)=0$ through degree six. In particular $H^3(M)=H^5(M)=0$, proving the desired assertion.

To include deeper rank drops, let $\widetilde L$ remember a kernel line on the closed drop locus $\overline L$. The space $\widetilde L$ is smooth by transversality in local matrix charts. For $e\ge2$ its fibers are $\mathbb{CP}^{e-1}$ and their strata have codimension $2e(e+1)-4-2(e-1)=2e^2-2\ge6$. Thus $H^1(\widetilde L)=H^3(\widetilde L)=0$.

For the singular space $\overline L$, a little care is necessary. The fibers of $\widetilde L\to\overline L$ have no degree-one or degree-three cohomology. Their second cohomology is the constant sheaf on the deeper rank-drop locus $D_2=\{e\ge2\}$ extended by zero, as witnessed by the global kernel-line hyperplane class. In the Leray spectral sequence a possible incoming differential to $H^3(\overline L)$ is therefore $d_3:H^0(D_2)\to H^3(\overline L)$. The global hyperplane class kills this differential on constants, but one still needs connectedness of $D_2$ or a separate lifting argument. Thus for the closed singular locus the present argument proves degree-one vanishing unconditionally and degree-three vanishing if $D_2$ is empty or connected.

For the analogous locus in the two-code manifold, after imposing equality of expectations, the same blowup argument gives injection of $H^1(L_{\rm code})$ into degree three of the incidence $(x,P)$ with $P$ a two-code and $x\subset (\mathcal VP)^\perp$. The affine proof for $M$ does not directly apply to that incidence, since equality of diagonal expectations is not holomorphic after conjugating one of the projective variables. The off-diagonal calculation alone does not dispose of that obstruction.

## Where the code-incidence version stalls

For two-codes write $B$ for the space in $\mathrm{Gr}_2(\mathbb C^{11})$ and $L_c\subset B$ for its defect-one stratum. Here $F=\{(P,x):P\in B,x\subset(\mathcal V P)^\perp\}$ satisfies, after the same harmless deletion of defects at least two,
$$H^3(F)\simeq H^3(B)\oplus H^1(L_c)\simeq H^1(L_c).$$
To see the direct sum without a full blowup theorem, project to $B$. The only positive direct image is the shifted degree-two constant sheaf on $L_c$. The exceptional-divisor Gysin map times pullback from $L_c$ splits fiber integration by the self-intersection formula above. The first summand vanishes by the rank-two Morse estimate. If the target is instead $H^3(L_c)$ itself, it contributes to $H^5(F)$ by the same formula.

The kernel-line resolution of $L_c$ is the zero set of a holomorphic incidence equation on a projective bundle over the complex Grassmannian, restricted to the real submanifold $B$. More precisely, $B_i(P)$ is the vector-bundle morphism $P\to\mathbb C^{11}/P$ induced by $A_i$, and on the projective bundle of $P^{\oplus4}$ the equation is $\sum B_i(P)l_i=0$. But the ordinary code equations remain real. In graph coordinates $Y:P\to P^\perp$ at a code, the tangent conditions are
$$\operatorname{tr}_0(B_i^*Y+Y^* B_i)=0.$$
These are preserved by the special quaternionic family when $B_i^*Y$ is quaternionic, but not in general by $Y\mapsto iY$. The holomorphic rank equation in the same coordinates is $\sum (B_i+H_iY-YB_i^*Y)l_i=0$ with centered complementary compressions $H_i$. The term $YB_i^*Y$ changes sign under $iY$. It need not vanish under quaternionic averaging, since averaging $q M q$ over unit quaternions gives $-\operatorname{adj}(M)/2$. Thus directly combining the two weak Lefschetz proofs loses the sign required for the index bound.

On the other projection $F\to\mathbb{CP}^{10}$ an ordinary fiber is a two-code space in dimension six for four tests. The unconditional index bound there is only one. A spectral line raises it to two, still below the range for a degree-three calculation. The ordered off-diagonal calculation above bypasses this problem only before imposing the four real equations.
