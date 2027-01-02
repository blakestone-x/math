"""Exact finite split-specialization checks.  No symbolic or numerical proof claim."""
import itertools as it
import json
import random

# D/I^2 near a local component, D smooth surface, I=(t^L,u).
# Basis: t^i (0<=i<2L), t^i u (0<=i<L).  B=D/I=k[t]/t^L.
class R:
    def __init__(self,p,L):
        self.p,self.L=p,L
        self.basis=[(i,0) for i in range(2*L)]+[(i,1) for i in range(L)]
        self.index={m:i for i,m in enumerate(self.basis)}
        self.zero=(0,)*(3*L)
        self.one=(1,)+(0,)*(3*L-1)
    def add(self,a,b): return tuple((x+y)%self.p for x,y in zip(a,b))
    def neg(self,a): return tuple(-x%self.p for x in a)
    def mul(self,a,b):
        c=[0]*(3*self.L)
        for i,x in enumerate(a):
            if not x: continue
            for j,y in enumerate(b):
                if not y: continue
                m=tuple(x+y for x,y in zip(self.basis[i],self.basis[j]))
                if m in self.index: c[self.index[m]]=(c[self.index[m]]+x*y)%self.p
        return tuple(c)
    def low(self,a): return a[:self.L]+(0,)*(2*self.L)
    def hi(self,a): return (0,)*self.L+a[self.L:]
    def rand(self,rng,kind):
        a=tuple(rng.randrange(self.p) for _ in self.basis)
        return {'low':self.low(a),'hi':self.hi(a),'all':a}[kind]

def check_component(p,L,n,steps,rng):
    r=R(p,L)
    Z=r.zero
    def zeros(): return [[Z for _ in range(n)] for _ in range(n)]
    def madd(A,B): return [[r.add(A[i][j],B[i][j]) for j in range(n)] for i in range(n)]
    def mmul(A,B):
        C=zeros()
        for i,j,k in it.product(range(n),repeat=3): C[i][j]=r.add(C[i][j],r.mul(A[i][k],B[k][j]))
        return C
    def diag(b,c):
        X=zeros()
        for i in range(n): X[i][i]=b if i==0 else c
        return X
    def norm(A):
        X=[[v for v in row] for row in A]
        s,t=r.hi(X[0][0]),r.hi(X[1][1])
        X[0][0]=r.add(X[0][0],r.neg(s))
        for i in range(1,n): X[i][i]=r.add(X[i][i],r.neg(t))
        return X
    def red(A): return [[r.low(v) for v in row] for row in A]
    def randV(): return norm([[r.rand(rng,'hi') for _ in range(n)] for _ in range(n)])
    def sign_perm(perm):
        return (-1)**sum(perm[i]>perm[j] for i in range(n) for j in range(i+1,n))
    def pmul(a,b):
        C=[Z]*(len(a)+len(b)-1)
        for i,j in it.product(range(len(a)),range(len(b))): C[i+j]=r.add(C[i+j],r.mul(a[i],b[j]))
        return [r.low(v) for v in C]
    def char(A):
        C=[Z]*(n+1)
        for perm in it.permutations(range(n)):
            P=[r.one]
            for i,j in enumerate(perm):
                P=pmul(P,[r.neg(A[i][j]),r.one] if i==j else [r.neg(A[i][j])])
            for i,v in enumerate(P): C[i]=r.add(C[i],v if sign_perm(perm)==1 else r.neg(v))
        return [r.low(v) for v in C]
    def char_expected(b,c):
        P=[r.neg(b),r.one]
        for _ in range(n-1): P=pmul(P,[r.neg(c),r.one])
        return [r.low(v) for v in P]
    counts={'product':0,'representative':0,'square_zero':0,'characteristic':0}
    for _ in range(steps):
        b,c,dd,e=[r.rand(rng,'low') for _ in range(4)]
        v,w=randV(),randV()
        A,B=madd(diag(b,c),v),madd(diag(dd,e),w)
        P=norm(mmul(A,B))
        pred=norm(madd(diag(r.low(r.mul(b,dd)),r.low(r.mul(c,e))),madd(mmul(diag(b,c),w),mmul(v,diag(dd,e)))))
        assert P==pred; counts['product']+=1
        # Changing block-scalar J representatives does not change multiplication.
        A2=madd(A,diag(r.rand(rng,'hi'),r.rand(rng,'hi')))
        assert norm(mmul(A2,B))==P; counts['representative']+=1
        assert mmul(v,w)==zeros(); counts['square_zero']+=1
        assert char(red(A2))==char_expected(b,c); counts['characteristic']+=1
    # Exact dimensions for local thick component, dim B=L, dim J=2L.
    return {'prime':p,'thickness':L,'degree':n,'dimB':L,'dimJ':2*L,
            'dimV':(n*n-2)*2*L,'checks':counts}

def main():
    rng=random.Random(20270102)
    rows=[check_component(p,L,n,7,rng)
          for p,L,n in it.product((2,3,5),(1,2,3,5),(2,3,4))]
    # Branch products of independent local components have direct-sum conormal
    # spaces over the product ring and one common F0 scalar in the order block.
    branches=[]
    for lengths in ((1,1),(1,2),(1,3,5),(2,2,3)):
        for n in (2,3,4):
            b=sum(lengths); j=2*b; v=(n*n-2)*j
            branches.append({'lengths':lengths,'degree':n,'dimB':b,'dimJ':j,
                             'dimA':b+1+v,'dimT':2*b+v})
    totals={k:sum(row['checks'][k] for row in rows)
            for k in rows[0]['checks']}
    print(json.dumps({'split_local_cases':len(rows),'checks':totals,
                      'branch_dimension_cases':len(branches),
                      'rows':rows,'branches':branches},indent=2))
if __name__=='__main__': main()
