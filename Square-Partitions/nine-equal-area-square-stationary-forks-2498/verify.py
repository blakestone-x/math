#!/usr/bin/env python3
from dual import *
from system9 import system,CASES
import exact9 as ex
from boxes import terms,WALL,isqrt,product

def direct(obj):
    b,P=json.loads(Path(__file__).with_name('nom%d.json'%obj.h).read_text())
    assert type(b)==int and b>0 and len(P)==9
    B,R,cost=terms(WALL,P)
    for a,e in obj.edges:
        assert all((x-u)**2+(y-v)**2<=b*b for (x,y),(u,v) in product(B[a],B[e]))
    C=sum(isqrt(2*x//9)for x in R)-cost
    print('nominal C,b',C,b,'floor 1e-6',10**6*C//b)
    assert 1000*C>3901*b

def unique(obj,l,u):
    assert obj.h==2
    z=[ex.I(ex.pt(a).a,ex.pt(b).b) for a,b in zip(l,u)]
    q={i:z[32+e]for i,e in obj.cyc.items()}
    for i in obj.cut:q[i]=q[i-1]+z[32+i]
    box=z[:16]+[q[i]for i in range(8)]
    variables=[ex.Jet(v,{i:ex.pt(1)})for i,v in enumerate(box)]
    rows=system(obj.cut,variables,ex.Jet(ex.PI),ex.jets)[0]
    C=ex.inverse(rows)
    jac=[[y.g.get(i,ex.pt(0))for y in rows]for i in range(24)]
    norm=max(sum((int(i==j)-sum((b*r for b,r in zip(row,col)),ex.pt(0))).mag()
                   for j,col in enumerate(jac))for i,row in enumerate(C))
    print('injectivity norm / 10^56',norm)
    assert norm<ex.Q

def verify(obj):
    rounds={2:6,3:2,4:6}[obj.h]
    proof=[json.loads(Path(__file__).with_name('update-%d-%d.json'%(obj.h,k)).read_text())
           for k in range(rounds)]
    if obj.h!=2:proof.append(json.loads(Path(__file__).with_name('reject-%d.json'%obj.h).read_text()))
    l,u=initial(obj)
    print('initial box units 1e-8: lower,upper by lengths,turns,curvatures')
    for j in (0,16,32):
        for a in (l,u):
            print(*[int(x*GRID)for x in a[j:j+16]])
    sizes=[]
    for k,p in enumerate(proof):
        rows,n=relaxation(obj,l,u)
        if not k:print('rows, slots',len(rows),n)
        if obj.h!=2 and k+1==len(proof):
            val=reject(rows,n,p)
            print('update sizes',*sizes)
            print('rejection margin floor at scale 1e12',val//1)
            assert val>0
            return
        l,u=step(obj,l,u,rows,n,p)
        assert all(a<b for a,b in zip(l,u))
        sizes.append(len(p))
        print('max widths units 1e-8',*[int(GRID*max(y-x for x,y in zip(l[i:i+16],u[i:i+16])))for i in range(0,48,16)])
    assert obj.h==2
    print('update sizes',*sizes)
    unique(obj,l,u)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    for h,J in enumerate(CASES):
        print('forks',J)
        obj=Geometry(h)
        if h in (0,1,5):direct(obj)
        else:verify(obj)
    print('PASS: five incidences excluded; adjacent pair has at most one solution.')

