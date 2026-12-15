"""Reconstruct exactly the h missing in checkpoint 19 and validate the transfer."""
from collections import defaultdict
from functools import cache
from hashlib import sha256
from pathlib import Path
import sys

ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent))
from population import lookup, tables, direct_input, direct_line
from model import (check, bounds, base, payload, contact_bound, order, tenth, primary,
                   G, T, S, A, FACETS, err, mass, shifts, mul, dual, old, dot, pool)
from geometry import PERM, undo

STOP=23324
def digest(data):
    return sha256(data).hexdigest()

@cache
def partition():
    todo=[h for h in range(1,STOP) if lookup(h) is None]
    direct=[h for h in todo if h<1300 or h in (1648,1798)]
    geom=[h for h in todo if h not in set(direct)]
    check((len(todo),len(direct),len(geom))==(3762,408,3354))
    check(min(direct)>=122 and max(direct)<=1798)
    check(all(h%30 not in S and 1300<=h<6000 for h in geom))
    return direct,geom

def errors(h,q,D,w):
    # Interval arithmetic for the three integer reductions, including signs.
    hi0=[(b-1)//a for a,b in zip(w,w[1:])]
    lo=[1-q-sum(hi0),0,0,0]
    hi=[0]+hi0[:3]
    i,j,k=PERM[old.model(h)]
    z2min=-((hi[k]*2)//h)
    z2max=-((lo[k]*2)//h)
    def reduce(m,shift):
        return (-((2*hi[m]*G+2*shift*h+z2max*h*G)//(2*h*G)),
                -((2*lo[m]*G+2*shift*h+z2min*h*G)//(2*h*G)))
    limits=(reduce(i,18000),reduce(j,0),(z2min,z2max))
    check(all(x<=y for x,y in limits))
    Z=tuple(max(abs(x),abs(y)) for x,y in limits)
    e=[(dot(tuple(map(abs,r)),Z)+h-1)//h for r in zip(*D[:3])]
    check(not any(e[4:]))
    e[3]+=max(0,(G*hi0[3]+h-1)//h-A[3][3])
    rest=max((G*hi0[m]+h-1)//h-A[m][m] for m in range(4,8))
    check(e[0]<=5400 and max(e[1:4])<=7200 and rest<=3000)
    return (*e[:4],rest)

def row(h,B,q):
    D=err(h,B)
    t=G*q-h*T
    if h>=4000:
        name=pool(h,D,t)[0]
        width=550
    else:
        r=D[7][1]//h
        name='M'+str(int(t//h>=-350)+int(t//h>=-100))
        name+=str(sum(r>=x for x in (-1400,-900,-550,-200)))
        width=1100
    return (name,width),(h,t,*(x for col in D for x in col[:8]))

def remainder_bound(h,w):
    return (24100*h*w[6]+G-1)//G+9*h*sum(w[:6])

def transformed(h):
    j=old.model(h)
    w=order(h)
    c=dot(w,undo((0,)*9,j,1))
    v=[dot(w,undo(tuple(int(i==k) for i in range(9)),j,1))-c for k in range(9)]
    check(all(abs(x)<=w[8] for x in [c]+v) and w[8]<10**32)
    check(v[8]>0 and c in (0,*w[:3]) and v[8]==w[8]-c)
    return h,*w,tenth(h),c,*v,remainder_bound(h,w)

def affine(rows):
    return (str(len(rows))+'\n'+''.join(' '.join(map(str,transformed(r[0])))+'\n'
            for r in rows)).encode('ascii')

@cache
def groups():
    _,geom=partition()
    batches=defaultdict(list)
    for h in geom:
        B,q,*_=base(h)
        key,data=row(h,B,q)
        batches[key].append(data)
    return dict(sorted(batches.items()))

def certify():
    direct,geom=partition()
    primary()
    a=[G]*9
    b=[0]*9
    f=[0]*9
    data={}
    reductions=[]
    print('new direct',len(direct),'geometric',len(geom))
    print('direct input',digest(direct_input(direct)))
    for h in geom:
        B,q,p,b9,b8=base(h)
        w=order(h)
        D=err(h,B)
        check(all(v[8]==-int(i==7) for i,v in enumerate(B)))
        check(contact_bound(h)>=tenth(h))
        check(mass(D)<250*G and abs(G*q-h*T)<=100*G and q>10 and 4*q>h)
        reductions.append(errors(h,q,D,w))
        u=b9[:-1]+(-q,)
        bb=[G*dot(coefs,u)//(den*h) for den,coefs in bounds()]
        for i in range(9):
            a[i]=min(a[i],bb[i])
            b[i]=max(b[i],-bb[i+9])
        for i,r in enumerate(zip(*D)):
            f[i]=max(f[i],(sum(map(abs,r))+h-1)//h)
        data[h]=(B,u)
        t=remainder_bound(h,w)
        check(0<15800*h*w[6]//G-9*h*sum(w[:6])<=t<w[7])
        check(t<=tenth(h)-1-q*w[8]-p*w[7])
        check((43500*h*w[7]+G-1)//G+t<w[8] and 4*w[7]<w[8])
    print('reduction errors',*(max(c) for c in zip(*reductions)))
    print('lower',*a)
    print('upper',*b)
    print('scaled row errors',*f)
    check(0<min(a) and max(b)<G and 3*a[8]>G and a[6]>=15800
          and b[6]<=24100 and b[7]<=43500)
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
    for z in sorted(K-set(v for v,u in FACETS)):
        dz=mul(A,z)
        scores=[]
        for sign,ep in ((1,a),(-1,b)):
            c=tuple(sign if (x+y)*sign>0 else 0 for x,y in zip(ep,dz))
            den,r=dual(c)
            scores.append([(den*dot(c,mul(B,z))+dot(r,u)-den*(h-int(sign<0)))//den
                           for h,(B,u) in data.items()])
        margin=min(max(row) for row in zip(*scores))
        check(margin>0,z,margin)
        print('excluded',*z,'margin',margin)
    batches=groups()
    check(sorted(r[0] for rows in batches.values() for r in rows)==geom)
    for (name,width),rows in batches.items():
        print('group',name,width,len(rows),digest(payload(rows)),digest(affine(rows)))

def reports():
    lines=(ROOT/'coverage.txt').read_text().splitlines(keepends=True)
    groups_seen={}
    for line in lines:
        if line.startswith('batch '):
            name=line.split()[1]
            check(name not in groups_seen)
            groups_seen[name]=b''
        groups_seen[name]+=line.encode('ascii')
    check(list(groups_seen)==[key[0] for key in groups()])
    return groups_seen

if __name__=='__main__':
    certify()
