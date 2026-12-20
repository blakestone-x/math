"""Finite checks for the noisy channel depth classification. Requires NumPy."""
from fractions import Fraction as F
from itertools import product
from math import prod
import numpy as np


def runs(bits):
    ans=[]
    a=None
    for i,c in enumerate(bits+(0,)):
        if c and a is None:
            a=i
        if not c and a is not None:
            ans.append((a,i))
            a=None
    return ans


def check_law(n):
    theta=F(1,6)
    z=[F(1),1-theta]
    for j in range(2,n+1):
        z.append((1+theta)*z[-1]-2*theta*z[-2])
    powers=[theta**i for i in range(n+1)]
    probs={}
    expansion=[F(0)]*(2**n)
    for bits in product((0,1),repeat=n):
        rr=runs(bits)
        free=tuple(int(not any(a-1<=j<=b for a,b in rr)) for j in range(n))
        p=powers[sum(bits)]*prod(z[b-a] for a,b in runs(free))
        assert p>=0
        probs[bits]=p
        for chosen in product((0,1),repeat=len(rr)):
            terms=[j for i,(a,b) in enumerate(rr) if chosen[i] for j in range(a,b)]
            expansion[sum(1<<j for j in terms)]+=p/powers[len(terms)]
    assert sum(probs.values())==1
    assert all(x==1 for x in expansion)
    return len(probs)


def schedule(m,s):
    maximum=0
    checked=0
    for bits in product((0,1),repeat=m):
        rr=runs(bits)
        extra={s*b: s*a for a,b in rr}
        for breaks in product(range(s),repeat=m):
            breaks={s*i+c for i,c in enumerate(breaks)}
            levels=[1]
            for vertex in range(1,m*s+1):
                previous=levels[-1] if vertex-1 not in breaks else 0
                if vertex in extra:
                    previous=max(previous,max(levels[extra[vertex]:]))
                levels.append(previous+1)
            assert max(levels)<=4*s
            maximum=max(maximum,max(levels))
            checked+=1
    return checked,maximum


def ptrout(x):
    # The rightmost wire is a qubit Choi factor, output first.
    d=len(x)//4
    return np.trace(x.reshape(d,2,2,d,2,2),axis1=1,axis2=4).reshape(2*d,2*d)


def kraus_choi(k):
    return sum(np.outer(a.ravel(),a.ravel().conj()) for a in k)


def damping(p):
    return kraus_choi([np.diag([1,np.sqrt(1-p)]),np.array([[0,np.sqrt(p)],[0,0]])])


def check_blocks():
    # Dimension two, blocks with two positions, including a nonunital channel.
    th=1/6
    D=np.eye(4)/2
    for N in (np.outer(np.eye(2).ravel(),np.eye(2).ravel()),damping(.22)):
        J=.09*N+.91*D
        p=.8
        Z=J-p*D
        A=p*D
        B=[np.kron(A,J),np.kron(Z,D)]
        L=[np.kron(Z,J-D),np.zeros((16,16))]
        assert np.allclose(sum(B)+sum(L),np.kron(J,J))
        assert np.linalg.norm((J-D)*2,2)>th
        for U,V in zip(B,L):
            assert np.allclose(ptrout(V),0)
            assert np.linalg.eigvalsh(th*U-V).min()>0
            assert np.linalg.eigvalsh(th*U+V).min()>0
        for i,j in product((0,1),repeat=2):
            baseline=np.kron(B[i],B[j])
            W=baseline+np.kron(L[i],L[j])/(th*th)
            assert np.linalg.eigvalsh(W).min()>0
            assert np.allclose(ptrout(W),ptrout(baseline))
        # Larger block via all simultaneous eigenvalues, no explicit giant Choi array.
        e=np.linalg.eigvalsh(J)
        f=e-p/2
        r=np.max(f/e)
        h=np.max(abs((e-.5)/e))
        assert h*r/(1-r)<=th
        s=5
        c=0
        for idx in product(range(4),repeat=s):
            row=e[list(idx)]
            T=prod(row[:-1]-p/2)
            C=prod(row[:-1])-T
            correction=T*(row[-1]-.5)
            total=0
            for mask in product((0,1),repeat=s-1):
                z=prod(p/2 if m else t-p/2 for m,t in zip(mask,row[:-1]))
                b=z*(row[-1] if any(mask) else .5)
                a=z*correction/C if any(mask) else 0
                assert abs(a)<=th*b+1e-14
                total+=a+b
                c+=1
            assert abs(total-prod(row))<1e-13
        print('Depolarizing block tests: relative perturbation bound %.8f, %d pattern/eigenvalue checks'%(h*r/(1-r),c))


def check_exclusion():
    a,b=.18,.21
    J=kraus_choi([np.diag(np.sqrt([1-a,1-b])),np.array([[0,np.sqrt(b)],[np.sqrt(a),0]])])
    _,V=np.linalg.eigh(J)
    P=V[:,-2:]@V[:,-2:].T
    lam=np.linalg.norm(np.trace(P.reshape(2,2,2,2),axis1=1,axis2=3),2)/2
    k=3
    assert 3*lam**k<.5
    D=2**k
    Pk=np.kron(P,np.kron(P,P))
    axes=[0,2,4,1,3,5,6,8,10,7,9,11]
    Pk=Pk.reshape((2,)*12).transpose(axes).reshape(D*D,D*D)
    Q=np.eye(D*D)-Pk
    def trace_in(x):return np.trace(x.reshape(D,D,D,D),axis1=1,axis2=3)
    def L(x):return Q@np.kron(x,np.eye(D))@Q
    superoperator=np.array([(trace_in(L(x.reshape(D,D)))/D).ravel() for x in np.eye(D*D)]).T
    X=np.linalg.solve(superoperator,np.eye(D).ravel()).reshape(D,D)
    assert np.linalg.eigvalsh(X).min()>0
    W=L(X)
    assert np.linalg.norm(Pk@W)<1e-10
    assert np.allclose(trace_in(W),D*np.eye(D))
    assert np.linalg.eigvalsh(W).min()>-1e-10
    print('Exclusion: nonunital rank-two channel, k=%d, lambda=%.8f, residual %.2e'%(k,lam,np.linalg.norm(Pk@W)))


if __name__=='__main__':
    print('Run law and tensor expansion checked exactly on',sum(check_law(i) for i in range(1,10)),'subsets')
    print('Six blocks, three edges apiece, number of schedules and maximum batches:',schedule(6,3))
    check_blocks()
    check_exclusion()
    print('Noisy-link checks passed.')
