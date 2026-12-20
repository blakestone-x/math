# A uniform six-mark diameter lower bound from parity wedges

Let \(D_6(h)\) be the least diameter of a six-element integer set with all unordered \(h\)-term sums (repetitions permitted) distinct. Then its limiting coefficient satisfies
\[
C_6=\lim_{h\to\infty}D_6(h)/h^4\ \ge\ \frac3{32}+\frac1{2000}=0.09425.
\]
This increases the explicit gap above the volume bound in [3983](../six-mark-explicit-diameter-gap-3983/theorem.md). The [rigorous upper bound \(0.11968645692\)](../six-mark-certified-balanced-minimum-4082/theorem.md) remains separate; no exact value or globally minimizing shape is claimed.

The [critical-determinant reduction and volume bounds in 3975](../six-mark-volume-gap-and-diameter-bounds-3975/theorem.md) allow us to work with \(K_u=\{N_u\le1\}\), \(u=(0,s,t,1)\), \(0\le s\le t\le1\), and \(w=s+1-t\). In that notation
\[
 \tfrac1{16}\operatorname{vol}K_u\ge \tfrac3{32}+\max(w/160,w(1-w)/48).
\]
For the second term use \(s^2+(1-t)^2\le w^2\). Put \(N_*=N_{(0,0,1,1)}\), the sum of the two hexagon gauges \(H(a,d)=\max(|a|,|d|,|a+d|)\). As in 3983,
\((1-w)N_*\le N_u\le(1+w)N_*\).

## Large uncovered wedges, with no rescaling loss

Suppose \(w\le v\le 1/40\), and set \(A=1/[2(1-v)]\), \(\eta=1/50\), and \(B=1/(1+v)-A-\eta\). Write \(N_*\) as the maximum of the 36 distinct sums \(q\) of one oriented hexagon edge normal per coordinate plane; choose one of each of the 18 antipodal pairs. For each chosen \(q\) define
\[
 W_q=\{A<q(x)<A+\eta,\quad f(x)<B\ \text{for every other normal } f\}.
\]
We have \(B<A\). For any \(x\in W_q,y\in W_r\), even if \(r=q\), \(q\ne-r\), so each \(f(x)+(-f)(y)<A+\eta+B=1/(1+v)\): the two exceptional labels cannot coincide, and the two ordinary contributions sum at most \(2B\). Hence \(N_u(x-y)<1\). Distinct wedges themselves are disjoint.

Let \(\Lambda\) be \(K_u\)-admissible. If \(W_q\) meets \(\lambda_q+K_u/2\) at \(x\), then \(N_u(x)>1/2\), so \(\lambda_q\ne0\). Every other \(f\) has \(f(\lambda_q)<B+A<1/(1+v)\le N_*(\lambda_q)\). Thus \(q\) uniquely maximizes on \(\lambda_q\), and distinct \(q\)'s require distinct \(\lambda_q\)'s. Also \(N_u(\lambda_q)\le N_u(x)+1/2<(1+v)(A+\eta)+1/2<2\), so its class modulo \(2\Lambda\) is nonzero. For two such translates, \(N_u(\lambda_q-\lambda_r)\le N_u(x-y)+1<2\), so their parity classes differ. Only \(2^4-1=15\) nonzero classes exist; at least three of the 18 wedges miss the entire packing. They inject and have disjoint images in \(\mathbb R^4/\Lambda\), by the strict difference bound and wedge disjointness. Their images miss the image of \(K_u/2\), whose measure equals its volume because distinct interiors of its translates are disjoint and its boundary is null.

## Exact volume and certificate

Use unimodular hexagon symmetries to reduce to \(q=a+b\) with \(a=x_1,b=x_3\). Let \(d=x_2+a/2,e=x_4+b/2\), \(S=a+b\), \(D=S-B>0\). The four competitors varying only the first-plane normal among \(\pm d+a/2\), or only the second-plane normal among \(\pm e+b/2\), require \(a,b>2D\), \(|d|<a/2-D,\ |e|<b/2-D\). Conversely under these inequalities all first-plane competing normals are at most \(a-D\) (including \(-a\)), and all second-plane competitors at most \(b-D\); all 35 constraints follow. The change of variables uses unit Jacobian. For fixed \(S\), the \((d,e)\)-section integrated over \(a\in(2D,S-2D)\) has volume \((S-4D)^3/6\). Integrating \(S\) from \(A\) to \(A+\eta\) gives
\[
 \operatorname{vol}(W_q)=\big[(4B-3A)^4-(4B-3A-3\eta)^4\big]/72.
\]
For \(w\in[i/2000,(i+1)/2000]\) with \(0\le i<50\), take \(v=(i+1)/2000\). The sum of three wedge volumes and the lower endpoint's \(w(1-w)/48\) is at least \(1/2000\). The 50 comparisons and positivity of the section width are checked by exact rational integer products in check.cjs. For \(1/40\le w\le2/25\), \(w(1-w)/48\ge39/(40^2\cdot48)>1/2000\), and for \(w\ge2/25\), \(w/160\ge1/2000\). The torus measure inequalities now apply for every admitted shape. Taking critical determinants and the limit proves the result.

Prior work used small norm balls at the balanced shape and then paid for dilation; the polyhedral wedges are cut and packed directly in the true nearby norm. Internally independently checked by reconstructing the parity and volume arguments and replaying the 50 rational guards. See [3975](../six-mark-volume-gap-and-diameter-bounds-3975/theorem.md) for the critical determinant argument and its source references. No external refereeing or priority claim.
