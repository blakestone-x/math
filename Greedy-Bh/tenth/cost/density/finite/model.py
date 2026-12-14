"""Finite contact systems, lower certificates and shared cover inputs."""
from functools import cache
from pathlib import Path
import sys
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent/'onset'),str(HERE.parent.parent)]
from bridge import (old, G,E,T,S,A,FACETS,CONTACTS,perm,transition,rhs,mul,err,
                    mass,primary,dual,shifts,check,dot,add)
from data import columns,order,tenth
from build import contact_bound
from cost import cost

START, COMPLETE, STOP = 4000,6000,23324

def base(h):
    j=old.model(h)
    V=tuple(perm(v+(-int(i==7),),j,0) for i,v in enumerate(columns(h)))
    B=tuple(mul(V,u) for u in transition(j))
    q,t=divmod(tenth(h)-1,order(h)[-1])
    p=t//order(h)[-2]
    b=rhs(h,B,FACETS)
    return B,q,p,b+(1-q,),tuple(x-u[8]*q for x,(_,u) in zip(b,FACETS))+(-p,)

def pool(h,D,t):
    if h>=14000:return 'high',1
    r=D[7][1]//h
    if h>=8000:return 'm'+str(0 if r<-340 else 1 if r<-150 else 2),180
    if t//h<-110:return 'b'+str(0 if r<-510 else 1 if r<-240 else 2),400
    return 'a'+str(0 if r<-550 else 1 if r<-350 else 2 if r<-200 else 3 if r<-50 else 4),400

def coverrow(h,B,q):
    w=order(h)
    check(contact_bound(h)>=tenth(h))
    D=err(h,B)
    check(mass(D)<250*G and all(not any(v[4:]) for v in B[:3]))
    limits=(5400,7200,7200,7200-max(0,(G*((w[4]-1)//w[3])+h-1)//h-A[3][3]))
    for i,row in enumerate(list(zip(*D[:3]))[:4]):
        check(22*sum(map(abs,row))<=limits[i]*h,h,i)
    check(all(G*((w[i+1]-1)//w[i])<=h*(A[i][i]+3000) for i in range(3,8)))
    t=G*q-h*T
    return pool(h,D,t),(h,t,*(x for col in D for x in col[:8]))

def payload(rows):
    header=[(G,*E),*(v[:8] for v in A),*(z+u for z,u in CONTACTS+FACETS)]
    return ''.join(' '.join(map(str,v))+'\n' for v in header+rows).encode('ascii')

@cache
def bounds():
    eye=[tuple(int(i==j) for j in range(9)) for i in range(9)]
    return [dual(r) for r in eye]+[dual(tuple(-x for x in r)) for r in eye]

def certify(lo,hi,batches):
    a=[G]*9; b=[0]*9; f=[0]*9; data={}
    for h in range(lo,hi):
        if h%30 in S:
            check(cost(h)==1)
            continue
        B,q,p,b9,b8=base(h)
        check(all(v[8]==-int(i==7) for i,v in enumerate(B)))
        u=b9[:-1]+(-q,)
        # Uniform dual enclosures, preserving both endpoints.
        bb=[G*dot(coefs,u)//(den*h) for den,coefs in bounds()]
        for i in range(9):
            a[i]=min(a[i],bb[i]);b[i]=max(b[i],-bb[i+9])
        for i,row in enumerate(zip(*err(h,B))):
            f[i]=max(f[i],(sum(map(abs,row))+h-1)//h)
        data[h]=(B,u)
        w=order(h)
        excess=9*h*sum(w[:6])
        l=16000*h*w[6]//G-excess
        t=(24100*h*w[6]+G-1)//G+excess
        check(0<l<=t<w[7] and t<=tenth(h)-1-q*w[8]-p*w[7])
        check((43000*h*w[7]+G-1)//G+t<w[8] and 4*w[7]<w[8])
        if h>=COMPLETE:
            group,row=coverrow(h,B,q)
            batches.setdefault(group,[]).append(row)
    print('interval',lo,hi,'ordinary',len(data))
    print('lower',*a)
    print('upper',*b)
    print('scaled row errors',*f)
    check(0<min(a) and max(b)<G and a[6]>=16000 and b[6]<=24100 and b[7]<=43000)
    check(a[8]*3>G and 20*max(y-x for x,y in zip(a,b))<G)
    m=max(f)
    check(10*m<G and 10*max(y-x for x,y in zip(a,b))<G-10*m)
    z=10*(G+max(b))//(G-10*m)
    while True:
        a1=tuple(x-z*y for x,y in zip(a,f))
        b1=tuple(x+z*y for x,y in zip(b,f))
        check(a1[8]>0)
        K=set(shifts(a1,b1))
        Z=max(max(map(abs,v)) for v in K)
        print('inflation',z,'candidates',len(K),'new bound',Z)
        if Z>=z:break
        z=Z
    extra=K-set(v for v,u in FACETS)
    for z in sorted(extra):
        dz=mul(A,z)
        best=-G
        for sign,ep in ((1,a),(-1,b)):
            uc=tuple(sign if (x+y)*sign>0 else 0 for x,y in zip(ep,dz))
            den,r=dual(uc)
            margin=min((den*dot(uc,mul(B,z))+dot(r,u)-den*(h-int(sign<0)))//den
                       for h,(B,u) in data.items())
            best=max(best,margin)
        check(best>0,z,best)
        print('excluded',*z,'margin',best)

def build():
    primary()
    batches={}
    for lo,hi in ((START,10000),(10000,STOP)):
        certify(lo,hi,batches)
    check(sorted(row[0] for batch in batches.values() for row in batch)==
          [h for h in range(COMPLETE,STOP) if h%30 not in S])
    return batches

if __name__=='__main__':
    for (name,width),rows in sorted(build().items()):
        print('group',name,width,len(rows))
