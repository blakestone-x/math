"""Odd final-remainder checks: two independent legal-game recurrences."""
from functools import lru_cache
from itertools import combinations, product
from collections import Counter
from math import comb


@lru_cache(None)
def pick(S,d):
    """One pick; continue when short, including subsequent picks in this turn."""
    if not S:
        return -int(d>0)
    A = []
    for i,x in enumerate(S):
        v = pick(S[:i]+S[i+1:], abs(x-d))
        A.append(v if x<d else -v)
    return max(A)


@lru_cache(None)
def turns(S,d):
    """Independent minimax over entire turns: place the largest selected last."""
    if d >= sum(S):
        return -int(d>sum(S))
    best = -1
    for k in range(1,len(S)+1):
        if k>1 and sum(S[:k-1])>=d:
            break
        for J in combinations(S,k):
            h = sum(J)-d
            if h<0 or (k>1 and h>=J[-1]):
                continue
            U = tuple(x for x in S if x not in J)
            best = max(best,-turns(U,h))
            if best==1:
                return 1
    return best


def gap(U):
    return sum(U[1::2])-sum(U[::2])



def partitions(b,colors):
    a=[1]+[0]*b
    for k in range(1,b+1):
        for _ in range(colors):
            for i in range(k,b+1):
                a[i]+=a[i-k]
    return a


def generators(S,r,b):
    """List surviving odd remainders using increasing displacements."""
    def shifts(odd,start,left):
        j=len(odd)
        if j==r:
            yield odd
        else:
            for delta in range(start,min(len(S)-2*r+1,left//(r-j))+1):
                i=2*j+delta
                cost=S[i]-S[2*j]
                if cost<=left:
                    yield from shifts(odd+(i,),delta,left-cost)
    for odd in shifts((),0,b):
        for even in product(*(range(i+1,j) for i,j in zip(odd,odd[1:]))):
            yield tuple(S[i] for p in zip(odd,even) for i in p)+(S[odd[-1]],)


def check(S,q,K,counts):
    n=len(S)
    r=(n-q+1)//2
    P=S[:2*r]
    d=sum(S[2*r:])+gap(P)-K
    assert sum(S[2*r:])<d<=sum(S[:q]) and d<sum(S)
    v=pick(S,d)
    assert v==turns(S,d)
    b=K//2
    raw=list(generators(S,r,b)) if K>=0 else []
    keep=set(raw)
    assert len(keep)==len(raw)
    if K>=0:
        assert len(keep)<=sum(partitions(b,2))<=2**b*sum(partitions(b,1))
    scores=[]
    for R in combinations(S,2*r-1):
        counts['all']+=1
        g=sum(S)-sum(R)-d
        assert 0<=g
        A=sum(R[::2])-sum(P[::2])
        assert (R in keep)==(2*A<=K)
        assert R[-1]-g-gap(R[:-1])==2*A-K
        score=-pick(R,g)
        if R not in keep:
            assert score==-1
            continue
        counts['keep']+=1
        replies=[]
        for i,y in enumerate(R):
            W=R[:i]+R[i+1:]
            h=y-g
            assert h-gap(W)<=2*A-K
            if W:
                assert abs(h)<=W[0] and 2*(W[-1]-W[0])-1<=W[0]
            child=pick(W,abs(h))
            replies.append(child if h>=0 else -child)
            counts['ties']+=h==0
            counts['same']+=h<0
        assert min(replies)==score
        scores.append(score)
    assert v==max(scores,default=-1)
    if K>=0:
        m=max(2*r,sum(x<=P[-2]+b for x in S))
        H=S[:m]
        dh=d-sum(S[m:])
        assert 2*r<=m<=2*r-1+min(q,max(1,b))
        assert all(set(R)<=set(H) for R in keep)
        assert 0<dh<=sum(H[:m-2*r+1])
        assert pick(H,dh)==v
        counts['short']+=m<n
        if K<=3:
            assert m==2*r and pick(P,gap(P)-K)==v
            counts[K]+=1
    counts['positions']+=1


def scan(boards,params):
    ct=Counter()
    for S in boards:
        for q in range(1,len(S)):
            if (len(S)-q)%2==0:
                continue
            m=len(S)-q+1
            g=gap(S[:m])
            c=sum(S[m:])
            low=g+c-sum(S[:q])
            if params is not None:
                low=max(params,low)
            for K in range(low,g):
                check(S,q,K,ct)
    print("positions, all odd remainders, candidates, shortened:",ct['positions'],
          ct['all'],ct['keep'],ct['short'])
    print("layers 0 1 2 3:",*(ct[k] for k in range(4)))
    print("responding pick ties, same-turn continuations:",ct['ties'],ct['same'])


def sharp():
    for b in range(13):
        r=2*b+1
        q=b+1
        n=2*r+q-1
        L=4*n*n
        S=(L,)+tuple(range(L+2,L+n+1))
        P=S[:2*r]
        d=sum(S[2*r:])+2
        assert len(S)==n and S[0]>=2*(S[-1]-S[0])-1
        assert sum(S[:q-1])<d<=sum(S[:q]) and d<sum(S)
        assert gap(P)-2==2*b and S[1]-S[0]==2
        A=list(generators(S,r,b))
        assert len(A)==len(set(A))==sum(partitions(b,2))
        print("sharp b",b,"candidates",len(A))


def shifted_examples():
    S=(25,27,28,31,33,34,35)
    assert pick(S,37)==turns(S,37)==0 and gap(S[:-1])-2==4
    assert pick(S[:-1],2)==-1 and pick(S[:-2]+(35,),3)==0
    good=[R for R in combinations(S,5) if -pick(R,sum(S)-sum(R)-37)>=0]
    assert good and all(35 in R for R in good)
    print("K=4 nonlosing final remainders:",good)


if __name__=="__main__":
    print("containing 20 in [20,29], size>=3, K>=-2")
    scan(((20,)+T for k in range(2,10) for T in combinations(range(21,30),k)),-2)
    pick.cache_clear()
    turns.cache_clear()
    print("sharp heights, spans 1..10, all eligible deficits")
    scan(((2*D-1,)+T+(3*D-1,) for D in range(1,11)
          for k in range(D) for T in combinations(range(2*D,3*D-1),k)),None)
    shifted_examples()
    sharp()
