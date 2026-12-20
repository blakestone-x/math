"""Illustrate the finite optimization in allocation.md. Standard Python 3.
Uses floating point. Not a certificate of convergence or finite order.
"""
import math as m


def counts(N,lo,index,sym):
    """All private allocations with given lower bounds up to equal-label symmetry."""
    cur=[0]*len(lo)
    last={}
    def visit(i,left):
        if i==len(cur):
            if left==0:
                yield tuple(cur)
            return
        label=index[i]
        prev=last.get(label,0)
        stop=left-sum(lo[i+1:])
        start=max(lo[i],prev if sym else 0,left if i+1==len(cur) else 0)
        for v in range(start,stop+1):
            last[label]=cur[i]=v
            yield from visit(i+1,left-v)
            last[label]=prev
    yield from visit(0,N)


def optimize(L,k,nu,prune=True):
    J=len(nu)
    assert min(nu)>0 and k>=1 and J>0
    U=[L/v-m.log(L) for v in nu]
    assert min(U)>0
    total=m.fsum(1/v for v in nu)
    theta=[1/(v*total) for v in nu]
    # Initial cap from any feasible integer allocation at g=0.
    guess=[int((k-1)*t) for t in theta]
    guess[0]+=k-1-sum(guess)
    cap=max(u/(2*v+1) for u,v in zip(U,guess))
    def candidates(bound):
        for j in range(J):
            if prune and nu[j] in nu[:j]:
                continue
            tags=[(i==j,nu[i]) for i in range(J)]
            # At an optimum E<=bound, g<=E, B_i<=E-log(theta_i).
            # Round the ensuing private-count lower bounds down conservatively.
            lo=[max(0,m.floor(((u-bound*(i==j))/(bound-m.log(t))-1)/2))
                for i,(u,t) in enumerate(zip(U,theta))] if prune else [0]*J
            for N in counts(k-1,lo,tags,prune):
                yield j,N,[2*v+1 for v in N]
    def floor_cost(j,p):
        ans=U[j]/(p[j]+1)
        for i in range(J):
            if i!=j:
                ans=max(ans,U[i]/p[i],(U[i]+U[j])/(p[i]+p[j]))
        return ans
    E=min(floor_cost(j,p) for j,N,p in candidates(cap))
    def objective(j,N,p):
        if prune and any((u-E*(i==j))/p[i]>E-m.log(theta[i])+1e-8
               for i,u in enumerate(U)):
            return (m.inf,j,N,0.)
        def evaluate(g):
            b=[(u+g*(-1 if i==j else 1))/p[i]-E for i,u in enumerate(U)]
            t=max(b)
            w=[theta[i]*m.exp(v-t) for i,v in enumerate(b)]
            sign=m.fsum(a*(-1 if i==j else 1)/p[i] for i,a in enumerate(w))
            return t+m.log(m.fsum(w)),sign
        lo,hi=0.,E
        if evaluate(lo)[1]>=0:
            hi=lo
        elif evaluate(hi)[1]<=0:
            lo=hi
        else:
            for _ in range(70):
                mid=(lo+hi)/2
                if evaluate(mid)[1]>0:
                    hi=mid
                else:
                    lo=mid
        return evaluate(lo)[0],j,N,lo
    z,j,N,g=min(objective(*c) for c in candidates(E))
    H=m.exp(z)
    assert min(theta)-1e-8<=H<=1+1e-8 and sum(N)==k-1
    return E,H,j,N,g


def diagnose():
    trials=0
    for nu in ((1.,),(.75,2.),(1.,1.,1.),(.5,3.,3.,2.)):
        for k in range(3,10):
            ans=optimize(300.,k,nu)
            full=optimize(300.,k,nu,False)
            assert max(abs(x-y) for x,y in zip(ans[:2],full[:2]))<1e-10
            trials+=1
    for L,k in [(1e5,33),(1e6,16),(1e5,230)]:
        for nu in [.2,1.,3.5]:
            E,H,j,N,g=optimize(L,k,[nu])
            assert abs(E-(L/nu-m.log(L))/(2*k))<1e-10 and abs(H-1)<1e-9
    print("pruned vs exhaustive allocation checks:",trials)
    print("single-cut formula checks: 9")
    print("twelve equal cuts, L=1000 n^2, max difference from H_r among all residues")
    for n in (8,32,128):
        diff=0.
        L=1000*n*n
        for r in range(12):
            E,H,*_=optimize(L,12*n+r,[2.]*12)
            S=2*n+(r>0)
            assert abs(E-(L/2-m.log(L))/S)<1e-8
            a=E/S
            b=min(a,m.log(11.)/2)
            predicted=((m.exp(b)+11*m.exp(-b))/12 if r==0 else
                       (13-r+(r-1)*m.exp(-2*a))/12)
            diff=max(diff,abs(H-predicted))
        assert diff<5/n
        print(n,"%.8g"%diff)


if __name__=="__main__":
    diagnose()
    print("nu=(1,1.5,4), L=12000. Index j starts at 1.")
    print("k      E         H        j       private counts        g/E")
    for k in range(55,69):
        E,H,j,N,g=optimize(12000,k,[1.,1.5,4.])
        print("%2d %10.5f %10.7f   %d    %18s %12.7f"%(k,E,H,j+1,str(N),g/E))
