# The exact high-generator tail at every degree-scale threshold

December 19, 2026 UTC. Independently cold-audited. Work in the primitive four-mark ensemble of [3858](../arithmetic-degree-scale-generator-law-3858/theorem.md), with \(G_b\) the number of minimal defining equations. Retain its \(P_b,A_b,K_v,\lambda\) and level convention. For \(t>0\) define \(I_t(s;v)=\mathbf 1_{s>t}\) on a same-sign direction, and \(\mathbf 1_{s\ge t}\) on an opposite-sign direction. Then for **every fixed \(t>0\)**, including all flat levels,
\[
 b\Pr(G_b>tb)=\frac{2}{P_b}\sum_{g\mid b}\frac{\varphi(b/g)}{b/g}
 \sum_{v_0}\sum_{(h,g)=1}
 \int_{\substack{0<x<y<1\\v_0\cdot(x,y)=h/g}}
 I_t(K_v(x,y)/g^2;v_0)\,d\lambda
 +O_t(\tau(b)/b).
\]
Directions are primitive and unoriented, not axial; set \(K_v=0\) on the sign walls. At a positive flat level the strict finite-degree event includes the entire plateau to leading order. The refined error also applies off the plateaus.

## Counting all plateau fibers

Reflect coordinates and weights as in 3858 to take \(v_0=(A,-B)\), \(A\ge B\ge1\), \(v=g v_0\) and \(Ax-By<0\). The lift \(V=T_Wv\) has signs \((-,+,-,+)\). The exact order \(g\) makes \(v\) primitive in the congruence lattice. For this fixed pair and large \(b\), \(v\) is uniquely shortest up to sign. Choose \(w\) with \(\det(v,w)=b\).

The vectors \(u=w+nv\) whose active coordinates are nonnegative satisfy \(Au_2+Bu_1=b/g\). Their longitudinal interval in \(n\) is closed, of length \(L=b/(g^2AB)\). The lift \(U=T_Wu\) has \(U_0,U_3<0\) and \(U_1,U_2\ge0\), not both zero. Even when one active coordinate is zero, \(U^++iU+jV\) is nonnegative only at \((i,j)=(0,0),(-1,0)\): for \(i\ge1\), the two strict negative coordinates of \(U\), with opposite \(V\)-signs, require opposite strict signs of \(j\); for \(i\le-2\), the positive active coordinate and its nonnegative companion require incompatible strict and weak signs of \(j\). At \(i=0\) use coordinates \(0,3\), and at \(i=-1\) use \(1,2\), to force \(j=0\). Thus each inclusive split vector is an exact two-point fiber giving a generator.

There is one additional generator along \(v\). The degree of \(V^+\) is \(O(\|v\|)\) uniformly in the marks. The active displacement \(z\) of any point in its fiber therefore satisfies \(|z_i|=O(\|v\|)\). Its determinant with \(v\) is divisible by \(b\), and is at most \(C\|v\|^2<b\) for large \(b\). It must vanish. By the primitiveness of \(v\), \(z\) is an integer multiple of \(v\); the two signs of \(V\) then leave only the original endpoints. All the two-point fibers just counted are distinct: equality of fibers would identify their differences up to sign, immediate by the choice of one transverse orientation and the difference of transverse coefficients for \(v\). The closed interval contains at least \(\lfloor L\rfloor\) integers, so \(G_b\ge\lfloor L\rfloor+1>L\).

## Level count and error

The original uniform \(G_b-B_b=O(\sqrt b)\) and \(B_b=bK_v/g^2+O(1)\) reduce the fixed threshold to finitely many candidates \(g^2|ac|\le 2/t\). For each such candidate the actual remainder is \(O_t(1)\), uniformly in all marks: in the companion proof of [3850](../exact-finite-degree-mean-3850/theorem.md), retain the bound \(2|T_W(v)_i|/m=O(\|v\|/m)\) on two independent integral coordinates of the nonzero companion. It forces \(m=O(\|v\|)\), with at most twelve higher-transverse edges per \(m\); the lower transverse, axis and incomplete-support bounds in 3858 are absolute. Here \(\|v\|\) is bounded in terms of \(t\). On a fixed line, same-sign \(K_v\) has nonzero affine slope whenever positive; changing the cutoff by \(O_t(1/b)\) costs \(O_t(1)\) grid points. Opposite-sign flat levels not equal to \(t\) have a fixed gap, and equality is resolved by the two-point argument above. For each surviving line segment, primitive integer point counting costs an error \(O(\tau(b/g))\) by the totative count in 3858. The primitive sorted-pair normalization is \(b^2P_b/2+O(b)\). This gives the claimed error after multiplication by \(b\).

For a concrete jump, \(t=1/6\) admits only \(g=1\), \((A,B)=(3,2)\) after symmetry (the \(B=1\) lines have no negative integer level in the triangle). One sorted line \(3x-2y=-1\) has normalized length \(1/6\); its reflected distinct direction gives the same measure. Hence the equality term at \(b/6\) contributes \((2/3)A_b\) to the scaled strict tail, tending to \(2/3\) for primes and \(4/9\) for powers of two.

For any resolved plateau \(t=1/(g^2AB)\), \(G_b-tb\ge t\) there, since \(tb\) has denominator dividing \(g^2AB\); the fixed-direction remainder also gives \(G_b-tb=O_t(1)\). This locates the jump within a bounded window of generator counts, without classifying the profile inside it.

**Reproducibility.** Run `node check-boundary-fibers.cjs`. Independent direct enumeration checks 4,697 curves, including 4,390 short-vector fibers, 2,002 closed-interval boundary fibers (201 with both endpoints aligned), and 1,638 strict interior fixtures. The enumeration is a regression of the discrete mechanism, not the proof of the asymptotic. Two independent internal mathematical checks covered the signs, bounds, endpoints and distinctness. No external peer review or Lean verification is claimed.
