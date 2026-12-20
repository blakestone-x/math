"""Binary random-label flow LP for independent depolarization in duality.md.
Zero is identity, one is a nonidentity. Small finite instances only.
"""
from itertools import product
from math import prod
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix

def game(n,edges,r,a=None):
    if a is None:
        a=[0.25]*len(edges)
    assert 1<=r<=n and len(a)==len(edges) and all(0<x<1 for x in a)
    full=(1<<n)-1
    initial=(0,0,(-1,)*len(edges))
    states={initial:0}
    agenda=[initial]
    coeff=[]
    flows=0
    def index(s):
        if s not in states:
            states[s]=len(agenda)
            agenda.append(s)
        return states[s]
    for state in agenda:
        t,S,z=state
        if S==full:
            continue
        # Stop early by processing all remaining vertices. Merge all terminal times.
        rem=full^S
        A=rem
        while A:
            T=S|A
            free=[]
            chance=[]
            for j,(u,v) in enumerate(edges):
                if (S>>u)&1 and (A>>v)&1:
                    free.append(j)
                if (A>>u)&1 and (T>>v)&1:
                    chance.append(j)
            for action in product([0,1],repeat=len(free)):
                coeff.append((states[state],flows,1))
                labels=list(z)
                for j,val in zip(free,action):
                    labels[j]=val
                for pick in product([0,1],repeat=len(chance)):
                    prob=1.
                    for j,val in zip(chance,pick):
                        labels[j]=val
                        prob*=a[j] if not val else (1-a[j])
                    dest=index((r if T==full else t+1,T,tuple(labels)))
                    coeff.append((dest,flows,-prob))
                flows+=1
            A=(A-1)&rem if t+1<r else 0
    leaves=list(product([0,1],repeat=len(edges)))
    for j,pat in enumerate(leaves):
        row=states.get((r,full,pat))
        assert row is not None
        # Claimed common mass <= target via variable bound, <= simulated via slack.
        coeff.extend([(row,flows+j,1),(row,flows+len(leaves)+j,1)])
    rows,cols,data=zip(*coeff)
    costs=np.r_[np.zeros(flows),-np.ones(len(leaves)),np.zeros(len(leaves))]
    mat=coo_matrix((data,(rows,cols)),shape=(len(states),len(costs))).tocsr()
    supply=np.zeros(len(states))
    supply[0]=1
    def error(H):
        target=[prod(H[j] if x==0 else 1-H[j] for j,x in enumerate(pat)) for pat in leaves]
        bounds=[(0,None)]*flows+[(0,q) for q in target]+[(0,None)]*len(leaves)
        opt=linprog(costs,A_eq=mat,b_eq=supply,bounds=bounds,method='highs',
                    options={'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
        assert opt.success, opt.message
        assert np.linalg.norm(mat@opt.x-supply,ord=np.inf)<1.e-7
        assert abs(opt.fun - opt.eqlin.marginals@supply - opt.upper.marginals[flows:flows+len(leaves)]@target)<1.e-7
        return max(0.,1+opt.fun)
    return error

def path(n):
    return [(i,i+1) for i in range(n-1)]

def main():
    rng=np.random.default_rng(837)
    count=0
    for n in range(2,7):
        m=n-1
        lp=game(n,path(n),m)
        for H in [[.25]*m,[1.]*m,[.25**(1/m)]*m,
                  *[rng.uniform(.25,1,m) for _ in range(7)]]:
            assert abs(lp(H)-max(0.,prod(H)-.25))<1.e-7
            count+=1
    lp=game(4,path(4)+[(0,2),(0,3),(1,3)],3)
    for h in (.47,.73,1.):
        assert abs(lp([h,h,h,1,1,1])-max(0,h**3-.25))<1.e-7
    print(count,'one-round formulas and 3 perfect bypass cases checked by binary flow LP')
    print('Two batches, qubits. Maximum private-record errors by ideal identity probability H')
    print('labs     H=.40    H=.45    H=.50    H=.60    H=.75')
    for n in range(3,9):
        lp=game(n,path(n),2)
        errors=[lp([h]*(n-1)) for h in (.4,.45,.5,.6,.75)]
        print(n,'   '+' '.join(f'{e:.7f}' for e in errors))
        if n==3:
            assert max(abs(err-max(0,h*h-.25)) for err,h in zip(errors,(.4,.45,.5,.6,.75)))<1.e-7
    print('All checks are finite numerical LP tests.')
if __name__=='__main__':
    main()
