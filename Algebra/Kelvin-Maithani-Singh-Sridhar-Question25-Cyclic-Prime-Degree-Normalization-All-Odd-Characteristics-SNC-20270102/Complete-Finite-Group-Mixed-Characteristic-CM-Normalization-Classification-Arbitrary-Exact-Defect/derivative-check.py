"""Finite exact checks of the multiblock odd-prime Pascal filtration.
This is only a diagnostic of the constructive sufficiency identity, not an
unbounded theorem proof. Uses Python standard library sparse polynomials.
"""
from random import Random
from math import prod

def add(a,b,p):
    c=a.copy()
    for k,v in b.items():
        c[k]=(c.get(k,0)+v)%p
        if not c[k]: del c[k]
    return c

def scale(a,c,p):
    return {k:v*c%p for k,v in a.items() if v*c%p}

def mul(a,b,p):
    c={}
    for x,u in a.items():
        for y,v in b.items():
            z=tuple(i+j for i,j in zip(x,y))
            c[z]=(c.get(z,0)+u*v)%p
    return {k:v for k,v in c.items() if v}

def power(a,n,p,one):
    b=one
    for _ in range(n): b=mul(a,b,p)
    return b

def run_case(p,r,d,rows):
    # variables x[0:r],y[0:r],z[0:r],s; polynomials in F_p
    nv=3*r+1
    def mon(indices):
        z=[0]*nv
        for i in indices: z[i]+=1
        return {tuple(z):1}
    one=mon([])
    W=[mon([r+j for j in range(r) if j!=i]) for i in range(r)]
    X=[mul(mon([i]),W[i],p) for i in range(r)]
    # For each block i, G_i(s)=z_i^(d-1) d prod Q_h(s/z_i).
    # Substitute s=X_i+t; all terms must have total (t,y_i) degree≥d-1.
    for i in range(r):
        ss=add(X[i],mon([3*r]),p)
        zz=mon([2*r+i])
        g=scale(one,d,p)
        for row in rows:
            inds=[(2*r+j if row[j] else r+j) for j in range(r)]
            D=mon(inds)
            Q=mul(D,ss,p)
            # z_i times Q_h(s/z_i) = D*s - z_i sum(D/z_j)*X_j
            for j in range(r):
                if row[j]:
                    ids=inds.copy();ids.remove(2*r+j)
                    Q=add(Q,scale(mul(mul(zz,mon(ids),p),X[j],p),-1,p),p)
            g=mul(g,Q,p)
        assert all(k[3*r]+k[r+i]>=d-1 for k in g),(p,r,d,rows,i)
        # top coefficient in t (also s) is d*prod D_h
        top=scale(power(one,1,p,one),d,p)
        for row in rows:
            top=mul(top,mon([(2*r+j if row[j] else r+j) for j in range(r)]),p)
        found={k[:-1]+(0,):v for k,v in g.items() if k[-1]==d-1}
        assert found==top
    return r

def main():
    rnd=Random(20270102)
    cases=checks=0
    for p in (3,5,7,11):
        for r in (1,2,3):
            for d in range(2,min(p,7)):
                patterns=[]
                if r*(d-1)<=4:
                    for mask in range(1<<(r*(d-1))):
                        patterns.append([[bool(mask&(1<<(h*r+j))) for j in range(r)] for h in range(d-1)])
                else:
                    for _ in range(5):
                        patterns.append([[bool(rnd.getrandbits(1)) for j in range(r)] for h in range(d-1)])
                for rows in patterns:
                    checks+=run_case(p,r,d,rows); cases+=1
    print(f"PASS {cases} exact multiblock products; {checks} block-local Taylor checks; p=3,5,7,11; r=1,2,3.")
if __name__=='__main__': main()
