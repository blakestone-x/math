"""Fixed-step avoidance asymptotics. Python 3.10+, standard library."""
from fractions import Fraction as Q
from math import comb, factorial, prod
from functools import lru_cache
from itertools import permutations, product

def falling(x,k):
    return prod(range(x-k+1,x+1))

def one_minus(P,k):
    return [P[0]] + [P[j] - k*P[j-1] for j in range(1,len(P))]
def divide(P,k):
    R = [P[0]]
    for c in P[1:]: R.append(c + k*R[-1])
    return R
def mseries(P,Q,m):
    R = [0]*(m+1)
    for i,x in enumerate(P):
        if i>m: break
        for j,y in enumerate(Q[:m+1-i]): R[i+j]+=x*y
    return R

@lru_cache(None)
def E(b,h,i,j):
    # sum of e_i(ell) e_j(ell) over positive ordered lengths with sum b+h
    if not b: return int(h==i==j==0)
    N=b+i+j
    return sum(comb(b,i)*comb(i,c)*comb(b-i,j-c)*
            sum(comb(c,a)*comb(N+h-a-1,h-a) for a in range(min(c,h)+1))
            for c in range(max(0,i+j-b),min(i,j)+1))

def poly(b,h,m,r,s):
    k=b+h
    base=[1]+[0]*m
    for a in range(k,k+b): base=one_minus(base,a)
    for a in range(k): base=divide(base,a)
    inv=[[1]+[0]*m]
    for i in range(1,min(m,b)+1):
        inv.append(divide(inv[-1],k+i-1))
    out=[0]*(m+1)
    for i in range(min(m,b)+1):
        for j in range(min(m-i,b)+1):
            c=falling(1-r,i)*falling(1-s,j)*E(b,h,i,j)
            if not c: continue
            for a,d in enumerate(mseries(inv[i],inv[j],m-i-j)):
                out[a+i+j]+=c*d
    return mseries(base,out,m)
def expand(M,r,s,w):
    coeff=[Q(0)]*(M+1)
    for h in range(M+1):
        d=2*M-h
        values=[poly(b,h,M-h,r,s) for b in range(d+5)]
        for i in range(d+1):
            for j,v in enumerate(values[0]):
                if i>h+2*j: assert v==0
                coeff[j+h]+=Q((-1)**h*(-w)**i*v,factorial(i))
            values=[[y-x for x,y in zip(a,b)] for a,b in zip(values,values[1:])]
        assert all(not any(t) for t in values)
    return coeff
if __name__=='__main__':
    for r,s in [(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(1,2),(2,3)]:
        for w in (1,2):
            print(r,s,w,' '.join(map(str,expand(12,r,s,w))))
