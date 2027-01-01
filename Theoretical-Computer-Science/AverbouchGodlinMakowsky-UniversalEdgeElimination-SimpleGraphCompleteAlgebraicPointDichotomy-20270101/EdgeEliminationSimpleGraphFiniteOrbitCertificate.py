# Exact finite unary-ratio orbit enumeration for all y != 0,-1 on simple graphs.
from fractions import Fraction as F
from itertools import permutations

class Field:
    def __init__(self, e): self.e=e # z^2=-1-e*z; e=0 or 1
    def q(self,a=0,b=0): return (F(a),F(b))
    def add(self,a,b): return (a[0]+b[0],a[1]+b[1])
    def neg(self,a): return (-a[0],-a[1])
    def sub(self,a,b): return self.add(a,self.neg(b))
    def mul(self,a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0]-self.e*a[1]*b[1])
    def inv(self,a):
        adj=(a[0]-self.e*a[1],-a[1]);n=self.mul(a,adj)
        assert n[1]==0 and n[0]!=0
        return tuple(v/n[0] for v in adj)
    def div(self,a,b):return self.mul(a,self.inv(b))
    def fmt(self,a):return str(a[0]) if not a[1] else f"{a[0]}+({a[1]})z"
# None means projective infinity.

from itertools import combinations
def cond(K,n,E,x,b,y,active):
    if not active:E=[(i,j) for i,j in E if i and j]
    z=K.q()
    def powr(a,k):
        q=K.q(1)
        for _ in range(k):q=K.mul(q,a)
        return q
    for mask in range(1<<len(E)):
        p=list(range(n));deg=[0]*n
        def f(i):
            while p[i]!=i:i=p[i]
            return i
        for k,(i,j) in enumerate(E):
            if mask>>k&1:p[f(i)]=f(j);deg[i]+=1;deg[j]+=1
        c={};w=powr(y,mask.bit_count())
        for i in range(1,n):
            r=f(i)
            if active and r==f(0):continue
            c[r]=c.get(r,0)+deg[i]
        for v in c.values():w=K.mul(w,b if v else x)
        z=K.add(z,w)
    return z
witness_count=0
easy_count=0
for h in range(1,5):
    K=Field(1 if h==3 else 0); z=K.q(0,1); one=K.q(1);zero=K.q()
    if h==1:H=[one]
    elif h==2:H=[one,K.q(-1)]
    else:
        H=[one]
        for _ in range(h-1):H.append(K.mul(H[-1],z))
    for with_inf in [False,True]:
        S=[zero]+H+([None] if with_inf else [])
        if len(S)<3: continue # h=1 without infinity is handled analytically
        inp=[one,S[2]]
        for a,b in permutations([v for v in S if v!=one],2):
            # F(r)=(1+alpha r)/(1+beta r), F(0)=1
            rows=[]
            for v,w in zip(inp,[a,b]):
                if v is None:
                    rows.append((zero,one,zero) if w is None else (one,K.neg(w),zero))
                elif w is None: rows.append((zero,v,K.q(-1)))
                else: rows.append((v,K.neg(K.mul(w,v)),K.sub(w,one)))
            (a1,b1,c1),(a2,b2,c2)=rows
            det=K.sub(K.mul(a1,b2),K.mul(a2,b1))
            if det==zero:continue
            alpha=K.div(K.sub(K.mul(c1,b2),K.mul(c2,b1)),det)
            beta=K.div(K.sub(K.mul(a1,c2),K.mul(a2,c1)),det)
            if alpha==beta or beta==zero:continue
            def f(v):
                if v is None:return K.div(alpha,beta)
                den=K.add(one,K.mul(beta,v))
                return None if den==zero else K.div(K.add(one,K.mul(alpha,v)),den)
            if {f(v) for v in S}!=set(S):continue
            d=K.div(K.q(1),K.sub(alpha,beta));b=K.mul(beta,d);x=K.add(d,b)

            A=K.add(K.mul(x,x),b)
            assert A!=zero
            for w in S:
                if w is None:continue
                u=K.sub(K.mul(K.sub(w,one),A),K.add(K.mul(K.q(2),x),K.q(2)))
                if u==one or u==zero:continue
                y=K.sub(u,one);X=K.mul(x,y);B=K.mul(b,y)
                if h!=3 and B==one and y==K.q(-2) and X in {K.q(0),K.q(2),K.q(1,1),K.q(1,-1)}:
                    easy_count+=1
                    continue
                found=False
                for n,mask in [(4,27),(4,30),(4,31),(4,63),(5,127)]:
                    es=[e for j,e in enumerate(combinations(range(n),2)) if mask>>j&1]
                    a=cond(K,n,es,X,B,y,False);bb=cond(K,n,es,X,B,y,True)
                    if a==zero and bb==zero:continue
                    r=None if a==zero else K.div(bb,a)
                    if r not in S:
                        found=True
                        witness_count+=1
                        break
                assert found, (h,with_inf,X,B,y)
print("witnessed non-easy candidate rows",witness_count)
print("classical easy candidate rows",easy_count)
assert witness_count==33 and easy_count==6
print("PASS")

