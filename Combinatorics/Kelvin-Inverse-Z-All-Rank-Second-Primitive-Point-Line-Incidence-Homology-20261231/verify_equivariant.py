"""Character checks via independent fixed-poset palindromic recursion for Q."""
import random,itertools
from functools import lru_cache

def fixture(vectors,p,perm):
    n=len(vectors); full=(1<<n)-1
    def image(x): return sum(1<<perm[i] for i in range(n) if x>>i&1)
    @lru_cache(None)
    def rank(mask):
        B={}
        for i,v in enumerate(vectors):
            if not mask>>i&1:continue
            v=list(v)
            for j,u in sorted(B.items()):
                c=v[j];v=[(a-c*b)%p for a,b in zip(v,u)]
            if any(v):
                j=next(i for i,x in enumerate(v) if x);c=pow(v[j],-1,p)
                B[j]=[(x*c)%p for x in v]
        return len(B)
    r=rank(full)
    if r not in (4,5):return None
    flats=sorted([x for x in range(1<<n) if x==image(x) and all(rank(x|1<<i)>rank(x) for i in range(n) if not x>>i&1)],key=rank)
    Q={}; Y={}
    for F in flats:
        s=rank(F); subs=[H for H in flats if H&F==H]; mu={F:1}
        for H in reversed(subs[:-1]):mu[H]=-sum(m for X,m in mu.items() if X&H==H)
        y=[0]*(s+1)
        if s==0:Q[F]=Y[F]=[1];continue
        for H in subs[:-1]:
            j=s-rank(H); signed=(-1)**j*mu[H]
            for i,c in enumerate(Q[H]):y[j+i]+=signed*c
        q=[]
        for i in range((s+1)//2):q.append(y[s-i]-y[i])
        for i,c in enumerate(q):y[i]+=c
        if y != y[::-1]:raise ValueError((p,perm,F,y))
        Y[F]=y;Q[F]=q
    points=lambda F:sum(rank(H)==1 and F&H==H for H in flats)
    lines=lambda F:sum(rank(H)==2 and F&H==H for H in flats)
    D=lines(full)-points(full)
    if r==5:D=sum(lines(H)-points(H) for H in flats if rank(H)==4)-D
    diff=Y[full][2]-Y[full][1]
    if D!=diff:raise ValueError((p,perm,Y[full],D))
    return diff

def normalize(v,p):
    c=pow(next(x for x in v if x),-1,p);return tuple(x*c%p for x in v)

def main():
    rng=random.Random(1432026); totals={2:0,3:0}; negatives=0
    # Coordinate swaps and 3-cycles induce automorphisms of vector-orbit unions.
    for p in (2,3):
        V={normalize(v,p) for v in itertools.product(range(p),repeat=5) if any(v)}
        for coord in [(1,0,2,3,4),(1,2,0,3,4),(1,0,3,2,4)]:
            def act(v):return normalize(tuple(v[i] for i in coord),p)
            orbits=[];remaining=set(V)
            while remaining:
                x=min(remaining);O={x};y=act(x)
                while y!=x:O.add(y);y=act(y)
                remaining-=O;orbits.append(O)
            for trial in range(50):
                S=set()
                for O in rng.sample(orbits,len(orbits)):
                    if len(S|O)>11:continue
                    S|=O
                    if len(S)>=8:break
                v=sorted(S);idx={x:i for i,x in enumerate(v)};perm=[idx[act(x)] for x in v]
                for action in (perm,list(range(len(v)))):
                    D=fixture(v,p,action)
                    if D is not None:
                        totals[p]+=1;negatives+=D<0
    print('exact character comparisons by field:',totals,'negative nonidentity character differences observed:',negatives)
if __name__=='__main__':main()
