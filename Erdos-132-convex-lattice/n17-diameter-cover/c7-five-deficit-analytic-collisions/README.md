# Six exact angular-identity exclusions in the N17 five-deficit C7 ledger

Among the [26 remaining profiles](../c7-five-deficit-frequency-filter/README.md), six fail exact angular identities. After excluding them, the 17-point case has **20 necessary profiles on 10 words**. In particular the second novel level \(X\) is **strictly greater than the third-smallest old side level**, since the sole gap-2 profile is removed (gaps 0 and 1 were already empty). The six exclusions below are pure local geometry; it is the scope of the input 26 that makes the resulting count N17-only.

Write \(f(x,y)=2\arcsin(\sqrt{F(x,y)}/2)\) for the virtual angle of the three-edge chord. Suppose a profile contains \(f(x,x)=z\) and \(f(x,y)=y\). The first equation gives \(2\cos x-1=2\sin(z/2)\), using \(F(x,x)=(2\cos x-1)^2\) and \(x<\pi/3\). The second gives \(\cos(x+y)=\cos x-1/2\) by cancellation of \(2-2\cos y\). In particular the cosine is positive, and \(0<x+y<2\pi/3\) then implies \(x+y<\pi/2\). These are the positive complementary angles for the common value, so
\[
 2x+2y+z=\pi.
\]

## Four weighted-sum contradictions

All four profiles in the table have assignment \(\texttt{5:HXX432}\) on lexicographically sorted adjacent rank pairs. Their equations identify \(x,y,z\) as follows in zero-based angle ranks.

| Word | \(x\) | \(y\) | \(z\) |
| --- | ---: | ---: | ---: |
| \(\texttt{0122343}\) | 2 | 3 | 4 |
| \(\texttt{0123443}\) | 4 | 3 | 2 |
| \(\texttt{0132234}\) | 2 | 3 | 4 |
| \(\texttt{0132344}\) | 4 | 3 | 2 |

Each word's actual angle sum is \(2x+2y+z+a_0+a_1>\pi\), contradicting the exact sum \(\pi\).

## The last gap-2 profile

The word \(\texttt{0111342}\) with assignment \(\texttt{2:H443X1}\) is \(a,b,b,b,d,M,c\) in increasing ranks \(a<b<c<d<M\). Its equations include \(f(b,b)=M\) and \(f(b,d)=d\), giving the same identity \(2b+2d+M=\pi\). Put \(q=e^{-ib}\), \(r=e^{-id}\), \(A=e^{-ia}\). The successive seven unit edges are proportional to
\[
 1,\ -A,\ Aq,\ -Aq^2,\ Aq^3,\ -Aq^3r,\ Aq^3r e^{-iM}.
\]
Since \(e^{-iM}=-q^{-2}r^{-2}\), their sum is \(1-A(1-q+q^2-q^3+q^3r+q/r)\). But
\[
 q^3r+q/r=2q^2\cos(b+d)=q^2(2\cos b-1)=q^3+q-q^2.
\]
Closure would force \(A=1\), impossible for \(0<a<\pi/3\). This excludes the entire last gap-2 profile without any angular box estimate.

## An exact vanishing five-edge block

Independently, \(f(x,y)=y\) prohibits four successive turns \(y,x,x,y\) in a diameter seven-cycle. Put \(C=e^{-ix}\), \(D=e^{-iy}\). The equality gives \(CD+(CD)^{-1}=C+C^{-1}-1\). Multiplying by \(CD\) and rearranging yields \(D-DC+DC^2=C^2D^2+1\). Therefore the five unit edges of this block sum, up to a unit factor, to
\[
 1-D+DC-DC^2+C^2D^2=0.
\]
The remaining two consecutive unit edges of the closed seven-cycle would then have to be antiparallel, contrary to their strictly positive turn deficit. The remaining profile \(\texttt{0132234 / 5:HXXX32}\) has consecutive ranks \(3,2,2,3\) and \(f(a_2,a_3)=a_3\), so it is impossible as well.

The exact checker authenticates the 26-key input, verifies the required pair labels and word multiplicities or block occurrence, and drops only these six keys. The surviving gap counts are \(11,5,4\) in gaps 3, 4, 5. Use --profiles for the canonical list.
