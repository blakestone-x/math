"""Independent finite certificates for curvature observations, using only Python.
Uses sectional tensors (p wedge q) tensor (p wedge q) to avoid the v5 basis.
All ranks below are over a prime field. Bounds over the reals follow by minors.
"""
from itertools import combinations, product
from math import isqrt
from random import Random

prime = 65537
assert all(prime % i for i in range(2, isqrt(prime)+1))
rng = Random(7139)
def vec():
    return tuple(rng.randint(-20,20) for _ in range(4))
forms = [(vec(),vec()) for _ in range(20)]
def dot(x,y):
    return sum(a*b for a,b in zip(x,y))
def metric(x,y):
    return dot(x,y)-2*x[0]*y[0]
def response(x,y):
    d=[a-b for a,b in zip(x,y)]
    dd=metric(d,d)
    clocks=[]; volumes=[]
    for p,q in forms:
        sec=(dot(p,x)*dot(q,y)-dot(q,x)*dot(p,y))**2
        # Ric(d,d) is the metric norm squared of the covector F(.,d)
        f=[a*dot(q,d)-b*dot(p,d) for a,b in zip(p,q)]
        ric=metric(f,f)
        scal=2*(metric(p,p)*metric(q,q)-metric(p,q)**2)
        clocks.append(sec)
        volumes.append(120*sec-dd*(scal*dd+6*ric))
    return clocks,volumes

def rank(rows,extract=None):
    base={}
    for row in rows:
        z=[x%prime for x in row]
        for i in range(len(z)):
            if not z[i]:
                continue
            if i in base:
                a=z[i]
                for j,c in base[i]:
                    z[j]=(z[j]-a*c)%prime
            else:
                a=pow(z[i],-1,prime)
                base[i]=[(j,(a*c)%prime) for j,c in enumerate(z) if c]
                if extract is not None and i>=64:
                    extract.append(z[64:])
                break
    return len(base)

def check(x,edges,expected,residuals=None):
    mats=[[],[],[]]
    for i,j in edges:
        pos=[0]*(4*len(x))
        for b in range(4):
            pos[4*i+b]=x[i][b]-x[j][b]
            pos[4*j+b]=-pos[4*i+b]
        # Raising a perturbation index and rescaling never changes rank.
        clocks,volumes=response(x[i],x[j])
        for mat,extra in zip(mats,([],clocks,volumes)):
            mat.append(pos+extra)
    ranks=tuple(rank(m, residuals[i] if residuals else None) for i,m in enumerate(mats))
    if residuals is None: print(len(x),'vertices',len(mats[0]),'readings, ranks',ranks)
    assert ranks==expected,(ranks,expected)

if __name__=='__main__':
    # Integer witnesses need not themselves be timelike for a polynomial test.
    x=[vec() for _ in range(20)]
    check(x,product(range(8),range(8,20)),(70,90,90))
    check(x,(e for e in combinations(range(20),2) if e[0]<7),(70,89,90))
    check(x[:11],(e for e in combinations(range(11),2) if e!=(3,9)),(34,54,54))
    check(x[:12],(e for e in combinations(range(12),2) if not(e[0]==2 and e[1]>=5)),(38,58,58))
    residuals=[None,[],[]]
    for i in range(20):
        check([vec() for _ in range(16)], product(range(5),range(5,16)),
              (54,55,55), residuals)
    assert rank(residuals[1])==rank(residuals[2])==20
    print('20 independent curvature directions from disjoint K(5,11) pieces for both observables')
    # Critical finite constants in the degree-peeling bounds.
    payment=sum(max(0,min(n-1,17+162//(n-9))-17) for n in range(18,172))
    assert payment==340
    print('Independent curvature minors and peeling constant passed.')
