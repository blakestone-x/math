"""Independent exact checks of the two encodings, Python 3.9+."""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb


def direct(k):
    """Count from the letters, tracking the last one and the first 32."""
    @lru_cache(None)
    def visit(a,b,c,last,blocked):
        if c==k:
            return {(-1,0): 1}
        out=Counter()
        for d,ok in enumerate((a<k and not blocked, b<a, c<b),1):
            if not ok:
                continue
            child=visit(a+(d==1),b+(d==2),c+(d==3),d,blocked or (c>0 and d==2))
            for (cut,j),n in child.items():
                if d==1 and cut==-1:
                    cut=b
                out[cut,j+(last>d)]+=n
        return out
    answer=visit(0,0,0,0,False)
    visit.cache_clear()
    return answer


def slot_counts(k,x):
    """Number of selected U slots by a walk between the two walls."""
    y=k-x
    if x:
        L='UD'*(x-1)
        C='D'*y
        R='D'+'UD'*(y-1)
        W=L+C+'U'*(x+1)+R
    else:
        W='UD'*(k-1)
    state={(0,0): 1}
    for i,step in enumerate(W,1):
        next_state=defaultdict(int)
        for (height,j),count in state.items():
            for take in (0,1):
                up=take*(step=='U')
                h=height+2*up-take
                if (not x or i<=len(L) or i>=len(W)-len(R)) and h<0:
                    continue
                if x and i==len(L)+len(C) and h>=0:
                    continue
                if abs(h)<=len(W)-i:
                    next_state[h,j+up]+=count
        state=next_state
    return [state.get((0,j),0) for j in range(len(W)+1)]


def verify(N=20):
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    total=0
    for k in range(1,N+1):
        words=direct(k)
        paths=Counter()
        for x in range(k):
            row=slot_counts(k,x)
            D=k+min(x,k-x)-1
            assert [j for j,v in enumerate(row) if v]==list(range(int(x>0),D+1))
            if x:
                assert row[D]==comb(k,2*min(x,k-x))
            for j in range(1,D):
                assert j*(D-j)*row[j]**2>=(j+1)*(D-j+1)*row[j-1]*row[j+1]
            for j,w in enumerate(row):
                if w:
                    paths[x,j]=w
            total+=1
        assert words==paths
    print(f'All {total} cut polynomials for 1 <= k <= {N} agree with the word recursion.')
    print('Supports, highest terms and normalized inequalities verified.')
    a,b=slot_counts(8,1),slot_counts(8,2)
    left=a[7]*b[9]
    right=a[8]*b[8]
    assert left==45080 and right==42924
    print(f'Adjacent-cut inequality fails at k=8, j=8: {left} > {right}.')


if __name__=='__main__':
    verify()
