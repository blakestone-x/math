"""Exact bounds by the neighboring rational interval checker. Assertions required."""
from pathlib import Path
from fractions import Fraction as Q
from math import isqrt
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-19-nine-poles'))
from exact import C, S, pi, psi, tau
if not __debug__: raise RuntimeError('Enable assertions')

def bounds(y,n=24):
    def txt(q):
        a,b=divmod(abs(q),10**n)
        return ('-' if q<0 else '')+str(a)+'.'+str(b).zfill(n)
    return '('+txt(y.l*10**n//S)+', '+txt(-((-y.h*10**n)//S))+')'
s=isqrt(3*S*S)
sqrt3=C.raw(s,s+1,0,0)
poles=[C(0,-1)+y for y in (C(),sqrt3,-sqrt3)]
def evaluate(h):
    m,A,G=C(),C(),C()
    for z in poles:
        t=z*z
        Qprime=2*z*((t*t-4*t+16)+(1+t)*(2*t-4))
        for sign,a,b in [(-1,4,Q(1,2)),(1,-8,Q(1))]:
            R=4*((z+sign)*(z+sign)+1)/Qprime
            y,d=psi(Q(1,2)+tau*(a+b*h*z))
            m+=2*(R*y).re()
            A+=2*(z*R*y).re()
            G+=2*(z*z*R*tau*b*d).re()
    return Q(1,2)+m/(10*pi/7),h*h*A,2*h*A+h*h*G
m,A,G=evaluate(C(Q(1,4)))
assert A.l>Q('.1087')*S
print('h = 1/4, A',bounds(A),'m',bounds(m))
l=Q('3.4852557526962618778128015592')
h=Q('3.4852557526962618778128015593')
assert evaluate(C(l))[1].l>0 and evaluate(C(h))[1].h<0
z=C.raw(C(l).l,C(h).h,0,0)
m,A,G=evaluate(z)
assert G.h<-9*S
print('critical h',bounds(z,28))
print('critical m',bounds(m))
print('critical derivative of A',bounds(G))
