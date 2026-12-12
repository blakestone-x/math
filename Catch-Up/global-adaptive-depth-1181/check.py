"""Exact minimum adaptive depth and independent test of the constructive strategy."""
from functools import lru_cache

def residue(A,p,q):
    return tuple(x for i,x in enumerate(A) if i not in (p,q))

def fixed(A,L):
    if not A:return L>=0
    D=sum(y-x for x,y in zip(A[::2],A[1::2]))
    return D<=L<=A[1]-D

def run(k):
    fail=k+1
    @lru_cache(None)
    def cost(A,L):
        if fixed(A,L):return 0
        if not A or L<0 or A[0]<L:return fail
        # Always choosing the largest forces at least the minimum total pair gap.
        if L<sum(y-x for x,y in zip(A[::2],A[1::2])):return fail
        worst=0
        for p,u in enumerate(A):
            best=fail
            for q,v in enumerate(A):
                if q==p or L-u+v<0:continue
                best=min(best,1+cost(residue(A,p,q),L-u+v))
                if best<=worst or best==1: break
            if best==fail:return fail
            worst=max(worst,best)
        return worst

    @lru_cache(None)
    def prescribed(A,L,limit):
        if fixed(A,L):return True
        if not A or L<0 or A[0]<L or limit<=0:return False
        D=sum(y-x for x,y in zip(A[::2],A[1::2]))
        G=(L+D-A[1]+1)//2
        for p,u in enumerate(A):
            q=p-2*G if p>=2*G else int(p==0)
            left=0 if p>=2*G else limit-1
            if not prescribed(residue(A,p,q),L-u+A[q],left):return False
        return True

    total=zone=outside=peak=0
    for x in range(k,2*k+4):
        A=tuple(range(x,x+2*k))
        for L in range(k,x+1):
            total+=1
            d=cost(A,L)
            s=L-k
            if x>=2*k-1+s%2:
                zone+=1
                pred=max(0,(2*k+s-x)//2)
                assert pred==d and prescribed(A,L,d)
                peak=max(d,peak)
            else:
                outside+=1
                assert d==fail
    print('k',k,'triples',total,'proved zone',zone,'outside (infeasible)',outside,'max depth',peak,flush=True)
    cost.cache_clear()
    prescribed.cache_clear()
    return total,zone,outside

assert __debug__
rows=[run(k) for k in range(1,9)]
print('PASS: total, zone, outside:',tuple(map(sum,zip(*rows))))

# Test the adverse pivot construction, including every attempted legal response.
def red(S,u):
    return sum(max(0,min(u,b)-a) for a,b in zip(S[::2],S[1::2]))

def budgets(S,F):
    D=red(S,S[-1])
    return D,(F+D-S[1]+1)//2,(F-D)//2

@lru_cache(None)
def adversary(S,F,v):
    D,G,R=budgets(S,F)
    assert D<=F<=S[0] and v in S and v>S[1]
    assert red(S,v)<=G and v-S[0]-red(S,v)>R
    for u in S:
        if u==v:continue
        T=tuple(i for i in S if i!=v and i!=u)
        f=F+u-v
        d,g,r=budgets(T,f)
        if not d<=f<=T[0]:continue
        assert T[:2]==S[:2]
        assert red(T,u)<=g and u-T[0]-red(T,u)>r
        assert u<T[-1]
        i=sum(c<u for c in T)
        nxt=T[i-1] if i%2 else T[i]
        adversary(T,f,nxt)
for k in range(1,9):
    for x in range(k,2*k+4):
        for L in range(k,x+1):
            if x<2*k-1+(L-k)%2:
                S=tuple(range(x,x+2*k))
                adversary(S,L,S[2*((L-k)//2+1)])
print('PASS: adverse pivot positions tested:',adversary.cache_info().currsize)
