"""Finite algebra tests for the single Robin ground branch argument."""
from math import comb, exp, gcd
from itertools import product
import numpy as np


def response():
    # Connected weighted network, A(a) = A0 + C^T diag(a) C.
    # C scales and samples the four accessible coordinates.
    n = 9
    edge = np.arange(1., n) % 4 / 5 + 1.
    D = np.diff(np.eye(n), axis=0)
    base = D.T @ (edge[:, None]*D) + np.diag(np.linspace(-.4,.5,n))
    C = np.diag([1.2,.8,1.4,.75]) @ np.eye(n)[[0,2,5,8]]
    chi = np.array([.3,1.,.55,.4])
    def op(a):
        return base + C.T @ (a[:,None]*C)
    def jets(a):
        es,U = np.linalg.eigh(op(a))
        p = C @ U[:,0]
        p *= np.sign(p[0])
        assert min(p)>0
        # Variation in each control direction from the bordered linear system.
        S = op(a)-es[0]*np.eye(n)
        B = np.block([[S,U[:,0:1]],[U[:,0:1].T,np.zeros((1,1))]])
        rhs = np.vstack([-C.T*p,np.zeros((1,4))])
        v = np.linalg.solve(B, rhs)[:-1,:]
        return es[0],p*p,2*p[:,None]*(C @ v)
    def reconstruct(grad,H,delta):
        # No matrix A, boundary map C or vector of hidden masses supplied.
        p = np.sqrt(grad)
        L = -H/(2*np.outer(p,p))
        block = np.block([[np.eye(4)+delta[:,None]*L,(delta*p)[:,None]],
                          [p[None,:],np.zeros((1,1))]])
        sol = np.linalg.solve(block,np.eye(5)[:,:4])
        assert np.linalg.norm(p @ sol[:4,:]) < 1e-10
        return L @ sol[:4,:]+np.outer(p,sol[4,:])
    errors=[]
    for t in [-.8,-.5,-.2,-.1]:
        E,grad,H=jets(t*chi)
        for a in [np.zeros(4), np.array([.02,-.01,.03,.02]), .05*chi]:
            assert E<np.linalg.eigvalsh(op(a))[0]
            calc=reconstruct(grad,H,a-t*chi)
            exact=C @ np.linalg.solve(op(a)-E*np.eye(n),C.T)
            errors.append(np.linalg.norm(calc-exact)/np.linalg.norm(exact))
    assert max(errors)<1e-10
    print('Boundary transfer from first-branch jets: 12 matrix responses, relative errors < 1e-10.')


def homogeneous(deg, variables):
    if variables == 1:
        yield (deg,)
        return
    for a in range(deg+1):
        for b in homogeneous(deg-a,variables-1):
            yield (a,)+b


def symmetric():
    # Degree-by-degree rank over Q by integer row operations.
    # Variables (x1,x2,y1,y2). Columns are products of entries of T.
    gen = [((1,0,0,0),(0,0,1,0)), ((0,1,0,0),(0,0,0,1)),
           ((2,0,0,0),(0,0,2,0)), ((1,1,0,0),(0,0,1,1)), ((0,2,0,0),(0,0,0,2))]
    ranks=[]
    for deg in range(9):
        basis={}
        for s in range(deg//2+1):
            for lo,hi in product(homogeneous(deg-2*s,2), homogeneous(s,3)):
                row={(0,0,0,0):1}
                for count,terms in zip(lo+hi,gen):
                    for _ in range(count):
                        new={}
                        for power,a in row.items():
                            for shift in terms:
                                key=tuple(i+j for i,j in zip(power,shift))
                                new[key]=new.get(key,0)+a
                        row=new
                assert all(row[(i,j,k,l)]==row[(k,l,i,j)] for i,j,k,l in row)
                while row:
                    key=min(row)
                    if key not in basis:
                        basis[key]=row
                        break
                    pivot=basis[key]
                    row={k:row.get(k,0)*pivot[key]-pivot.get(k,0)*row[key]
                         for k in row.keys()|pivot.keys()}
                    factor=gcd(*row.values())
                    row={k:a//factor for k,a in row.items() if a}
        fixed=deg//2+1 if deg%2==0 else 0
        expect=(comb(deg+3,3)+fixed)//2
        assert len(basis)==expect
        ranks.append(expect)
    print('Exact symmetric polynomial ranks, two coordinates in each slot, degrees 0-8:',ranks)


if __name__=='__main__':
    response()
    symmetric()
    beta=2**(1/7)
    rate=beta**6-1
    print('Path at s=.01, smallest / largest control parameter: %.3e' % exp(-rate/.01))
    print('These checks do not validate analytic continuation or noisy reconstruction.')
