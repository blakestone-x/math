"""Exact homogeneous outer tests. See the five-player appendix."""
from flint import fmpz_poly as P, fmpq
if not __debug__: raise RuntimeError('Enable assertions')
B=1<<54
DEN=8*B
class Test:
    def __init__(self,n,lo,hi):
        self.n,self.l,self.h=n,lo,hi
        
        pw=lambda a,b:[P([a,b])**i for i in range(2*n+1)]
        self.p,self.q,self.d=pw(lo,hi),pw(8-lo,8-hi),pw(8,8)

        self.entries={}
        self.acc={}
    def single(self,A):
        if A in self.acc:return self.acc[A]
        n=self.n;k=A[-1][1]
        X=P([]);J=P([]);v={}
        for i,j in A:
            key=(i,j,k)
            if key not in self.entries:
                self.entries[key]=self.p[k-j]*self.q[n-i-k+j]*self.d[i]
            a=self.entries[key];v[i]=a;X+=a;J+=(n-i)*a
        U=self.p[k]*self.q[n-k]
        ans=X,J,v,U,2*X+U
        self.acc[A]=ans
        return ans
    def polys(self,A,C,common):
        n=self.n;u=A[-1][1];v=C[-1][1]
        X,J,a,U,Z=self.single(A)
        Y,K,b,_,_=self.single(C)
        x=self.p[max(0,v-u)]*self.q[max(0,u-v)]
        y=self.p[max(0,u-v)]*self.q[max(0,v-u)]
        # Delay absolute values until after coincident lengths cancel.
        ab,cd=dict(A),dict(C)
        L=P([])
        top=max(i for i in ab.keys()|cd.keys() if ab.get(i)!=cd.get(i)) if common else n
        for i in ab.keys()|cd.keys():
            if i==n:continue
            c,d=ab.get(i,-1),cd.get(i,-1)
            if c==d:continue
            L+=((top-i) if c>d else (i-top))*(a.get(i,0)*x-b.get(i,0)*y)
        if not L:return None
        if not self.l:assert u==v and 2<=u<n
        if common:assert u==v and 2<=u<n
        else:assert self.l
        T=U if common else self.q[n]
        center=((x*X-y*Y)*Z-2*U*(x*J-y*K))*self.d[2*n]
        rad=((40 if n>=19 else 43) if common else 72)*n*L*Z*T*T
        return rad+center,rad-center
    def restrict(self,A,C,common):
        polys=self.polys(A,C,common)
        if polys is None:return (0,0)
        l,h=0,B
        for f in polys:
            cs=[int(x) for x in f]
            flags=[a>0 for a in cs if a]
            if not flags:return (0,0)
            changes=sum(a!=b for a,b in zip(flags,flags[1:]))

            if changes==0:
                if not flags[0]:return (0,0)
            elif changes==1:
                a,b=isolate(f,cs,flags[0])
                if flags[0]:h=min(h,b)
                else:l=max(l,a)
                if l>=h:return (0,0)
        return (8*self.l*B//8+(self.h-self.l)*l,self.l*B+(self.h-self.l)*h)

def isolate(f,cs,initial):
    # A proposed grid cut is used only after two exact signs certify it.
    # If a zero lands on the grid, either adjacent bracket is safe.
    def side(i):
        if i==0:return 1
        if i==B:return -1
        w=f(fmpq(i,B-i))
        return (1 if initial else -1)*((w>0)-(w<0))
    left=next(i for i,c in enumerate(cs) if c)
    right=len(cs)-next(i for i,c in enumerate(reversed(cs)) if c)
    w=[float(x) for x in cs[left:right]]
    rw=w[::-1]
    a,b=0,B
    while b-a>1:
        m=(a+b)//2
        t,c=(m/(B-m),rw) if m<=B//2 else ((B-m)/m,w)
        y=0.
        for u in c:y=y*t+u
        if (y>0)==initial:a=m
        else:b=m
    if side(a)>=0 and side(b)<=0:return a,b
    a,b=0,B
    while b-a>1:
        m=(a+b)//2
        if side(m)>=0:a=m
        else:b=m
    return a,b


