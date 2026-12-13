"""Independent cap-integral lower bound: a piecewise-linear chord minorant.
All arithmetic integer or rational. No author table or quadrature reused.
"""
from math import isqrt
from fractions import Fraction as Q
N=400
G=1024
U=10**12
a=Q(57,100)
p=Q(13,100)
alpha=Q(866026,10**6)
assert alpha**2>Q(3,4) and alpha+p<1
# f(s) = sqrt(1-s²) is concave. Chords of rounded-down endpoint values
# lie below f on the whole interval, including when cut at arbitrary positions.
y=[isqrt((G**2-i*i)*U**2)//G for i in range(G+1)]
S=[0]
for u,v in zip(y,y[1:]): S.append(S[-1]+u+v)
def primitive(x):
    assert 0<=x<1
    a,b=x.numerator*G,x.denominator
    i,h=divmod(a,b)
    return Q(S[i]*b*b+2*y[i]*h*b+(y[i+1]-y[i])*h*h, 2*G*U*b*b)
def payment(length,rate):
    return primitive(length*rate)/rate
assert Q(13,10)*a+payment(Q(9,10),alpha)>Q(127,100)
assert payment(Q(7,20),alpha)+payment(Q(13,20),alpha)+Q(13,40)>Q(127,100)
# Right powers are upper bounds; horizontal costs integrated with the chord.
marginal=[(2*primitive(alpha+p)-primitive(alpha)-primitive(alpha+p*Q(i+1,N)))/p for i in range(N)]
best=Q(10)
at=None
for i in range(N//10,13*N//20):
    b=Q(i,N); B=b+Q(1,N)
    for j in range(N):
        t=Q(j,N); T=t+Q(1,N)
        bound=p*a/B+payment(1-B*T,alpha)+b*(payment(t,alpha*B+p)+marginal[j])
        if bound<best: best=bound; at=(i,j)
assert best>Q(127,100)
print("chord grid",G,"rectangle count",N*(13*N//20-N//10),
      "min lower in billionths",int(best*10**9),"at",at)
print("total at zero loss, lower millionths",
      int(10**6*(Q(1,2)+4*a*Q(866025,10**6)+2*Q(127,100))))
