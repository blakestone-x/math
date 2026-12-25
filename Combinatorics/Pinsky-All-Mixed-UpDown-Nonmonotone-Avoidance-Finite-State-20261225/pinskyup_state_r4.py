from itertools import product
from collections import deque
from fractions import Fraction
import numpy as np
def merge(w,x,y):
    # x,y tuples of phase maxima of nonempty blocks; () empty
    l=len(w); A=[]
    blocks=[x,(0,)*l,y]
    for p in range(l):
        # dp contains best #comparisons, phase q, ending block index
        dp={}
        for j,B in enumerate(blocks):
            if not B: continue
            prev=list(dp.items())
            for r in range(l):
                k=B[p]-(B[p]-r)%l
                if k>=0:dp[j,(p+k)%l]=max(dp.get((j,(p+k)%l),-1),k)
            for (i,q),k0 in prev:
                sign='U' if (i,j)==(0,1) else 'D'
                if w[q]!=sign:continue
                a=(q+1)%l
                for r in range(l):
                    k=B[a]-(B[a]-r)%l
                    if k>=0:dp[j,(a+k)%l]=max(dp.get((j,(a+k)%l),-1),k0+1+k)
        A.append(max(dp.values()))
    return tuple(A)
def state(w,x):
    if not x:return ()
    M=max(x);l=len(w);return (min(M,6*l),M%l,tuple(v-M for v in x))
def realize(w,s,extra=0):
    if not s:return ()
    c,r,d=s;l=len(w)
    M=c if c<6*l else 6*l+r+extra*l
    return tuple(M+v for v in d)
def transition(w,s,t):
    x,y=realize(w,s),realize(w,t)
    z=merge(w,x,y); u=state(w,z)
    toll=max(z)-max(x,default=0)-max(y,default=0)
    for ex,ey in [(2,0),(0,3),(2,3)]:
        xx,yy=realize(w,s,ex),realize(w,t,ey)
        zz=merge(w,xx,yy)
        assert state(w,zz)==u and max(zz)-max(xx,default=0)-max(yy,default=0)==toll
    return (u,toll)
def states(w):
    ss=[()];ids={() :0};trans={}
    j=0
    while j<len(ss):
        for k in range(j+1):
            for a,b in set([(j,k),(k,j)]):
                s,t=ss[a],ss[b]
                u,d=transition(w,s,t)
                if u not in ids:ids[u]=len(ss);ss.append(u)
                trans[a,b]=(ids[u],d)
        j+=1
        if len(ss)>5000: raise RuntimeError('too many states')
    return ss,trans
if __name__=='__main__':
    import sys
    for w in sys.argv[1:]:
        ss,tr=states(w);n=len(ss)
        ix=np.array([tr[a,b][0] for a in range(n) for b in range(n)])
        toll=np.array([tr[a,b][1] for a in range(n) for b in range(n)])
        # A_s(1/4) vector sum C(1/4)=2. Newton-free fixed point has slow convergence ~1/k.
        p=np.zeros(n);p[0]=1
        for _ in range(20000):
            q=.25*np.bincount(ix,weights=np.outer(p,p).ravel(),minlength=n);q[0]+=1
            p=q
        mu=.25*np.dot(toll,np.outer(p,p).ravel())
        print(w,'states',n,'mass',p.sum(),'mu',mu,'rational approx',Fraction(float(mu)).limit_denominator(200),flush=True)
