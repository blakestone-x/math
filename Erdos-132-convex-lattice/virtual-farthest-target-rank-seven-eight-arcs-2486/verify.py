"""Exact local tests for the virtual farthest-target rank bounds.
The source-shift incidences follow the seven-step proof in 2454.
No floating-point decisions or random inputs.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product,combinations
from math import factorial


def classify(a,b):
    n=len(a)
    if any(x<=max(a[i:i+2]) for i,x in enumerate(b)):
        return 'nest'
    kind=''.join('B' if x==2 else 'S' if a[i:i+2]==(1,1)
                 else 'E' for i,x in enumerate(b))
    B=kind.count('B')
    E=kind.count('E')
    if B==n-1:
        return 'all-B'
    if 'BB' in kind:
        if 2*B+3*E>=12:
            return 'turns'
        if B>=3 and ('BS' in kind or 'SB' in kind):
            return 'short'
    # edges that are guaranteed unchanged by +1
    links=[set() for i in range(n)]
    for i,j in combinations(range(n),2):
        if j-i==1:
            same=a[i]==a[i+1]
        elif j-i==2:
            same=b[i]==b[i+1]
        else:
            same=3 in b[i:j-1] and 3 in b[i+1:j]
        if same:
            links[i].add(j)
            links[j].add(i)
    for i in range(n):
        for j in links[i]:
            A={i,j}
            while True:
                Z=A|{t for t in range(n) if len(links[t]&A)>=2}
                if Z==A:
                    break
                A=Z
            if len(A)==n:
                return 'shift'
    assert n==6
    w=''.join(str(x) for x in a)
    if kind[0]=='B':
        reason='B0'
    elif kind[0]=='S':
        assert B==E==2
        reason='S0'
    else:
        assert a[0]+a[1]==3
        if 'BB' in kind:
            reason='E-BB'
        elif 'S' in kind:
            assert B>=2
            reason='E-short'
        else:
            assert 'EE' in kind and ('EB' in kind or 'BE' in kind)
            assert any(w[t:t+3]=='121' and kind[t:t+2]=='EE' for t in range(4))
            assert any((w[t:t+3],kind[t:t+2]) in [('211','EB'),('112','BE')] for t in range(4))
            reason='E-three'
    print(w,kind,reason)
    return 'residual'


for n in (6,7):
    C=Counter(classify(a,b) for a in product([1,2],repeat=n)
              for b in product([2,3],repeat=n-1))
    assert sum(C.values())==2**(2*n-1)
    assert C['residual']==(14 if n==6 else 0)
    print('steps',n,'cases',sorted(C.items()))

def sin_partial(t,k):
    return sum((-1)**i*t**(2*i+1)/factorial(2*i+1) for i in range(k+1))
L=[175,270,349,394]
H=[177,272,351,395]
for i,j in enumerate(range(3,7)):
    lo=sin_partial(F(314,100)*j/13,5)
    hi=sin_partial(F(22,7)*j/13,6)
    assert 0<lo<hi and L[i]<400*lo**2 and 400*hi**2<H[i]
print('13-gon: lower and upper hundredths',L,H)
for i in range(2):
    assert L[i+1]-H[i]>H[i+2]-L[i+1]
x=F(H[3]-L[1],L[1]-H[0])
assert x<=F(135,100) and 100*(x-1)**2+x*H[0]<L[1]
assert F(7,1)/(F(22,7)-1)>3
assert F(173,100)**2<3
assert F(1932,1000)**2>2+F(17321,10000) and F(17321,10000)**2>3
print('remaining radial ratio at most',x,'all tests passed')
