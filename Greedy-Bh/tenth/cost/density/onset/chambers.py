"""Exact changes of active bases and their signed Brion contributions."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import combinations
from math import comb, factorial, gcd, lcm
from operator import mul as product

from bridge import (H,L,HERE,B9,B8,M9,M8,C9,C8,check,inverse,polytope,
                    dot,mul,rays,enclose,S,ORDINARY)
from geometry import verify_inverse
from count import prepare, part

class Chamber:
    """Each bit represents a nonsingular n-row subset in lexicographic order."""
    def __init__(self,n,reverse=False):
        self.n=n
        self.M,self.c=(M9,C9) if n==9 else (M8,C8)
        self.bases=[]
        exclusion={}
        for I in combinations(range(14),n):
            K=tuple(self.M[i] for i in I)
            pair=inverse(K)
            if not pair:
                continue
            d,D=pair
            verify_inverse(K,d,D)
            bit=1<<len(self.bases)
            self.bases.append((I,d,D))
            for j in range(14):
                if j in I:
                    continue
                # At the candidate, d times row j's slack is p dot b.
                p=[0]*14
                p[j]=-d
                for i,x in zip(I,mul(D,self.M[j])):
                    p[i]=x
                t=gcd(*p)
                if next(x for x in (reversed(p) if reverse else p) if x)<0:
                    t=-t
                q=tuple(x//t for x in p)
                # q's first nonzero entry in perturbation order is positive.
                # q.(b-epsilon) is positive iff q.b>0.
                exclusion.setdefault(q,[0,0])[int(t<0)] |= bit
        self.all=(1<<len(self.bases))-1
        self.tests=[]
        self.limit=self.all
        for q,(drop0,drop1) in sorted(exclusion.items()):
            step=dot(q,self.c)
            check(step!=0 and not drop0&drop1)
            self.limit &= ~(drop1 if step>0 else drop0)
            self.tests.append((q,step,drop0,drop1))
        check({self.bases[i][:3] for i in bits(self.limit)}
              =={(I,d,D) for I,d,D,_ in polytope(n)})
        # Check every leading vertex, including simplicity, against the prior list.

    def at(self,b):
        """Return the exact mask here and certify the entire infinite ray after it."""
        now=tail=permanent=0
        for q,step,drop0,drop1 in self.tests:
            t=sum(map(product,q,b))
            now |= drop1 if t>0 else drop0
            if t+step>0:
                tail |= drop1
                if step>0:
                    permanent |= drop1
            else:
                tail |= drop0
                if step<0:
                    permanent |= drop0
        # At the next order every limiting basis works and can only improve.
        # Each other basis violates a row that can only get worse.
        check(tail==permanent==self.all^self.limit)
        return self.all^now

    def delta(self,b,mask,base=71):
        total=F(0)
        for i in bits(mask^self.limit):
            I,d,D=self.bases[i]
            t=cone(d,D,tuple(b[k] for k in I),base)
            total+=t if mask>>i&1 else -t
        check(total.denominator==1)
        return total.numerator

def bits(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask-=bit

@cache
def polynomials(d,D,base):
    """Precompute the numerator polynomial for each slack congruence."""
    n=len(D)
    w=tuple(base**k for k in range(n))
    ell,series,den,moments=prepare(D,d,w)
    table={}
    for key,m in moments.items():
        coeff=[sum(F(series[n-k])*comb(k,j)*m[k-j]/factorial(k)
                   for k in range(j,n+1)) for j in range(n+1)]
        scale=lcm(*(y.denominator for y in coeff))
        table[key]=(tuple(int(scale*x) for x in coeff[::-1]),scale*den)
    return ell,table

def cone(d,D,c,base):
    ell,table=polynomials(d,D,base)
    coeff,den=table[tuple(-dot(row,c)%d for row in D)]
    x=dot(ell,c)
    v=0
    for u in coeff:
        v=v*x+u
    return F(v,den)

def census(data):
    corrections={}
    for n in (9,8):
        C=Chamber(n)
        changed=nonzero=0
        last=0
        types=Counter()
        for h,row in sorted(data.items()):
            b=row[9-n]
            mask=C.at(b)
            if mask!=C.limit:
                last=h
                changed+=1
                t=C.delta(b,mask)
                types[mask]+=1
                if t:
                    nonzero+=1
                    corrections.setdefault(h,[0,0])[9-n]=t
        print('dimension',n,'bases',len(C.bases),'circuits',len(C.tests),
              'limiting vertices',C.limit.bit_count())
        print('changed masks',changed,'distinct',len(types),'last',last,
              'nonzero corrections',nonzero,flush=True)
    return corrections

def table(corrections):
    return 'h bulk layer\n'+''.join(f'{h} {a} {b}\n' for h,(a,b) in sorted(corrections.items()))

def report(data,corrections):
    prev=(HERE.parent.parent/'changes.txt').read_text().splitlines()
    changes=[tuple(map(int,s.split())) for s in prev[1:]]
    print('component exceptions',len(corrections),
          'net signs',sorted(Counter((a+b>0)-(a+b<0) for a,b in corrections.values()).items()))
    print('r last_failure bulk layer first_permanent')
    for r in range(30):
        if r in S:
            h=max(h for h,c in changes if h%30==r and c==2)
            check(h>21 and all(k<=h or k%30!=r for k,c in changes))
            print(r,h,'-','-',h+30)
        else:
            h=max(h for h,v in corrections.items() if h%30==r and sum(v))
            print(r,h,*corrections[h],h+30)
    h=max(h for h,v in corrections.items() if sum(v))
    b9,b8=data[h]
    q9,q8=part(9,b9),part(8,b8)
    check(q9.denominator==q8.denominator==1)
    print('last failure',h,'formal parts',q9,q8)
    print('formal',q9+q8,'exact',q9+q8+sum(corrections[h]),'global onset',h+1)
