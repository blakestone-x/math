"""Check the classification and extrema in four.md with SymPy."""
from sympy import symbols, Matrix, factor, prod, Rational as Q, limit
from itertools import combinations
if not __debug__:raise RuntimeError("Enable assertions.")
a,b,t,r=symbols('a b t r',positive=True)
P=[a,b,1-b,1-a]
Z=[b,a,1-a,1-b]
D=a*(1-a)+b*(1-b)
d=b-a
def coeff(w,n):
    def term(seq):
        v=prod(seq[::2])/prod(seq[1::2])
        return 1/v+(0 if n%2 else v)
    return sum(term(seq) for seq in combinations(w,n))
def response(w):
    return t*(coeff(w,2)+4+(coeff(w,4)-2)*t**2)/(coeff(w,1)+coeff(w,3)*t**2)
for W in [P,Z]:
    assert factor(response(W)-t*(2*D+d**2*t**2)/(D+(D+d**2)*t**2))==0
bad=[b,1-a,a,1-b]
diff5=(coeff(P,4)-coeff(bad,4))*coeff(P,1)-(coeff(P,2)+4)*(coeff(P,3)-coeff(bad,3))
assert factor(diff5-(2*a-1)*(2*b-1)*D/(a*b*(1-a)*(1-b))**2)==0
print('Transfer response and obstruction passed.')
def peak(W,i):
    J=factor((2+sum(sum(W[:j])/W[j] for j in range(4)))/sum(1/x for x in W))
    slopes=[(J-sum(W[:j]))/W[j] for j in range(4)]
    return J,factor(sum(slopes[:i])-Q(i,2)+slopes[i]**2/2),factor(slopes[i])
J,V,z=peak(P,1)
K,U,y=peak(Z,2)
assert factor(z-a*(2-a-b)/D)==0
assert factor(y-a*d/D)==0
assert factor(J-K+d)==0
assert factor(U-2-d*d*(a*(2-a)+2*b*(1-b))/(2*D**2))==0
assert factor(V-U-d*d*(1-d)*(1-a-b)/(2*D**2))==0
print('Peak formulas passed.')
assert limit(factor((V/U).subs({a:r**2,b:r})),r,0)==Q(5,4)
for av,bv in [(Q(1,4),Q(1,2)),(Q(1,6),Q(1,2)),(Q(1,10),Q(1,2)),(Q(1,20),Q(2,5))]:
    par={a:av,b:bv}
    print('a, b =',av,bv,'ratio',factor((V/U).subs(par)))
print('Sharp limit 5/4 passed.')

# Optimize at conductivity contrast 25. D is decreasing in b above 1/2.
obj=factor((V/U-1).subs(a,Q(1,6)))
lo,hi=Q(53471,100000),Q(53472,100000)
assert obj.diff(b).subs(b,lo)>0 and obj.diff(b).subs(b,hi)<0
assert obj.subs(b,lo)>Q(36,1000)
av=Q(1,6)
d0,d1=lo-av,hi-av
den=4*(av*(1-av)+hi*(1-hi))**2+d0**2*(av*(2-av)+2*hi*(1-hi))
assert d1**2*(1-d0)*(1-av-lo)/den<Q(361,10000)
print("At contrast 25, optimal gain lies in (3.60%, 3.61%).")
