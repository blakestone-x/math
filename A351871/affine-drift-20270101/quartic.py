"""A separate short-period check with a last-variable quartic and exact integers."""
from math import gcd
from collections import Counter
import sys
def patterns(k,p=(0,)):
    if k==0:
        yield p;return
    yield from patterns(k-1,p+(0,))
    if k>=3:yield from patterns(k-3,p+(0,1,1))

def residual(g):
    # 0 in g represents infinity
    a,b,c,d,Q=1,0,0,1,1
    for m in g:
        if m:
            a,b,c,d=b*m,a+b,d*m,c+d
            Q*=m
        else:a,b,c,d=b,0,d,0
    return Q+(0 if 0 in g else (-1)**len(g))-a-d


def boundary(g):
    x,y,u,v,Q,U,V=1,0,0,1,1,0,0
    for i in range(1,len(g)):
        h=g[i]
        e=h*h if i%2==0 else -h*h
        U+=u*e;V+=v*e
        q=g[i-1] if i>1 else 1
        x,y,u,v=u,v,u+q*x,v+q*y
        Q*=h
    delta=Q-u
    top=delta-residual([1,*g[1:]])
    return v*top+delta*(U*v+V*delta)
def candidates(g,j,a):
    # Search all h=a+2n, n>=0, with boundary(h)=0.
    def f(h):
        g[j]=h
        F=boundary(g)
        g[j]=0
        return F
    l=[f(a+i*2)for i in range(5)]
    c=[]
    while l:
        c.append(l[0]);l=[v-u for u,v in zip(l,l[1:])]
    if not any(c):raise ArithmeticError((g,j,a))
    # f(a+2x)=sum C(x,i)c_i, x=0,1,...
    A,B,C,D,E=c
    p=(A*24,24*B-12*C+8*D-6*E,12*C-12*D+11*E,4*D-6*E,E)
    def fun(x):
        a,b,c,d,e=p
        return a+x*(b+x*(c+x*(d+x*e)))
    def shift(x):
        a,b,c,d,e=p
        return [fun(x),b+x*(2*c+x*(3*d+4*x*e)),c+x*(3*d+6*x*e),d+4*x*e,e]
    def one_side(y):
        return min(y)>=0 or max(y)<=0
    assert fun(7)==24*f(a+14)
    def search(x,y):
        while x<y:
            if x+1==y:
                if fun(x)==0:yield a+2*x
                return
            h=shift(x)
            if one_side(h):
                if h[0]==0:yield a+2*x
                return
            # Substitute x+M*t/(1+t) and multiply by (1+t)^4.
            M=y-x
            aa,bb,cc,dd,ee=h
            bb*=M;cc*=M*M;dd*=M**3;ee*=M**4
            if one_side([aa,4*aa+bb,6*aa+3*bb+cc,4*aa+3*bb+2*cc+dd,aa+bb+cc+dd+ee]):
                if aa==0:yield a+2*x
                return
            z=(x+y)//2
            yield from search(x,z)
            x=z
    m=1
    while not one_side(shift(m)):m*=2
    yield from search(0,m+1)

def find(P,threshold=65538):
    C=Counter()
    for p in patterns(P-1):
        g=[0]*P
        def rec(remaining,last,idx):
            C['nodes']+=1
            if residual(g)<=0:return
            if not remaining:
                g[0]=1
                y=residual(g)
                g[0]=0
                t=residual(g)
                x=t-y
                if x>=threshold*t and x%(2*t)==0:
                    C['end']+=1
                    yield (x//t,*g[1:])
                return
            def possible(m,j):
                h=g[:]
                h[0]=threshold
                for i in remaining:
                    q=m+(i<j)
                    h[i]=q+((p[i]+q)%2)
                return residual(h)<=0
            if not possible(last,idx):return
            for j in remaining:
                a=last+(j<idx)
                a+=(a+p[j])%2
                # lower strict bound from all other positions infinite
                g[j]=1
                t=residual(g)
                g[j]=0
                y=residual(g)
                a=max(a,2+(-t)//y)
                a+=(a+p[j])%2
                if len(remaining)==1 and possible(a+20,j):
                    C['poly']+=1
                    for h in candidates(g,j,a):
                        if possible(h,j):
                            g[j]=h
                            yield from rec(remaining-{j},h,j)
                            g[j]=0
                    continue
                while possible(a,j):
                    g[j]=a
                    yield from rec(remaining-{j},a,j)
                    g[j]=0
                    a+=2
        yield from rec(set(range(1,P)),1,0)
    print(P,C["nodes"],C["poly"],C["end"],end=" ")
def test(g):
    t,u,v,w=1,0,0,1
    scale=1
    for h in g[1:]:
        t,u,v,w=h*u,t+u,h*w,v+w
        scale*=h
    # end sP=(t*s1+v)/scale sP+1=(u*s1+w)/scale
    assert scale>u
    if w%(scale-u):return 0
    B=w//(scale-u);A=g[0]-B
    assert A>0
    if gcd(A,B)>1 or A%2==0 or B%2==0:return 0
    a,b,D=A,B,0
    for h in g:
        if (a+b)%h:return 0
        c=(a+b)//h
        if D%h:return 1
        nd=b*h-D//h
        if nd%2!=(b+c)%2:return 1
        a,b,D=b,c,nd
    assert a==A and b==B
    if D:return 2
    return (A,B)
if __name__=='__main__':
    if not __debug__: raise SystemExit('Keep assertions enabled.')
    first=int(sys.argv[1]) if len(sys.argv)>1 else 3
    last=int(sys.argv[2]) if len(sys.argv)>2 else 15
    assert 3<=first<=last
    for p in range(first,last+1):
        d=Counter(test(g) for g in find(p))
        assert all(j in (0,1,2) for j in d),d
        print(d[0],d[1],d[2],flush=True)
