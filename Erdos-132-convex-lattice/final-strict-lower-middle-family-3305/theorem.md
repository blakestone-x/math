# Complete strict lower-middle mark-and-arm closure

**Theorem.** Let \(S\) be \(n=25\) or \(26\) distinct planar sites with three largest distances \(D>1>d\); put \(p=D^2-1,\delta=1-d^2,\sigma=D-1\). Assume the original minimum is at least \(\sqrt{D^2-1/4}-\sqrt3/2\), the original diameter graph has \(h\ge4\) edge-bearing forest components and a retained path of order \(R\ge8\), and there are no pins or hidden leaves. If \(2p/3<\delta<p-2\sigma^2\), then two distances occur on at most \(n\) original unordered pairs each. All original switch, vacant-leg and occupied-arm defects permitted in 3293 are allowed, with either actual cut status. This completes that strict lower-middle long-path family, not the upper threshold with arbitrary defects, pins/hidden, short paths or the unrestricted Erdős #132 conjecture.

## The exact last original row

By the independently checked reduction of 3304, a putative failure has \(n=26\), no cuts, an original \(P_8\) with three bare components, and both original missing switches directly paid at \(d\). Their chord indices are \(1,2\) or the actual reflection. Each of the three consecutive damaged interior centers has exactly one true single paying both original same-row flanks. The equal two outer central half gaps \(x\) are strictly larger than the middle central half gap \(c\). For each outer center its other neighboring switch is actually marked. Let \(l\) be the other half gap for one such outer center. All real half gaps lie in \((0,\pi/6)\), and \(l<c<x\): the switch deficits \(p\) and \(p+\delta\) at the same central gap \(x\) are ordered by strict monotonicity, as in 3304.

Write \(P(u,v)=8D^2\sin u\sin v\cos(u+v)\) for the exact deficit from \(D^2\) of an original three-edge switch chord square, and
\[
 F(t)=\arcsin\!\left(D\sin t+\frac{\delta}{4D\sin t}\right)-t .
\]
By the actual two-neighbor wedge formula of 3304, the middle and the selected outer center require, respectively,
\[
  F(x)=c,\qquad F(l)+F(c)=2x,
\]
and their original switch lengths give \(P(x,c)=p+\delta,\ P(l,x)=p\). We show these requirements are incompatible. All uses of arcsine below are on the physical domain given by the supposed actual singles.

## The middle equality forces \(x<3/10\)

Set \(t=\sin^2x\), \(r=\delta/p>2/3\), and write \(A=\cos x,\ B=\cos(x+c)\), both positive. From \(F(x)=c\) put
\[
 k=\frac{\sin(x+c)}{\sin x}=D+\frac{\delta}{4Dt}.
\]
Then \(\sin c=\sin x(kA-B)\) and \(P(x,c)=8D^2t B(kA-B)=p+\delta\). Writing \(M=kA/B\), we have \(M-1=(p+\delta)/(8D^2tB^2)\). Since \((kA)^2-B^2=k^2-1\),
\[
 (p+\delta)(M+1)=8D^2t(k^2-1)=8D^2tp+4D^2\delta+\frac{\delta^2}{2t}.
\]
Eliminating \(M\) and dividing by \(p>0\) yields the exact identity
\[
 8D^2t=2-(2+4p)r+\frac{p}{8t}\left(\frac{(1+r)^2}{D^2 B^2}-4r^2\right).
\]

Suppose \(t\ge87/1000\). Use \(t<1/4,\ D^2<676/625,\ \delta<p<51/625\) to obtain
\[
 B^2=1-D^2t-\delta/2-\frac{\delta^2}{16D^2t}
 >1-\frac{676}{2500}-\frac{51}{1250}
       -\frac{(51/625)^2}{16(87/1000)}
 >2/3.
\]
The bracket in the identity is consequently bounded above by \(3(1+r)^2/2-4r^2\le43/18\); the last quadratic decreases for \(r\ge2/3\). Since \((43/18)/(8(87/1000))<7/2\), the identity implies \(8D^2t<2/3+(5/6)p\). But it is at least \((87/125)(1+p)\). The lower bound strictly exceeds the preceding upper bound for \(0<p<51/625\) (difference \(11/375-(103/750)p>0\)). Contradiction. Thus \(t<87/1000<\sin^2(3/10)\) by the first two sine Taylor terms, so \(x<3/10\).

## The outer wedge cannot then be paid at both flanks

The arcsine derivative comparison in 3304 gives \(F(z)\ge \delta/(4D\sin z\cos z)\) for \(z=l,c\). Divide by \(2D\sin x\) and use the two actual deficits:
\[
 \frac{F(l)+F(c)}{2D\sin x}
 \ge \delta\left(\frac{\cos(l+x)}{p\cos l}
                +\frac{\cos(c+x)}{(p+\delta)\cos c}\right).
\]
For each \(z=l,c\),
\[
 \frac{\cos(z+x)}{\cos z}=\cos x-\tan z\sin x,\qquad
 \tan z\sin x=\frac{P(z,x)}{8D^2\cos(z+x)\cos z}.
\]
Here \(l,c<x<3/10\), so \(\cos x,\cos l,\cos c>191/200\), and both \(\cos(z+x)>41/50\), by the cosine quadratic bound. Consequently the displayed angular ratio is greater than
\[
 \frac{191}{200}\left(\frac{\delta}{p}+\frac{\delta}{p+\delta}\right)
             -\frac{8}{25}\frac{\delta}{D^2}
 >\frac{382}{375}-\frac{8}{25}\frac{p}{D^2}.
\]
The factor \(8/25\) is valid because \(1/[4(41/50)(191/200)]<8/25\). For every \(D>1\),
\[
 \frac{382}{375}-\frac{8}{25}\frac{D^2-1}{D^2}>\frac{200}{197D};
\]
after multiplication by \(D^2\), the difference is \((262/375)D^2-(200/197)D+8/25\), positive at one and strictly increasing thereafter. But \(\sin x\ge x(1-x^2/6)>(197/200)x\), which would make the ratio \(x/(D\sin x)<200/(197D)\) if the outer saturation equality held. Contradiction.

The middle and the one selected outer center therefore cannot both pay their two original flanks. This excludes the exact final row of 3304 and proves the claimed strict lower-middle family. No geometric cases outside the hypotheses are inferred. The argument is analytic; the accompanying exact rational check only checks the displayed constant comparisons.
