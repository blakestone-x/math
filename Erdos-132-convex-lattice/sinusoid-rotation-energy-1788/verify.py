"""Finite rank, angle, graph and exponent checks. Python 3.9+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd

totals=Counter()


def sq(x):
    return x[0]*x[0]+x[1]*x[1]


def sub(p,q):
    return p[0]-q[0],p[1]-q[1]


def rotation(p,q):
    assert sq(p)==sq(q)>0
    a=p[0]*q[0]+p[1]*q[1]
    b=p[0]*q[1]-p[1]*q[0]
    d=sq(p)
    g=gcd(a,b,d)
    assert a*a+b*b==d*d
    return a//g,b//g,d//g


def transform(T,p):
    a,b,d=T
    return F(a*p[0]-b*p[1],d),F(a*p[1]+b*p[0],d)


def variable(T,T0):
    a,b,d=T
    e,f,h=T0
    C=a*e+b*f
    S=b*e-a*f
    assert d*h+C>0
    return F(S,d*h+C)


def curve(x,y,T0):
    # Constant and leading terms as squared lengths; sign of the
    # linear term is checked against directly transformed distances.
    a,b=transform(T0,y)
    return sq(sub(x,(a,b))),4*(x[0]*b-x[1]*a),sq(sub(x,(-a,-b)))


def trial(P,b,u,half):
    P=[sub(p,u) for p in P]
    m=len(P)
    assert len(set(P))==m
    D=[[sq(sub(x,y)) for y in P] for x in P]
    rank={r:i for i,r in enumerate(sorted(set(sum(D,[]))))}
    R=[[rank[d] for d in row] for row in D]
    for i,j in combinations(range(m),2):
        if j-i>=b:
            x,y=sub(P[j],P[i])
            assert x>=10*abs(y) and x>0
    for i,j,k in combinations(range(m),3):
        if min(k-j,j-i)>=b:
            assert R[i][k]>=max(R[i][j],R[j][k])
    J=(m+b-1)//b
    totals["short last blocks"]+=int(m%b>0)
    blocks=[list(range(i,min(i+b,m))) for i in range(0,m,b)]
    spans={}
    chains=defaultdict(list)
    for A,B in product(range(J),repeat=2):
        if abs(A-B)<2:
            continue
        r=[R[i][j] for i in blocks[A] for j in blocks[B]]
        spans[A,B]=max(r)-min(r)
        if A<B:
            chains[A+B,A%2].append((A,min(r),max(r)))
    for chain in chains.values():
        ordered=sorted(chain,reverse=True)
        assert all(p[2]<=q[1] for p,q in zip(ordered,ordered[1:]))
        totals["monotone rank chains"]+=1
    assert sum(spans.values())<=8*len(rank)*J
    X=[i for i,p in enumerate(P) if sq(p)]
    S=[i for i in X if not half or P[i][0]>0]
    totals["omitted centers"]+=m-len(X)
    shells=Counter(sq(P[i]) for i in S)
    Q=defaultdict(dict)
    for j,k in product(S,repeat=2):
        if sq(P[j])==sq(P[k]):
            T=rotation(P[j],P[k])
            assert transform(T,P[j])==P[k]
            Q[T][j]=k
    assert sum(map(len,Q.values()))==sum(v*v for v in shells.values())
    assert sum(len(v)**2 for v in Q.values())>=len(S)**2
    # Place the omitted angle outside the actual finite angle set.
    T0=(1,0,1) if half else next((k*k-1,2*k,k*k+1) for k in range(2,500)
                                if all(a*(k*k-1)+2*d*k> -h*(k*k+1)
                                       for a,d,h in Q))
    assert len(set(variable(T,T0) for T in Q))==len(Q)
    M=max(Counter(sq(P[i]) for i in block if i in X).most_common(1)[0][1]
          for block in blocks)
    labels=defaultdict(Counter)
    for i,j in product(X,S):
        coeff=curve(P[i],P[j],T0)
        labels[i//b,j//b][coeff]+=1
        assert coeff[2] or coeff[1]==0
        totals["constant graphs"]+=int(coeff[2]==0)
        totals["tied radii"]+=int(sq(P[i])==sq(P[j]))
    for data in labels.values():
        assert max(data.values())<=2*M and sum(data.values())<=b*b
        totals["repeated graphs"]+=sum(w>1 for w in data.values())
    triples=[]
    for T,images in Q.items():
        c=T[0]
        totals["quarter turns"]+=int(not c)
        totals["reverse rotations"]+=int(c<0)
        G={(j//b,k//b) for j,k in images.items()}
        assert len(G)<=4*(2*J-1)
        for (i,j),(p,q) in combinations(G,2):
            if (i-p)%2 or (j-q)%2 or i==p or j==q:
                continue
            assert (i-p)*(j-q)*c>0
            totals["strict support comparisons"]+=1
        for j,k in images.items():
            for i in X:
                if (i//b,k//b) in spans:
                    triples.append((i,j,k,T,spans[i//b,k//b]))
    assert sum(t[-1] for t in triples)<=len(Q)*b*b*sum(spans.values())
    W=1+2*sum(t[-1] for t in triples)//len(triples)
    records=defaultdict(Counter)
    for i,j,k,T,width in triples:
        if width>W:
            continue
        z=variable(T,T0)
        price=(1+z*z)*D[i][k]
        c0,c1,c2=curve(P[i],P[j],T0)
        assert price==c0+c1*z+c2*z*z
        records[i//b,j//b][z,price]+=1
        totals["evaluations"]+=1
    assert 2*sum(sum(c.values()) for c in records.values())>=len(triples)
    assert sum(map(len,records.values()))<=8*J*J*len(Q)*(W+1)
    for cell,data in records.items():
        for (z,t),v in data.items():
            weighted=sum(w for (a,d,e),w in labels[cell].items() if
                         a+d*z+e*z*z==t)
            assert v<=weighted
            totals["weighted record checks"]+=1


def ledger():
    for a,g,h in [(F(1,2),F(37,125),F(257,500)),(F(3,5),F(1,10),F(2,5)),
                  (F(5,12),F(1,3),F(2,3)),(F(4,7),F(2,7),F(3,7))]:
        cap=max(0,(g+3*h)/4,(2*a+2*g+7*h)/12,(g-a+2*h)/2)
        if a==F(1,2):
            assert cap==F(919,2000)
        for step in range(1,51):
            excess=F(step,10000)
            e=cap+excess
            eps=excess/100
            if e>h:
                continue
            for delta in (F(0),(h-e)/2,h-e):
                t=e+2*delta
                p=t+a+delta
                target=2+t-delta
                cells=2-2*a
                raw=[3*(cells-target)+2*p+4*a+g,
                     11*(cells-target)+6*p+18*a+2*g+22*eps,
                     cells+p+g-target,cells+2*a-target]
                assert raw==[g-t+5*delta,2*a+2*g-5*t+17*delta+22*eps,
                             g-a+2*delta,delta-t]
                assert max(raw)<0
                totals["rational ledgers"]+=1


def main():
    assert __debug__
    micro=[(0,0),(1,0),(0,1),(-1,0),(0,-1)]
    P=[(100*i+x,y) for i in range(-4,5) for x,y in micro]
    for center in ((0,0),(0,17),(0,-101),(1,5)):
        for A in (P,P[:-2]):
            for half in (False,True):
                trial(A,len(micro),center,half)
    ledger()
    for name in sorted(totals):
        print(name,totals[name])
    assert min(totals.values())>0
    print("angular cap at half scale",F(919,2000))


if __name__=="__main__":
    main()
