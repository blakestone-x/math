import sympy as s
from itertools import product,combinations
t=s.symbols("t")
from sympy.polys.polyclasses import ANP
class Field:
    def __init__(self,h):
        self.h=h
        mod=[s.QQ.convert(x) for x in h.all_coeffs()]
        unit=ANP([s.QQ.one],mod,s.QQ)
        self.el=lambda L:ANP([s.QQ.convert(x) for x in L],mod,s.QQ)*unit
        self.z,self.one,self.v=self.el([]),self.el([1]),self.el([1,0])
        self.add=lambda a,b:a+b
        self.sub=lambda a,b:a-b
        self.mul=lambda a,b:a*b
        self.div=lambda a,b:a/b
        self.is_zero=lambda a:not a
        self.intervals=[I for I,e in h.intervals()]
        self.cache={}
    def sign(self,p,i):
        if not p:return 0
        K=tuple(p.to_list()),i
        if K in self.cache:return self.cache[K]
        C=[s.Rational(x) for x in K[0]]
        while True:
            a,b=self.intervals[i]
            A=B=s.Integer(0)
            for c in C:
                V=(A*a,A*b,B*a,B*b)
                A,B=min(V)+c,max(V)+c
            if A>0:self.cache[K]=1;return 1
            if B<0:self.cache[K]=-1;return -1
            assert a<b
            self.intervals[i]=self.h.refine_root(a,b,steps=8)



for label,poly in [("axial",3*t*t+14*t-9),("diagonal",t*t+10*t-7)]:
 F=Field(s.Poly(poly,t,domain=s.QQ))
 r,o,z=F.v,F.one,F.z
 ii=[i for i in range(len(F.intervals)) if F.sign(r,i)>0 and F.sign(o-r,i)>0]
 assert len(ii)==1
 i=ii[0]
 def sg(x):return F.sign(x,i)
 a,b=(o+r)/2,(o-r)/2
 x,y=b,b if label=="diagonal" else z
 A=[(p*a,q*b)for p,q in product((1,-1),repeat=2)]
 B=[(x+p*b,y+q*a)for p,q in product((1,-1),repeat=2)]
 E=A+B;D=2*(o+r*r)
 def d(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
 S={d(P,Q)for P,Q in combinations(E,2)}
 assert len(S)==8 and len(set(E))==8
 assert [(p,q)for p,q in combinations(range(8),2)if d(E[p],E[q])==D]==[(0,3),(1,2),(4,7),(5,6)]
 assert all(sg(x)>0 and sg(D-x)>=0 for x in S)
 S.remove(D)
 P,Q,T=A[:3]
 u,v=[b-a for a,b in zip(P,Q)]
 w,z1=[b-a for a,b in zip(P,T)]
 K=2*(u*z1-v*w)
 assert K
 pool=set();single_circle=0
 for p,q,r0 in product(S,repeat=3):
  e,f=p-q,p-r0
  Z=((e*z1-v*f)/K,(u*f-e*w)/K)
  if d(Z,P)!=p:continue
  single_circle+=1
  if all(d(Z,Y) in S for Y in E):pool.add(Z)
 print(label,"squared palette",len(S)+1,"trilateration assignments",len(S)**3,
       "consistent with first three",single_circle,"extra points",len(pool),flush=True)
 assert not pool
