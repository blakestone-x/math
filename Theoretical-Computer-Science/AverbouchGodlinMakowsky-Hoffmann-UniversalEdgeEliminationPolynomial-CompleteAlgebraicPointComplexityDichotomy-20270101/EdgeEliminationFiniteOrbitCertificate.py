# Pure Python exact enumeration for y=-2 finite unary-ratio states.
from fractions import Fraction as F
from itertools import permutations
from collections import defaultdict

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
out={}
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
        res=set();perms=0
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
            perms+=1
            d=K.div(K.q(-2),K.sub(alpha,beta));b=K.mul(beta,d);x=K.add(d,b)
            # rooted triangle: A=x²-2b, B=A-4(x-2)-4
            A=K.sub(K.mul(x,x),K.mul(K.q(2),b))
            B=K.add(A,K.sub(K.q(4),K.mul(K.q(4),x)))
            if A==zero and B==zero or (None if A==zero else K.div(B,A)) in S:
                res.add((x,b))
        print(h,with_inf,perms,sorted((K.fmt(x),K.fmt(b)) for x,b in res))
        out[h,with_inf]=res
assert out[1,True]=={((F(0),F(0)),(F(2),F(0)))}
assert out[2,False]=={((F(1),F(0)),(F(3,2),F(0)))}
assert out[2,True]=={((F(0),F(0)),(F(1),F(0))),((F(2),F(0)),(F(1),F(0)))}
assert not out[3,False] and not out[3,True] and not out[4,False]
assert out[4,True]=={((F(0),F(0)),(F(1),F(0))),((F(2),F(0)),(F(1),F(0))),((F(1),F(1)),(F(1),F(0))),((F(1),F(-1)),(F(1),F(0)))}
print("PASS")

