"""Numerical diagnostic only; the paper's proof is analytic."""
import itertools, math
import numpy as np

def root(a,b,w,d):
    phi=math.atan2(b,a)
    def f(lam):
        return sum(math.atan2(b,a+(lam-di)/(wi*wi))
                   for wi,di in zip(w,d))-phi
    lo=max(d)
    hi=lo+1
    while f(hi)>0: hi=lo+2*(hi-lo)
    for _ in range(100):
        m=(lo+hi)/2
        if f(m)>0: lo=m
        else: hi=m
    return (lo+hi)/2

def scan(n,a,b,w,d,check_ties):
    pairs=list(itertools.combinations(range(n),2))
    L=root(a,b,w,d)
    largest=-math.inf; ties=0; count=0
    for bits in itertools.product([-1,1],repeat=len(pairs)):
        A=np.diag(d).astype(complex)
        score=[0]*n
        for (i,j),s in zip(pairs,bits):
            A[i,j]=w[i]*w[j]*(a+1j*b*s)
            A[j,i]=A[i,j].conjugate()
            score[i if s==1 else j]+=1
        l=np.linalg.eigvalsh(A)[-1]
        assert l<=L+1e-8
        is_transitive=sorted(score)==list(range(n))
        if abs(l-L)<1e-8:
            ties+=1
            if check_ties: assert is_transitive
        elif check_ties: assert not is_transitive
        largest=max(largest,l);count+=1
    assert abs(largest-L)<1e-8
    if check_ties: assert ties==math.factorial(n)
    print(f"PASS n={n} a={a} b={b} orientations={count} ties={ties} L={L:.9f}")

for n in range(2,7):
    scan(n,1.,1.,[1.]*n,[0.]*n,True)
for n in range(2,6):
    w=[1+(i%3)*.2 for i in range(n)]
    d=[((-1)**i)*(i+1)/4 for i in range(n)]
    scan(n,.7,1.2,w,d,True)
    scan(n,0.,1.2,w,d,False)
