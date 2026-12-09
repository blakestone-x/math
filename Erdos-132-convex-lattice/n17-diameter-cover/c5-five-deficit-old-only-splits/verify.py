# Five-deficit C5 old-only splits. Python 3 / SymPy 1.14.
import itertools
from fractions import Fraction as F
from functools import lru_cache
import sympy as s

rims=[w for w in itertools.permutations(range(5)) if w[0]==0 and w[1]<w[-1]]
assert len(rims)==12
def feasible(lines,B,edges=()):
    lo,hi=F(0),F(1)
    def put(p,q):
        nonlocal lo,hi
        if p==0:
            return q>0
        r=F(-q,p)
        if p>0:
            lo=max(lo,r)
        else:
            hi=min(hi,r)
        return lo<hi
    for i in range(1,5):
        if not put(lines[i][0]-lines[i-1][0],lines[i][1]-lines[i-1][1]):
            return None
    if not put(-lines[4][0],B-lines[4][1]):
        return None
    for a,b in edges:
        if not put(lines[a][0]+lines[b][0],lines[a][1]+lines[b][1]-B):
            return None
    return lo,hi

def profiles(n,i=0,forms=()):
    if i==5:
        yield forms
    elif i in (0,n):
        yield from profiles(n,i+1,forms+(((1,0) if i==0 else (0,1)),))
    else:
        for a,b in itertools.combinations_with_replacement(range(i),2):
            q=(forms[a][0]+forms[b][0],forms[a][1]+forms[b][1])
            yield from profiles(n,i+1,forms+(q,))

w=s.symbols("w")
@lru_cache(None)
def field(B):
    K=s.QQ.algebraic_field(s.exp(-s.pi*s.I/B))
    assert s.simplify(K.to_sympy(K.unit)-s.exp(-s.pi*s.I/B))==0
    return K,K.unit

def closure_gcd(rim,forms,A,B):
    order=[forms[rim[(2*j)%5]] for j in range(5)]
    K,eta=field(B)
    acc=[(0,0)]
    for a,b in order[:-1]:
        x,y=acc[-1]
        acc.append((x+B*a-A*b,y+b))
    lo,hi=min(x for x,_ in acc),max(x for x,_ in acc)
    left,right={},{}
    for j,(x,y) in enumerate(acc):
        l,r=(x-lo,),(hi-x,)
        left[l]=left.get(l,K.zero)+(-1)**j*eta**y
        right[r]=right.get(r,K.zero)+(-1)**j*eta**(-y)
    f=s.Poly.from_dict(left,w,domain=K)
    g=s.Poly.from_dict(right,w,domain=K)
    return s.gcd(f,g)

C=[0]*4
degrees=[]
for n in range(1,5):
    for P in profiles(n):
        C[0]+=1
        A=sum(a for a,_ in P)
        B=sum(b for _,b in P)
        L=[(B*p-A*q,3*q) for p,q in P]
        if not feasible(L,B):
            continue
        C[1]+=1
        for rim in rims:
            if rim.index(n) not in (2,3):
                continue
            C[2]+=1
            edges=[(a,rim[(i+1)%5]) for i,a in enumerate(rim)]
            if not feasible(L,B,edges):
                continue
            C[3]+=1
            d=closure_gcd(rim,P,A,B)
            assert d.degree()==0,(rim,P,A,B,d)
            degrees.append(d.degree())
assert C==[288,35,210,18],C
print("old-only splits / sorted viable / permitted rim indexed / adjacent-sum feasible",*C)
print("closure gcd degrees",",".join(map(str,degrees)))
print("PASS: no old-only three-leaf chart")
