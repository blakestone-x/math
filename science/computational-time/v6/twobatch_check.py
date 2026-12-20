"""Rational certificates for exact two-batch qubit thresholds.
SciPy proposes actions and a score. All certification uses integers.
One for identity in internal tuples, zero for nonidentity.
"""
from itertools import product
from math import prod
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix

def bits(n):
    return product((1,0),repeat=n)

def cases(m):
    # Any free set has nonadjacent edges. Put only their heads in batch two.
    for t in bits(m):
        if any(x and y for x,y in zip(t,t[1:])):
            continue
        F=tuple(i for i,x in enumerate(t) if x)
        L=tuple(i+1 for i in F if i+1<m)
        B=tuple(i for i in range(m) if i not in F and i not in L)
        yield F,L,B

def place(x,idx,m):
    return sum((1-y)<<(m-j-1) for y,j in zip(x,idx))

def options(inds,m):
    return [(place(x,inds,m),3**(len(x)-sum(x))) for x in bits(len(inds))]

def propose(m,num,den,primal):
    # A normal-form flow program with a lower-bound reserve on the uniform policy.
    entries=[]
    nvars=nr=0
    U=None
    for F,L,B in cases(m):
        base=nvars
        if not F:
            U=base
        nvars+=1
        for early,eb in options(B,m):
            entries.append((nr,base,-1))
            for free,_ in options(F,m):
                entries.append((nr,nvars,1))
                for late,el in options(L,m):
                    entries.append((~(early|free|late),nvars,eb*el/(4**(len(B)+len(L)))))
                nvars+=1
            nr+=1
    size=2**m
    nr+=size
    for j in range(size):
        entries.extend([(~j,nvars+j,1),(~j,nvars+size+j,-1)])
    r,c,z=zip(*entries)
    A=coo_matrix((z,(np.array(r)%nr,c)),shape=(nr,nvars+2*size)).tocsr()
    b=np.zeros(nr)
    for j in range(size):
        k=j.bit_count()
        b[~j]=num**(m-k)*(den-num)**k/den**m
    cost=np.zeros(A.shape[1])
    cost[nvars:]=1
    if primal:
        cost[nvars:]=1.e4
        cost[U]=-1
    sol=linprog(cost,A_eq=A,b_eq=b,method="highs",
                options={"primal_feasibility_tolerance":1.e-10,
                         "dual_feasibility_tolerance":1.e-10})
    assert sol.success
    if primal:
        return sol.x[:nvars]
    return sol.eqlin.marginals[-size:][::-1]

def certify_primal(m,num,den):
    # Round policy probabilities down, rescaling conditional masses to be exact.
    x=propose(m,num,den,True)
    D=10**14
    R=D
    q=[0]*(2**m)
    i=0
    for F,L,B in cases(m):
        w=int(x[i]*D) if F else 0
        assert w>=0
        i+=1
        R-=w
        for early,eb in options(B,m):
            choices=options(F,m)
            weights=[max(0,int(value*D)) for value in x[i:i+len(choices)]]
            i+=len(choices)
            assert sum(weights)>0 or w==0
            if w==0:
                continue
            norm=sum(weights)
            weights=[w*z//norm for z in weights]
            weights[0]+=w-sum(weights)
            assert min(weights)>=0 and sum(weights)==w
            for prob,(free,_) in zip(weights,choices):
                for late,el in options(L,m):
                    q[early|free|late]+=eb*el*prob*4**len(F)
    assert i==len(x) and R>0
    # q is nonuniform part in units 1/(D * 4^m). Uniform fraction R/D.
    sl=0
    diff=[]
    for j,v in enumerate(q):
        k=j.bit_count()
        diff.append(D*4**m*num**(m-k)*(den-num)**k-(v+R*3**k)*den**m)
    assert sum(diff)==0
    # In units 1/(D * 4^m * den^m), the coefficient for subset S
    # equals sum_z diff[z] product_{i in S}(3 if identity else -1).
    for s in range(1,2**m):
        sl+=abs(sum(v*((-1)**(j&s).bit_count())*3**(s.bit_count()-(j&s).bit_count())
                    for j,v in enumerate(diff)))
    assert sl<R*4**m*den**m

def certify_dual(m,num,den):
    f=[round(float(x)*10**10) for x in propose(m,num,den,False)]
    best=None
    for F,L,B in cases(m):
        val=4**len(F)*sum(eb*max(sum(el*f[early|free|late] for late,el in options(L,m))
                                for free,_ in options(F,m))
                        for early,eb in options(B,m))
        best=val if best is None else max(best,val)
    target=sum(v*num**(m-j.bit_count())*(den-num)**j.bit_count() for j,v in enumerate(f))
    assert target*4**m>best*den**m

def main():
    den=100000
    for m,lo in [(3,43512),(4,41286),(5,40267),(6,39962),(7,39777),(8,39592)]:
        certify_primal(m,lo,den)
        certify_dual(m,lo+1,den)
        print(f"{m+1} labs: {lo}/{den} < h < {lo+1}/{den}. Both integer certificates passed.",flush=True)
    print("The strict lower inequalities follow from the nonzero interior reserve.")
if __name__=="__main__":
    main()
