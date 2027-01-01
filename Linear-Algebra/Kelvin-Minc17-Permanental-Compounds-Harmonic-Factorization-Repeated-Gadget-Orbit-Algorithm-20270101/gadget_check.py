from itertools import combinations, permutations, product
from math import factorial,comb,prod
from collections import Counter,defaultdict
from functools import lru_cache
from fractions import Fraction
import random
import sympy as S
z=S.symbols('z')
def perm(A):
    return sum(prod(A[i][j] for i,j in enumerate(p)) for p in permutations(range(len(A))))
def subsets(s):
    return [tuple(x for i,x in enumerate(s) if mask>>i&1) for mask in range(1<<len(s))]
def tableau(I,J,Q=4):
    return tuple(Counter(zip(I,J))[a,b] for a in range(Q) for b in range(Q))
def bm(seq):
    # recurrence connection C with C[0]=1, sums C[i] s[t-i]=0 for t>=L
    C=[Fraction(1)];B=[Fraction(1)];L=0;m=1;b=Fraction(1)
    for t,term in enumerate(seq):
        delta=Fraction(term)+sum(C[i]*seq[t-i] for i in range(1,L+1))
        if not delta:m+=1;continue
        T=C[:]; coef=delta/b
        C += [Fraction(0)]*max(0,len(B)+m-len(C))
        for j,bj in enumerate(B):C[j+m]-=coef*bj
        if 2*L<=t:
            L=t+1-L;B=T;b=delta;m=1
        else:m+=1
    return C+[Fraction(0)]*(L+1-len(C)),L

def check(N,k,B,D):
    q=2;d=4
    words=[]
    for I in combinations(range(q*N),k):
        a=[0]*N
        for i in I:a[i//q]|=1<<(i%q)
        words.append(tuple(a))
    subs=[tuple(i*q+g for i in range(N) for g in range(q) if w[i]>>g&1) for w in words]
    P=[[perm([[B[i%q][j%q]+(D[i%q][j%q] if i//q==j//q else 0) for j in J] for i in I]) for J in subs] for I in subs]
    polys={}
    for a,b in product(range(d),repeat=2):
        Sx=tuple(i for i in range(q) if a>>i&1);Sy=tuple(i for i in range(q) if b>>i&1)
        pol=defaultdict(int)
        for U,V in product(subsets(Sx),subsets(Sy)):
            if len(U)!=len(V):continue
            e=tuple(int(g in Sx and g not in U) for g in range(q))+tuple(int(h in Sy and h not in V) for h in range(q))
            pol[e]+=perm([[D[g][h] for h in V] for g in U])
        polys[a,b]=pol
    @lru_cache(None)
    def base(a,b):
        rows=[g for g,x in enumerate(a) for _ in range(x)]
        cols=[h for h,x in enumerate(b) for _ in range(x)]
        return perm([[B[g][h] for h in cols] for g in rows])
    representatives={}
    labels=[]
    for i,I in enumerate(words):
        row=[]
        for j,J in enumerate(words):
            M=tableau(I,J)
            representatives.setdefault(M,(i,j));row.append(M)
        labels.append(row)
    tables=list(representatives);idx={M:i for i,M in enumerate(tables)};r=len(tables)
    X=[]
    for M in tables:
        pol={(0,0,0,0):1}
        for a,b in product(range(d),repeat=2):
            for _ in range(M[a*d+b]):
                nxt=defaultdict(int)
                for v,c in pol.items():
                    for w,e in polys[a,b].items():
                        nxt[tuple(v[i]+w[i] for i in range(4))]+=c*e
                pol=nxt
        val=sum(c*base(v[:2],v[2:]) for v,c in pol.items())
        i,j=representatives[M];assert val==P[i][j]
        X.append(val)
    LM=[];trace=[];identity=[];triple_tests=0
    for H in tables:
        i,j=representatives[H]
        groups=Counter()
        # independent enumeration of actual middle words, then count by 3D table
        for u,J in enumerate(words):
            t=tuple(Counter(zip(words[i],J,words[j]))[a,b,c] for a,b,c in product(range(d),repeat=3))
            groups[t]+=1
        pairs=Counter()
        for t,count in groups.items():
            a=tuple(sum(t[(s*d+v)*d+w] for w in range(d)) for s,v in product(range(d),repeat=2))
            b=tuple(sum(t[(w*d+s)*d+v] for w in range(d)) for s,v in product(range(d),repeat=2))
            coeff=prod(factorial(H[s*d+w])//prod(factorial(t[(s*d+v)*d+w]) for v in range(d)) for s,w in product(range(d),repeat=2))
            assert coeff==count
            pairs[idx[a],idx[b]]+=coeff;triple_tests+=1
        row=defaultdict(int)
        for (a,b),v in pairs.items(): row[b]+=v*X[a]
        LM.append(dict(row))
        diag=all(H[s*d+w]==0 for s,w in product(range(d),repeat=2) if s!=w)
        identity.append(int(diag));trace.append(factorial(N)//prod(factorial(H[s*d+s]) for s in range(d)) if diag else 0)
    vec=identity;seq=[]
    for _ in range(2*r+2):
        seq.append(sum(t*v for t,v in zip(trace,vec)))
        vec=[sum(c*vec[b] for b,c in row.items()) for row in LM]
    C,L=bm(seq)
    assert all(sum(C[i]*seq[t-i] for i in range(L+1))==0 for t in range(L,len(seq)))
    if len(C)>L+1: C=C[:L+1]
    den=S.Poly(sum(S.Rational(c.numerator,c.denominator)*z**(L-i) for i,c in enumerate(C)),z)
    num=S.Poly(sum(S.Rational(v.numerator,v.denominator)*z**(L-1-j) for j in range(L) for v in [sum(C[i]*seq[j-i] for i in range(j+1))]),z)
    g=S.gcd(num,den);num=num.exquo(g);den=den.exquo(g)
    pred=S.Poly(1,z)
    for f,e in S.factor_list(den)[1]:
        assert e==1
        rr=(num*S.invert(den.diff(),f)).rem(f)
        assert rr.degree()==0 and rr.LC()>0 and rr.LC().q==1
        pred*=f.monic()**int(rr.LC())
    actual=S.Poly(S.Matrix(P).charpoly(z).as_expr(),z)
    assert pred.as_expr()==actual.as_expr(),(N,k,B,D,pred,actual)
    return len(words),r,triple_tests
if __name__=='__main__':
    rng=random.Random(20270101)
    cases=vertices=orbits=triples=0
    for N in range(1,5):
        for trial in range(2 if N<4 else 1):
            B=[[rng.randrange(-2,3) for _ in range(2)] for _ in range(2)]
            D=[[rng.randrange(-2,3) for _ in range(2)] for _ in range(2)]
            for k in range(2*N+1):
                a,b,c=check(N,k,B,D);cases+=1;vertices+=a;orbits+=b;triples+=c
    print(f'PASS {cases} actual characteristic polynomials; total dimensions {vertices}; orbit basis sizes {orbits}; triple contingency checks {triples}.')

