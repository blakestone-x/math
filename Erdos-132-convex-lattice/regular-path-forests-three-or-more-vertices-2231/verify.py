"""python3 -IB verify.py | cmp - replay.txt"""
from fractions import Fraction as Q
def f(x):return Q(str(x))
a=f(.1849)
c=f(.9828)
K=f(.931)
L=f(1.923)
r=f(.923)
R=f(1.03)
p=Q(355,113)
assert p/17<a and 1-a*a/2>c and 1-2*a*a>K and 1-9*a*a/2>f(.846)
assert 2-9*a*a/4>L and 2/L<Q(5,4)
assert 6/(2+2*K)<f(1.56) and 1+f(1.56)*(1-c)<R
assert 9*p*p/(16*17)<f(.327)
assert L*L>2*R*R and L-R==f(.893)
def sinlo(x):return x-x**3/6
def sinhi(x):return sinlo(x)+x**5/120
def coshi(x):return 1-x*x/2+x**4/24
assert L/(2*R)>coshi(f(.37))
assert f(.077)/f(1.786)<sinlo(f(.045))
assert sinhi(f(.83))<Q(3,4)
assert f(2.327)/L<f(1.22)
assert (f(4.5)*a)**2<3*(2-a*a/3)**2
assert 6/(2*r+2*K)<f(1.62) and 2/(2+L)<f(.52)
assert f(2.66)+Q(3,4)*f(2.14)==f(4.265)<f(4.39)<(4*c*c+4*c+1)/2
assert r*L*L/4>f(.85) and 3<1+r+2*c
assert 16/(1+r+2*c)<5 and 50*(1-c)<2*r*r
assert 2*c-1/(2*c)>1+(1-r*r)/(r*(1+r+2*c))
assert 4*K*(1+c)>4
print('rational guards pass')

def gaps(n,k):
    if k==1:
        if n>=4:yield(n,)
        return
    for i in range(4,n-4*(k-1)+1):
        for tail in gaps(n-i,k-1):yield(i,)+tail
count=arcs=0
for H in range(17,36,2):
    for h in range(4,H//4+1):
        for w in gaps(H,h):
            count+=1
            holes={sum(w[:j]) for j in range(h)}
            kept=set(range(H))-holes
            assert all(sum((j+u)%H in kept for j in kept)==H-2*h for u in [1,3])
            k4,k6=w.count(4),w.count(6)
            assert H>=5*h-k4+k6
            N=[sum((j+u)%H in holes for u in [-2,2]) for j in sorted(kept)]
            assert N.count(2)==k4 and N.count(1)==2*h-2*k4
            assert sum((j-3)%H in holes and (j+3)%H in holes for j in range(H))==k6
            assert sum((j+u)%H in kept for j in holes for u in [-4,4])==2*h-2*k4
            for P,q in zip(sorted(kept),N):
                if q<2:continue
                arcs+=1
                for X in (P-1,P+1):
                    assert all((X+u)%H in kept for u in [-2,0,2])
print('gap words:',count,'flexible supports:',arcs)

