from itertools import product,permutations
from collections import Counter,defaultdict
from fractions import Fraction
from math import lcm
import sympy as S
z=S.Symbol('z')
def words(n,q):
    blocks=defaultdict(list)
    for w in product(range(q),repeat=n):
        blocks[tuple(w.count(k) for k in range(q))].append(w)
    return blocks
def swap(w,i):
    return w[:i]+(w[i+1],w[i])+w[i+2:]
def predict(ws,m,mus,scale):
    pol=S.Poly(1,z)
    cc=Counter(ws[0])
    for a in cc:
        for b in set(w[:i]+w[i+1:] for w in ws for i in range(m+1) if w[i]==a):
            i=0
            while i<m:
                if b[i]<a: i+=1;continue
                j=i
                while j<m and b[j]>=a: j+=1
                dec=[s for s in range(i,j) if b[s]==a]
                dims=sum(1 if b[s]==a else 2 for s in range(i,j))
                alpha=mus[a]*(1-mus[a])
                # Weighted matching polynomial in formal z^-1, via exponent dictionary.
                dic0={0:Fraction(1)};dic1={0:Fraction(1)}
                for u,v in zip(dec,dec[1:]):
                    dic2=dict(dic1)
                    for power,vv in dic0.items():dic2[power+2*(v-u)]=dic2.get(power+2*(v-u),0)-alpha*vv
                    dic0,dic1=dic1,dic2
                pp=sum(S.Rational(vv.numerator,vv.denominator)*scale**power*z**(dims-power) for power,vv in dic1.items())
                pol*=S.Poly(pp,z);i=j
    return pol
def actual(ws,m,mus):
    states=[(i,w) for i in range(m) for w in ws]
    ix={v:i for i,v in enumerate(states)}
    scale=lcm(*(mu.denominator for mu in mus))
    mat=S.zeros(len(states))
    for idx,(i,w) in enumerate(states):
        a,b=w[i:i+2]; ww=swap(w,i)
        dl=Fraction(1) if a>b else Fraction(0) if a<b else mus[a]
        for d,p in [(-1,dl),(1,1-dl)]:
            if p and 0<=i+d<m: mat[idx,ix[i+d,ww]]=int(p*scale)
    return mat,scale
num=nstates=0
for q,mmax in [(2,5),(3,3)]:
    plist=[tuple(Fraction(x,4) for x in v) for v in [(0,4) if q==2 else (0,2,4),(2,2) if q==2 else (2,2,2),(1,3) if q==2 else (1,3,2)]]
    for m in range(1,mmax+1):
        for _,ws in words(m+1,q).items():
            for mus in plist:
                mat,scale=actual(ws,m,mus)
                p1=S.Poly(mat.charpoly(z).as_expr(),z)
                p2=predict(ws,m,mus,scale)
                assert p1==p2,(q,m,ws[0],mus,p1,p2)
                num+=1;nstates+=mat.rows
print('exact characteristic polynomial comparisons:',num,'total state dimensions:',nstates)
