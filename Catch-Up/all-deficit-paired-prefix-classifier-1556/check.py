"""Exact supplemental checks of all deficits; run Python 3 with assertions."""
from functools import lru_cache
from itertools import combinations,product
from collections import Counter


def gap(S):
    return sum(y-x for x,y in zip(S[::2],S[1::2]))


@lru_cache(None)
def literal(S,d):
    if not S:
        return -int(d>0)
    vals = []
    for i,x in enumerate(S):
        v = literal(S[:i]+S[i+1:],abs(x-d))
        vals.append(v if x<d else -v)
    return max(vals)


@lru_cache(None)
def shape(S,d):
    # Normalized offsets from the minimum for even sets, always d<=min.
    D = S[-1]
    if d>gap(S):
        return -1
    if len(S)==2:
        return int(d<D)
    scores = []
    for x in S:
        row = []
        for y in S:
            if x==y:
                continue
            B = tuple(t for t in S if t not in (x,y))
            h = d+y-x
            v = shape(tuple(t-B[0] for t in B),abs(h))
            row.append(v if h>=0 else -v)
        scores.append(min(row))
    return max(scores)


def cutoff(P):
    if any(P[i+1]!=P[i]+1 for i in range(0,len(P),2)):
        return None
    a,b = 0,1
    for i in range(2,len(P),2):
        a,b = b,(b+1 if P[i]-P[i-2]<=b+1 else a)
    return a,b


def solve(S,d):
    # Input is sorted. The branch called 'subset' is not a linear scan.
    n = len(S)
    total = sum(S)
    if d>=total:
        return (-int(d>total),'end')
    if d==0:
        if n%2:
            return (1,'odd tie')
        if cutoff(S) is not None:
            return (int((n//2)%2),'paired tie')
        return (shape(tuple(x-S[0] for x in S),0),'shape tie')
    b = 0
    for q,x in enumerate(S,1):
        b += x
        if b>=d:
            break
    if (n-q)%2==0:
        return (1,'odd prefix child')
    r = (n-q+1)//2
    P = S[:2*r]
    E = total-sum(P)-d
    if E>gap(P):
        return (1,'swap down' if E>S[0] else 'large excess')
    f = cutoff(P)
    if f is not None:
        p,g = f
        if E<0:
            if (E+r)%2 or -E>g:
                return (-1,'negative loss')
            return (0,'negative draw')
        if (E+r)%2:
            return (1,'odd replacement' if E==0 else 'odd positive')
        if E>g:
            return (1,'above cutoff')
        if E==g and g==p+1 and S[-1]-P[-1]>g:
            return (1,'even replacement')
        return (0,'other draw')
    v = -1
    for B in combinations(S,2*r):
        h = total-sum(B)-d
        assert abs(h)<=B[0]
        child = shape(tuple(z-B[0] for z in B),abs(h))
        v = max(v,child if h<0 else -child)
    return (v,'subset')


def scan():
    ct = Counter()
    bands = Counter()
    tree = 0
    near = 0
    for D in range(0,10):
        L = max(1,2*D-1)
        for mask in range(1<<max(D-1,0)):
            S = (L,)+tuple(L+j for j in range(1,D) if mask>>(j-1)&1)
            if D:
                S += (L+D,)
            T = tuple(x+7 for x in S)
            for d in range(sum(S)+2):
                v,kind = solve(S,d)
                assert v==literal(S,d), (S,d,kind,v,literal(S,d))
                ct[kind] += 1
                near += d>S[-1]
                if d==0 or d>=sum(S):
                    continue
                q = next(i for i in range(1,len(S)+1) if sum(S[:i])>=d)
                assert v==literal(T,d+7*(q-1))
                tree += 1
            for q in range(1,len(S)):
                k = len(S)-q
                lo = sum(S[-q:])-L+int(k==1)
                hi = sum(S[:q])-(gap(S[q:])+1 if k%2==0 else 0)
                for d in range(lo,hi+1):
                    for J in combinations(S,q):
                        B = tuple(x for x in S if x not in J)
                        e = sum(J)-d
                        assert 0<=e<min(J)
                        assert literal(B,e)==(1 if k%2 else -1)
                    bands['loss' if k%2 else 'win'] += 1
        literal.cache_clear()
    for k in sorted(ct):
        print(k,ct[k])
    print('all deficits, above maximum, translated:',sum(ct.values()),near,tree)
    print('choice-uniform band wins, losses:',bands['win'],bands['loss'])


def examples():
    S = (11,12,13,14,15,17)
    assert solve(S,30)==(1,'even replacement') and literal(S,30)==1
    assert literal((11,12,13,14),2)==0
    assert literal((11,12,13),16)==-1
    print('rising example: largest two draw, 14+15+17 wins')
    N,d = 195,151
    assert N*(N+1)//2%2==0
    for S in ((100,101,105,107),(100,101,104,105,107)):
        assert N<=2*S[0]-3 and max(S)<d<=N and (sum(S)+d)%2==0
        v = literal(S,d)
        for J in combinations(S,2):
            B = tuple(x for x in S if x not in J)
            assert -literal(B,sum(J)-d)==v
        print('host',N,'S',S,'d',d,'mover value',v)
    vals = Counter()
    for n in range(2,7):
        for tail in combinations(range(21,30),n-1):
            S = (20,)+tail
            D = S[-1]-S[0]
            for q in range(1,n):
                lo = sum(S[-q:])-S[0]+1
                hi = sum(S[:q])-D-1
                for d in range(lo,hi+1):
                    v = literal(S,d)
                    assert v==(1 if (n-q)%2==0 else -1)
                    vals[v] += 1
    print('uniform narrower band wins, losses:',vals[1],vals[-1])


def translation():
    count = 0
    for n in range(1,8):
        for tail in combinations(range(1,9),n-1):
            X = (0,)+tail
            largest = {}
            for signs in product((-1,0,1),repeat=n):
                c = sum(signs)
                z = sum(s*x for s,x in zip(signs,X))
                largest[c] = max(largest.get(c,z),z)
            def H(c):
                return sum(X[n-(n+c)//2:])-sum(X[:(n-c)//2])
            assert all(H(c)==v for c,v in largest.items())
            for a in range(n+1):
                for b in range(-6,7):
                    bound = H(a-1)-b
                    if a<n:
                        bound = max(bound,H(-a-1)+b)
                    # Positive bases only. Check both sides of the threshold.
                    for L in {max(1,bound),max(1,bound+1)}:
                        stable = all((c-a)*L+v-b<0 for c,v in largest.items() if c<a)
                        stable &= all((c-a)*L-largest[-c]-b>0 for c in largest if c>a)
                        assert stable==(L>bound)
                        count += 1
    print('whole-partition sign threshold checks:',count)


if __name__=='__main__':
    scan()
    examples()
    translation()
