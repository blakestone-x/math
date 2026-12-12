# The six-label stratum with larger four-step chord equal to the second distance

Within the same 15-hull isolated-path case, consider the exactly-six-known-label stratum \(R=\lambda a=1,\ u>v\); length 1 is the second-largest global distance, *not* the diameter. Then no realization exists. This does not by itself treat simultaneous collisions with fewer known labels.

The geometric parameterization follows from \(4\sin(u/2)\cos((u+v)/2)=2[\sin(u+v/2)-\sin(v/2)]\). Thus \(\sin(u+v/2)=1/2+\sin(v/2)\). Since \(0<u,v<\pi/3\), the sum \(u+v/2\) is strictly below \(\pi/2\), so the positive cosine root is unambiguous. At each \(y=\tan(v/2)\), let \(s_y=\sin(v/2)=y/\sqrt{1+y^2}, c_y=1/\sqrt{1+y^2}, Q=1/2+s_y,H=\sqrt{1-Q^2}\). Then \(\cos u=Hc_y+Qs_y,\ \sin u=Qc_y-Hs_y,\ x=\sin u/(1+\cos u)\). The checker uses certified dyadic square roots: a numerical starting guess for the integer square root is adjusted and proved by exact BigInt squaring. The six old squared lengths are those of \(1,a,b,t,\lambda b,f\).

The upper endpoint \(y<1/2\) is as in the [side-collision proof](../unequal-collisions-813/six-side.md). If \(y\le1/1024\), then \(a=1/\lambda\ge1/2,\ b\le2y,\ \lambda b\le4y,\ ab\le2y\) since \(a<1\). The identities \(t^2=1-\lambda ab,\ f^2=1-\lambda(\lambda^2-1)ab\) give \(f,t>1/2\). Thus among the six old labels only the two smaller side labels \(b,\lambda b\) can be below \(1/2\). There is at most one novel nondiametral label. It follows that \(L_4\ge1/2,\ L_2\le4y\), contradicting \(L_4\le7\cdot5\,L_2\). Again cover \(1/1024\le y\le1/2\).

Use the six-known anchor-triple cover, circumcenter charts, one shared novel-length interval, formal graph tests and rigorous outward dyadic arithmetic of the [side-collision theorem](../unequal-collisions-813/six-side.md). To accelerate gap tests, chain any successive gap inequalities, \(L_j \le L_i\prod_{i\le k<j}g(k)\), testing only when the scaled comparison is in the exact integer range. The script skips rather than discards a potentially overflowing comparison. It also discards intervals necessarily having \(v>u\).

All 10046 tested parameter intervals resolved; the deepest undecided level was 14. The maximum subdivision level allowed was 19.

[Checker](verify_R_equals_d.cjs) · [Replay](R-equals-d.out).
