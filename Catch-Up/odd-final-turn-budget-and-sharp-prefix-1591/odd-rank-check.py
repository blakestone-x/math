"""Exact finite checks: two independent legal-game recurrences. Python 3.9+."""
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


@lru_cache(None)
def partitions(a,h):
    if a==0: return 1
    if not h or a<0: return 0
    return partitions(a,h-1)+partitions(a-h,h)


def odd_indices(n,r,b,p=(),start=0):
    if len(p)==r:
        yield p
        return
    j = len(p)
    for z in range(start, min(n-2*r,b//(r-j))+1):
        yield from odd_indices(n,r,b-z,p+(2*j+z,),z)


def candidates(S,r,b):
    n = len(S)
    for O in odd_indices(n,r,b):
        for E in product(*(range(i+1,j) for i,j in zip(O,O[1:]+(n,)))):
            yield tuple(S[i] for pair in zip(O,E) for i in pair)


def check_at(S,d,q,ct,H):
    n=len(S)
    m=n-q+1
    P=S[:m]
    E=sum(S[m:])-d
    K=gap(P)+E
    assert E<0 and d>sum(S[:q-1]) and d<=sum(S[:q])
    b=K//2
    raw = set()
    if b>=0:
        A=list(candidates(S,m//2,b))
        raw=set(A)
        part=sum(partitions(i,i) for i in range(b+1))
        assert len(A)==len(raw)<=q*2**b*part<=n*2**b*part
    survivors=[]
    for U in combinations(S,m):
        t=d-(sum(S)-sum(U))
        assert 0<t<=U[0] and U[0]>=2*(U[-1]-U[0])-1
        index=sum(S.index(u)-2*i for i,u in enumerate(U[::2]))
        assert (U in raw)==(index<=b)
        displacement=sum(U[::2])-sum(P[::2])
        assert index<=displacement and t-gap(U)==2*displacement-K
        v=pick(U,t)
        if displacement>b:
            assert v==-1
        else:
            survivors.append(v)
            if K in (0,1):
                assert U[:-1]==P[:-1] and t==gap(U)-K
                assert v==pick(P,-E)
    exact=pick(S,d)
    assert turns(S,d)==exact==max(survivors,default=-1)
    ct[exact]+=1
    ct['raw']+=len(raw)
    ct['kept']+=len(survivors)
    ct['all']+=comb(n,m)
    ct['above']+=d>S[-1]
    if K in (0,1):
        assert exact==pick(P,-E)
        H[K,exact]+=1


def scan():
    ct,H = Counter(),Counter()
    for n in range(3,11):
        for others in combinations(range(21,30),n-1):
            S=(20,)+others
            for q in range(1,n):
                if (n-q)%2==0:
                    continue
                P=S[:n-q+1]
                c=sum(S[len(P):])
                for d in range(c+1,min(c+gap(P)+2,sum(S[:q]),sum(S)-1)+1):
                    check_at(S,d,q,ct,H)
    assert [ct[v] for v in (1,0,-1)]==[1101,1617,3809]
    assert (ct['all'],ct['all']-ct['kept'])==(81804,70126)
    print("positions, above maximum:",sum(ct[v] for v in (1,0,-1)),ct['above'])
    print("wins draws losses:",ct[1],ct[0],ct[-1])
    print("remainders, index-screened, label-screened, discarded:",
          ct['all'],ct['raw'],ct['kept'],ct['all']-ct['kept'])
    for k in (0,1):
        counts=[H[k,v] for v in (1,0,-1)]
        assert sum(counts)==(1266,1014)[k]
        print("K",k,"total",sum(counts),"wins draws losses",*counts)


def boundary():
    ct=Counter()
    for D in range(1,11):
        L=2*D-1
        for i in range(0,D,2):
            for T in combinations(range(L+1,L+D),i):
                S=(L,)+T+(L+D,)
                for K in (0,1):
                    d=gap(S)-K
                    v=turns(S,d)
                    assert 0<=d<=L and v==pick(S,d)
                    if len(S)==2:
                        assert v==K
                    else:
                        for j,x in enumerate(S[:-1]):
                            k=j+(1 if j%2==0 else 2)
                            y=S[k]
                            U=tuple(u for u in S if u!=x and u!=y)
                            h=d+y-x
                            assert h-gap(U)==2*(S[k]-S[k-1])-K>0
                            assert h<=U[0] and pick(U,h)==-1
                            ct['forced']+=1
                        replies=[]
                        for y in S[:-1]:
                            h=d+y-S[-1]
                            U=tuple(u for u in S[:-1] if u!=y)
                            assert abs(h)<=U[0]
                            replies.append(pick(U,abs(h))*(1 if h>=0 else -1))
                            ct['ties']+=h==0
                            ct['same']+=h<0
                        assert min(replies)==v
                    if len(S)==4:
                        a,b=S[1]-L,S[2]-S[1]
                        assert v==(K if a>=b+K else -1)
                        ct['four']+=1
                    ct['all']+=1
    print("sharp-height boundary checks, forced replies, tied replies, continued replies:",
          ct['all'],ct['forced'],ct['ties'],ct['same'])
    print("four-counter formula:",ct['four'])


def examples():
    S=(25,27,28,31,33,34,35)
    P=S[:-1]
    U=P[:-1]+(35,)
    assert S[0]<37<=sum(S[:2]) and gap(P)+35-37==4
    assert pick(P,2)==turns(P,2)==-1
    assert pick(U,3)==turns(U,3)==pick(S,37)==turns(S,37)==0
    print("K 4: prefix loses, replacing 34 by 35 draws")
    for a,b,c,left,out,want in [
            (19,18,24,(20,21,22,23,25),0,[273,246]),
            (18,19,22,(20,21,23,24,25),-1,[272,245])]:
        history=[[1],[2],[3],[a],[4,5,6,7],[28],[9,10,11],[29],
                 [12,13],[30],[14,15],[31],[16,17],[32],[b,c],[33],
                 [26],[34],[27],[8],[35]]
        remaining=set(range(1,36))
        score=[0,0]
        for i,turn in enumerate(history):
            p=i%2
            assert score[p]<=score[1-p]
            for j,x in enumerate(turn):
                remaining.remove(x)
                score[p]+=x
                assert (score[p]>=score[1-p])==(j==len(turn)-1)
        assert tuple(sorted(remaining))==left and score==want
        assert score[0]-score[1]==27 and len(history)%2==1
        assert max(left)<27<=sum(left[:2]) and gap(left[:-1])==2
        assert pick(left,27)==turns(left,27)==out
        print("host 35",left,"scores",*score,"next B value",out)


if __name__=="__main__":
    scan()
    boundary()
    examples()
