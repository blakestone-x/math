from itertools import product
from collections import Counter
from fractions import Fraction
from math import gcd
class FF:
    def __init__(self,p,e):
        self.p,self.e,self.q=p,e,p**e
        def digits(a):
            out=[]
            for _ in range(e): out.append(a%p);a//=p
            return out
        self.dig=[digits(a) for a in range(self.q)]
        def enc(v): return sum((x%p)*p**i for i,x in enumerate(v))
        def trim(v):
            while v and v[-1]==0:v.pop()
            return v
        def rem(a,b):
            a=a[:]
            while len(a)>=len(b):
                c=a[-1]*pow(b[-1],-1,p)%p;j=len(a)-len(b)
                for i,z in enumerate(b):a[j+i]=(a[j+i]-c*z)%p
                trim(a)
            return a
        mod=None
        for a in range(self.q):
            v=self.dig[a]+[1]
            if v[0]==0:continue
            if all(rem(v,list(c)+[1]) for j in range(1,e//2+1) for c in product(range(p),repeat=j)):
                mod=v;break
        assert mod is not None
        self.mod=mod
        self.add=[[enc([(x+y)%p for x,y in zip(a,b)]) for b in self.dig] for a in self.dig]
        self.neg=[enc([-x for x in a]) for a in self.dig]
        self.sub=[[self.add[a][self.neg[b]] for b in range(self.q)] for a in range(self.q)]
        self.mul=[]
        for a in self.dig:
            row=[]
            for b in self.dig:
                c=[0]*(2*e-1)
                for i,x in enumerate(a):
                    for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%p
                row.append(enc(rem(trim(c),mod)))
            self.mul.append(row)
        self.inv=[0]+[r.index(1) for r in self.mul[1:]]
    def power(self,a,n):
        z=1
        while n:
            if n&1:z=self.mul[z][a]
            a=self.mul[a][a];n//=2
        return z
    def rank(self,mat):
        v=[list(row) for row in mat];r=0
        if not v:return 0
        for c in range(len(v[0])):
            j=next((j for j in range(r,len(v)) if v[j][c]),None)
            if j is None:continue
            v[r],v[j]=v[j],v[r]; z=self.inv[v[r][c]]
            v[r]=[self.mul[z][b] for b in v[r]]
            for j in range(r+1,len(v)):
                z=v[j][c]
                v[j]=[self.sub[b][self.mul[z][a]] for a,b in zip(v[r],v[j])]
            r+=1
            if r==len(v):break
        return r
    def mm(self,a,b):
        d=len(a)
        return [self.mv(a,[b[i][j] for i in range(d)]) for j in range(d)] # returns transpose
    def mv(self,a,v):
        out=[]
        for row in a:
            z=0
            for x,y in zip(row,v):z=self.add[z][self.mul[x][y]]
            out.append(z)
        return out
    def mpow(self,a,n):
        d=len(a);b=[[int(i==j) for j in range(d)] for i in range(d)]
        while n:
            if n&1:b=list(map(list,zip(*self.mm(b,a))))
            a=list(map(list,zip(*self.mm(a,a))));n//=2
        return b
    def trim(self,a):
        while a and not a[-1]:a.pop()
        return a
    def prem(self,a,b):
        a=list(a); inv=self.inv[b[-1]]
        while len(a)>=len(b):
            z=self.mul[a[-1]][inv];j=len(a)-len(b)
            for i,x in enumerate(b):a[i+j]=self.sub[a[i+j]][self.mul[z][x]]
            self.trim(a)
        return a
    def pmul(self,a,b,g):
        if not a or not b:return []
        x=[0]*(len(a)+len(b)-1)
        for i,z in enumerate(a):
            if z:
                for j,w in enumerate(b):
                    if w:x[i+j]=self.add[x[i+j]][self.mul[z][w]]
        return self.prem(self.trim(x),g)
    def ppow(self,a,n,g):
        x=[1]
        while n:
            if n&1:x=self.pmul(x,a,g)
            a=self.pmul(a,a,g);n//=2
        return x
    def pgcd(self,a,b):
        while b:a,b=b,self.prem(a,b)
        return a
    def projective_profile(self,g):
        N=len(g)-1; f=[0,1];x=f;count=[];total=0
        for n in range(1,N+1):
            f=self.ppow(f,self.q,g)
            y=f+[0]*max(0,2-len(f))
            y[1]=self.sub[y[1]][1]
            R=len(self.pgcd(g,self.trim(y)))-1
            exact=R-sum(j*count[j-1] for j in range(1,n) if n%j==0)
            assert exact>=0 and exact%n==0
            count.append(exact//n);total+=exact
            if total==N:break
        assert total==N
        return tuple(count)
def matrix_list(field,d):
    for t in product(range(field.q),repeat=d*d):
        A=[t[i*d:(i+1)*d] for i in range(d)]
        if field.rank(A)==d:yield A
def generator_counts(field,B,e,d):
    n=0
    for vs in product(range(field.q),repeat=e*d):
        rows=[]
        for i in range(e):
            v=list(vs[i*d:(i+1)*d])
            for _ in range(d):rows.append(v);v=field.mv(B,v)
        if field.rank(rows)==d:n+=1
    return n
def model_profile(k,B,Z,h,l,d):
    N=(k.q**d-1)//l;counts=[];total=0
    for n in range(1,N+1):
        g=gcd(h,n); W=Z**g; lp=l//gcd(l,(k.q-1)//(W-1))
        A=k.mpow(B,n//g)
        S=0
        for u in range(1,k.q):
            if k.power(u,lp)!=1:continue
            C=[row[:] for row in A]
            for i in range(d):C[i][i]=k.sub[C[i][i]][u]
            S+=W**(d-k.rank(C))-1
        assert S%lp==0
        exact=S//lp-sum(j*counts[j-1] for j in range(1,n) if n%j==0)
        assert exact>=0 and exact%n==0
        counts.append(exact//n);total+=exact
        if total==N:break
    assert total==N
    return tuple(counts)
def check(p,s1,s2,d):
    q,k,Z=FF(p,s1),FF(p,s2),FF(p,gcd(s1,s2))
    h=s2//Z.e;e=s1//Z.e
    def eval_poly(a,x):
        y=0
        for c in reversed(a):y=k.add[k.mul[y][x]][c]
        return y
    if Z.e==k.e: emb=list(range(k.q))
    else:
        root=next(t for t in range(k.q) if eval_poly(Z.mod,t)==0)
        emb=[eval_poly(v,root) for v in Z.dig]
        assert len(set(emb))==Z.q
        for a in range(Z.q):
            for b in range(Z.q):
                assert emb[Z.add[a][b]]==k.add[emb[a]][emb[b]]
                assert emb[Z.mul[a][b]]==k.mul[emb[a]][emb[b]]
    ls=[l for l in range(1,k.q) if (k.q-1)%l==0]
    actual=Counter()
    for a0 in range(1,q.q):
      for rest in product(range(q.q),repeat=d-1):
        aa=(a0,)+rest+(1,); prof=[]
        for l in ls:
          g=[0]*((k.q**d-1)//l+1)
          for j,a in enumerate(aa):g[(k.q**j-1)//l]=a
          prof.append(q.projective_profile(g))
        actual[tuple(prof)]+=1
    model=Counter(); unweighted=Counter();G=0
    for B in matrix_list(Z,d):
        G+=1
        gen=generator_counts(Z,B,e,d)
        prof=tuple(model_profile(k,[[emb[z] for z in row] for row in B],Z.q,h,l,d) for l in ls)
        model[prof]+=gen
        unweighted[prof]+=1
    den=q.q**(d-1)*(q.q-1)
    assert sum(actual.values())==den
    assert sum(model.values())==den*G
    assert set(actual)=={t for t,v in model.items() if v}
    for t in model: assert actual[t]*G==model[t],(p,s1,s2,d,t,actual[t],model[t],G)
    tv=sum(abs(Fraction(actual[t],den)-Fraction(unweighted[t],G)) for t in unweighted)/2
    assert tv<=Fraction(1,q.q)
    print((p,s1,s2,d), 'polynomials',den,'GL',G,'joint types',len(actual),'TV',tv,flush=True)
for args in [(2,1,2,2),(2,1,3,2),(2,2,3,2),(2,3,2,2),(2,2,2,2),(2,2,1,3),(3,2,1,2),(3,1,2,1),(2,4,2,2),(2,2,4,2)]:
    check(*args)
print('PASS all exact coupled profiles')

