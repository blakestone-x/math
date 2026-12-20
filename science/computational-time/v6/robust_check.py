"""Small exact checks of the finite-memory depth argument in robust.md."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import prod


def peak(r):
    """Count schedules with no eligible radius-two peak, retaining only the last four labs."""
    states = {(): 1}
    total = 0
    for n in range(1, 4*r+2):
        nxt = defaultdict(int)
        for s, count in states.items():
            for t in range(1,r+1):
                p = s+(t,)
                if len(p)==5 and p[2]==max(p):
                    continue
                nxt[p[-4:]] += count
        if not nxt:
            return n-1,total
        states = nxt
        total = sum(nxt.values())
    raise AssertionError("A schedule violates the peak lemma")


def apply_uniform(P, g, m, a):
    """Act on all axes by (1-a)I+aU, including negative a during inversion."""
    for j in range(m):
        marginal = defaultdict(F)
        for z,w in P.items():
            marginal[z[:j]+z[j+1:]] += w
        P = {z:(1-a)*w+a*marginal[z[:j]+z[j+1:]]/g for z,w in P.items()}
    return P


def chain(g, m, q, varying=False):
    # Any time-dependent stochastic matrices with entries >= q/g are admissible.
    def entry(i,x,y):
        if varying:
            return (1-q)*int((x*x+i)%g==y) + q/g
        return (1-q)*int(x==y)+q/g
    P = {z:F(1,g)*prod(entry(i,x,y) for i,(x,y) in enumerate(zip(z,z[1:])))
         for z in product(range(g),repeat=m)}
    assert sum(P.values())==1
    if not varying:
        for i in range(1,m-1):
            isolated = sum(w for z,w in P.items() if z[i]!=z[i-1] and z[i]!=z[i+1])
            assert isolated == ((1-F(1,g))*q)**2
    h = q*q/(8*g)
    Q = apply_uniform(P,g,m,-h/(1-h))
    assert min(Q.values())>0 and sum(Q.values())==1
    assert apply_uniform(Q,g,m,h)==P
    return len(P)


def block():
    """Exhaust the baseline patterns and check the signed correction pointwise."""
    g,s,u,a = 4,2,1,F(19,20)
    theta = F(1,8)
    assert ((1-a)/(1-a+a/g))**s<=theta/(1+theta) and (1-a)**u<=F(1,2)
    J = [a/g+(1-a)*(i==0) for i in range(g)]
    count=0
    for z in product(range(g),repeat=s):
        T=(1-a)**s*int(not any(z))
        C=prod(J[j] for j in z)-T
        result=defaultdict(F)
        for mask in product(range(2),repeat=s):
            Cz=prod(a/g if m else (1-a)*(j==0) for m,j in zip(mask,z))
            residual=F()
            for y in product(range(g),repeat=u):
                A=prod(J[j] for j in y)
                Bp=(A-(1-a)**u*int(not any(y)))/(1-(1-a)**u)
                if any(mask):
                    B=Cz*A
                    L=Cz*T/C*(A-Bp)
                else:
                    B=T*Bp
                    L=F()
                assert abs(L)<=theta*B
                residual+=L
                result[y]+=B+L
                count+=1
            assert residual==0
        for y,w in result.items():
            assert w==prod(J[j] for j in z+y)
    return count


def runs(S):
    interval=[]
    answer=[]
    for i,b in enumerate(S):
        if b:
            interval.append(i)
        if not b and interval:
            answer.append(tuple(interval))
            interval=[]
    if interval:
        answer.append(tuple(interval))
    return frozenset(answer)


def run_law(n):
    theta=F(1,8)
    sets=[runs(S) for S in product(range(2),repeat=n)]
    weights={}
    for S in sorted(sets,key=len,reverse=True):
        incl=theta**sum(map(len,S))
        weights[S]=incl-sum(v for T,v in weights.items() if S<T)
        assert weights[S]>=0
    assert sum(weights.values())==1
    for S in sets:
        assert sum(w for T,w in weights.items() if S<=T)==theta**sum(map(len,S))
    return len(sets)


if __name__=='__main__':
    for r in range(1,8):
        m,count=peak(r)
        assert m<4*r+1
        print(f'r={r}, maximum peak-free labs={m}, such schedules={count}')
    total=sum(chain(4,5,q,varying) for q in [F(1,100),F(1,3),F(2,3),F(1)]
              for varying in [False,True])
    print('Positive inverse and exact refactorization, string probabilities:',total)
    print('Block pointwise and mass checks:',block())
    print('Exact maximal-run inclusion probabilities:',sum(run_law(i) for i in range(1,9)))
