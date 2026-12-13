"""Adversarial endpoint, sign, carry and damaged-input tests."""
from itertools import product
from random import Random
from subprocess import run, PIPE, DEVNULL
from build import HERE, order, require, signed, payload, sys, Path


def points(a,b):
    return product(*(range(x,y+1) for x,y in zip(a,b)))


def check_cuts():
    # Exact exhaustive membership tests within 6000 reproducible small
    # two-order boxes. Scale h-dependent data by G, without binary floats.
    gen=Random(23324)
    G=13
    pos=neg=full=tight=inside=0
    for _ in range(6000):
        m=gen.choice([1,2])
        cases=[(h,gen.randint(0,h),gen.randint(0,h),
                tuple(gen.randint(-h,h//2) for j in range(2))) for h in (7,11)]
        a=[gen.randint(0,G-1) for j in range(2)]
        b=[gen.randint(x,G) for x in a]
        lower=[min(G*v[j]//h for h,p,n,v in cases) for j in range(2)]
        upper=[max(-(-G*v[j]//h) for h,p,n,v in cases) for j in range(2)]
        x=[m*u+t for u,t in zip(a,lower)]
        y=[m*u+t for u,t in zip(b,upper)]
        P=sum(max(t,0) for t in y)
        N=sum(max(-t,0) for t in x)
        p0=min(G*p//h for h,p,n,v in cases)
        n0=min(G*n//h for h,p,n,v in cases)
        I=[i for i in range(2) if m*b[i]+lower[i]>=0]
        J=[i for i in range(2) if m*a[i]+upper[i]<=0]
        p1=sum(upper[i] for i in I)+min(G*(p-sum(v[i] for i in I))//h for h,p,n,v in cases)
        n1=-sum(lower[i] for i in J)+min(G*(n+sum(v[i] for i in J))//h for h,p,n,v in cases)
        require(p1>=p0 and n1>=n0)
        tight+=p1>p0 or n1>n0
        L,U=a[:],b[:]
        closed=P<=p1 and N<=n1
        if closed:
            full+=1
        elif P<=p1:
            t=N-n1
            for i in range(2):
                if -m*a[i]-(lower if n1==n0 else upper)[i]>t:
                    U[i]=min(b[i],a[i]+(t+m-1)//m)
            neg+=U!=b
        elif N<=n1:
            t=P-p1
            for i in range(2):
                if m*b[i]+(upper if p1==p0 else lower)[i]>t:
                    L[i]=max(a[i],b[i]-(t+m-1)//m)
            pos+=L!=a
        for h,p,n,v in cases:
            for d in points([(t*h+G-1)//G for t in a],[t*h//G for t in b]):
                inside+=1
                if not closed and all(l*h<=G*z<=u*h for l,z,u in zip(L,d,U)):
                    continue
                V=[m*z+e for z,e in zip(d,v)]
                require(sum(max(z,0) for z in V)<=p and sum(max(-z,0) for z in V)<=n)
    require(min(full,pos,neg,tight)>0)
    # The strict real cut d<5/2 must keep 9/4. An inward floor loses it.
    require(5//2*4<9 and 9*2<5*4 and ((5+1)//2)*4>=9)
    for m in (1,2):
        for t in range(1,90):
            require(all((m*k<t)==(k<=(t-1)//m) for k in range(100)))
    print('real cuts: boxes 6000 integer members',inside,'closed',full,
          'positive cuts',pos,'negative cuts',neg,'tightened',tight)


def carry_checks():
    checks=0
    for h in (172,185,199,2653,2654,3299,3300,23323,23324):
        w=order(h)
        for i,a in enumerate(w[:-1]):
            top=(w[i+1]-1)//a
            require(top*a<w[i+1]<=(top+1)*a)
            for r in (w[i+1]-1,w[i+1],w[i+1]+1):
                q,t=divmod(r,w[i+1])
                require(q*w[i+1]+t==r and t//a<=top)
                checks+=1
        for m in (1,2,3):
            # The maximal allowed positive sum is hW.
            W=w[-1]
            require(signed(w,h,h*W,1) is not None)
            require(signed(w,h,h*W//m+1,m) is None)
    print('Euclidean carry checks',checks,'orders 9')
    for h,x in ((5,21506),(21,3048576791)):
        w=order(h)
        require([m for m in range(1,4) if signed(w,h,x,m)]==[3])
    print('standalone three-copy lower bounds 2')


def mutations(exe):
    # Use the actual parser and checked kernel relations. Each malformed
    # input fails at load time, before the box recursion starts.
    lines=payload(2,3,199,200,60000).splitlines()
    changed=0
    for col in (1,10,11,74):
        row=lines[-1].split()
        row[col]=b'0' if col in (1,10) else str(int(row[col])+1).encode()
        damaged=b'\n'.join([*lines[:-1],b' '.join(row)])+b'\n'
        result=run([exe,'2'],input=damaged,stdout=PIPE,stderr=DEVNULL)
        require(result.returncode!=0 and not result.stdout)
        changed+=1
    print('damaged row inputs rejected',changed)


if __name__=='__main__':
    check_cuts()
    carry_checks()
    if len(sys.argv)>1:
        mutations(Path(sys.argv[1]).resolve())
