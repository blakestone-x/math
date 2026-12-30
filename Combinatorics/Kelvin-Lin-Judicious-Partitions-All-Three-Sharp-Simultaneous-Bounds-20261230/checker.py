from fractions import Fraction as Q
from itertools import combinations
import sympy as s
k,t,w,d,z,P,eps,sig,a=s.symbols('k t w d z P eps sig a')
q=k-1
T=lambda x:x*(x+1)/2
m=T(k*t); tau=T(t); L=T(q*t-1); R=m-k*tau
U=m-(2*k-1)*w+q*d+k*z-P
assert s.simplify(R-L-q*tau)==0
assert s.simplify(U-T(q*t)-(q*(d-t)-(2*q+1)*(w-tau)+k*z-P))==0
assert s.simplify(w-d+tau+2*U/q-2*m/k-(d-t-(3+2/q)*(w-tau)+2*k*z/q-2*P/q))==0
assert s.simplify(U+q*(w-d)-(m-k*(w-z)-P))==0
gk=m/k-(k-1)*k*t/(2*k)
gq=lambda x,h:x/q-(q-1)*h/(2*q)
assert s.simplify(tau+gq(L,q*t-1)-gk-(q-1)/(2*q))==0
# For h(U)=qt-1+sig, substitute delta via the U identity
u2=T(q*t-1+sig)
delta=(u2-L-(2*q+1)*eps+P)/q
assert s.simplify(tau-eps-delta+gq(u2,q*t-1+sig)-gk-((q-1)/(2*q)+k*eps/q-P/q-(q-1)*sig/(2*q)))==0
assert s.simplify(T(s.Rational(3,2)*q-1)-k-T(q-s.Rational(3,2))-(5*q*q-6*q-11)/8)==0
def gamma(k): return Q((k-2)**2-(k%2),8*k)
for K in range(7,10001):
    Qq=K-1
    D=gamma(K)-gamma(Qq)
    v=Q((K-3)*(K+1) if K%2 else (K-2)*(K+2),8*K*Qq)
    assert D==v and D>gamma(K)/Qq and D>Q(1,16)
    assert Q(7*K,16*Qq)>Q(7,16)
# Test new low-degree lemma for all labelled simple graphs through 6 vertices.
count=0
for N in range(2,7):
    E=list(combinations(range(N),2))
    for mask in range(1,1<<len(E)):
        w=mask.bit_count(); deg=[0]*N
        for j,(i,l) in enumerate(E):
            if mask>>j&1: deg[i]+=1;deg[l]+=1
        assert sum(0<x and x*(x+1)<=2*w for x in deg)>=2
        count+=1
print('PASS 7 exact symbolic identities; 9994 gamma/loss parameter checks; '+str(count)+' nonempty labelled graphs n<=6 low-degree lemma.')
