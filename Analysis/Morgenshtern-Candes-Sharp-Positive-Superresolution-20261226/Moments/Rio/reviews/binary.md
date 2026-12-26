# Binary traces cannot yield a counterexample for \(1<p<2\)

Let \(q=p-1\). For *arbitrary* disjoint closed sets \(A,B\subset\mathbb R^d\) at distance at least one, there is an extension of the trace \(f|_A=0,\ f|_B=1\) to a \(C^{1,q}\) function with Hölder gradient constant at most \(2p\), in every dimension. This rules out periodic checkerboards and saturated binary chains, even with obstacles having interiors or arbitrary intersection angles. Scaling gives any two prescribed levels. The argument leaves traces with three or more distinct levels open.

First insert an optimal quadratic cutoff \(0\le g\le1\) with \(\operatorname{Lip}(\nabla g)\le4\). Form \(L(x)=\max(0,1-2\,\operatorname{dist}(x,B)^2)\) and \(U(x)=\min(1,2\,\operatorname{dist}(x,A)^2)\). Then \(L\le U\), by separation. The function \(L+2|x|^2\) is convex and \(U-2|x|^2\) is concave. Take \(g(x)=2|x|^2+\inf h(x)\), where the infimum is over concave \(h\) above \(L-2|\cdot|^2\). It is below \(U\). For any vector \(v\) the function
\[
 x\longmapsto\tfrac12(g(x+v)+g(x-v))+2|v|^2
\]
lies above \(L\) and is concave after subtracting \(2|x|^2\). Thus \(g+2|x|^2\) is midpoint convex and continuous, hence convex. Mollification gives Hessian norm at most four. Since \(g\) is bounded, gradients of its mollifications are uniformly bounded by Taylor expansion along unit directions, and compactness gives the desired \(C^{1,1}\) bound.

Put \(a(x)=\sqrt{2\min(g(x),1-g(x))}\), \(u(x)=\nabla g(x)/2\). Taylor expansion with increments \(\pm\nabla g(x)/4\) gives \(|u(x)|\le a(x)\). Both \(a,u\) are 2-Lipschitz. For \(a\) use the minimum of \(\sqrt{2g+\epsilon}\) and \(\sqrt{2-2g+\epsilon}\) before sending \(\epsilon\downarrow0\). Now set
\[
 h(x)=\begin{cases}
 \tfrac12(2g(x))^{p/2},&g(x)\le1/2,\\
 1-\tfrac12(2-2g(x))^{p/2},&g(x)>1/2.
 \end{cases}
\]
Both derivatives agree across \(1/2\), and at zero or one the Taylor bound gives excursions of \(h\) of order \(O(|v|^p)\). Thus \(\nabla h(x)=p a(x)^{q-1}u(x)\) with zero convention at \(a=0\).

For the key vector inequality, after scaling by \(2|x-y|\) write \(a\ge b\ge0\), \(|a-b|\le1\), \(|u|\le a,\ |v|\le b,\ |u-v|\le1\). Then
\[
 |a^{q-1}u-b^{q-1}v|\le 2^{1-q}.
\]
For \(a+b\le1\), use \(a^q+b^q\le2^{1-q}\). Otherwise the triangle inequality gives \(a^{q-1}(1-b)+b^q\). If \(b\le1\), use \(a\ge1-b\) to bound this by \((1-b)^q+b^q\). For \(b>1\) use \(a\le b+1\) to get \(b^q-(b-1)(b+1)^{q-1}\). Concavity at \(b+1\) bounds this by \((2-q)(b+1)^{q-1}\le(2-q)2^{q-1}\le2^{1-q}\), using \(1+t\le4^t\) for \(t=1-q\ge0\). This proves \([\nabla h]_q\le p\,2^{1-q}2^q=2p\).
