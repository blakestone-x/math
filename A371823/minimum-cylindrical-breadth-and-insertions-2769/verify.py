"""Integer controls; Python 3.10+, no third-party dependencies."""
from itertools import permutations,combinations
from math import factorial

def direct(m,r):
    # Sequential assignments with p0 = 0, and short-lag masks only.
    cap=(1<<m)-1
    ok=[[sum(1<<y for y in range(m) if min(abs(x-y),m-abs(x-y))+d>=r)
          for x in range(m)] for d in range(1,r)]
    def extend(word,used):
        free=cap ^ used
        if not free:
            yield word
            return
        for i,x in enumerate(word[-1:1-r:-1]):
            free &= ok[i][x]
            if not free:
                return
        while free:
            bit=free & -free
            free -= bit
            yield from extend(word+(bit.bit_length()-1,),used|bit)
    return set(extend((0,),1))


def family(r):
    m=(r*r+1)//2
    for sign in (1,-1):
        if r%2:
            yield tuple((sign*r*i)%m for i in range(m))
        else:
            t=r//2
            for tail in permutations(range(1,t)):
                pi=(0,)+tail
                yield tuple(sign*(i+r*pi[i%t])%m for i in range(m))


def positions(word):
    out=[None]*len(word)
    for i,j in enumerate(word):
        out[j]=i
    assert None not in out
    return out


def distances(word,r,toric):
    p=positions(word)
    n=len(word)
    for v,x in enumerate(p):
        for h in range(1,r):
            if v+h>=n and not toric:
                break
            d=abs(x-p[(v+h)%n])
            assert min(d,n-d)+h>=r


def deletion_check(word,k,cylindrical=False):
    seen=set()
    n=len(word)
    for keep in combinations(range(n),n-k):
        vals=[word[i] for i in keep]
        ranks={z:i for i,z in enumerate(sorted(vals))}
        w=tuple(ranks[z] for z in vals)
        assert w not in seen
        seen.add(w)
        if cylindrical:
            assert all(abs(z-w[i-1])!=1 for i,z in enumerate(w))
    return len(seen)


def legal(word,r):
    # Gap is indexed by the value on its preceding side.
    n=len(word)
    p=positions(word)
    G=set()
    for j in range(1,r-1):
        # Directed step lengths 1 through r-1-j to either side forbid a gap.
        h=r-1-j
        for i in range(-h,h):
            G.add(word[(p[n-j]+i)%n])
    return set(word)-G


def histories(word,r,step,stats):
    t=r//2
    n=len(word)
    N=n-step
    p=positions(word)
    G=legal(word,r)
    expected={step,word[p[step]-1]}
    assert G>=expected
    stats[0]+=1
    if r==3:
        assert len(G)==3
        return
    if step<t-1:
        assert G==expected
        for z in G:
            j=p[z]+1
            histories(word[:j]+(n,)+word[j:],r,step+1,stats)
        return
    # Read the original circle in the orientation required at the first branch.
    old=[z for z in word if z<N]
    u=positions(old)
    label=lambda j:(step-j)%N
    d=t+r%2
    orient=1 if (u[label(t)]-u[step])%N==d else -1
    v=list(word[::orient])
    q=positions(v)
    assert (q[N]-q[0])%n in (1,n-1)
    after=(q[N]-q[0])%n==1
    if r%2:
        extra=after
    else:
        start=old[::orient]
        order=[(step-z)%N for z in start if (step-z)%N<t]
        b=order[(order.index(t-1)+1)%t]
        extra=after or b==0
    assert len(G)==2+int(extra)
    stats[1]+=1
    stats[2]+=int(extra)


def main():
    for r in range(3,11):
        n=(r*r+1)//2
        assert not direct(n-1,r)
        F=direct(n,r)
        assert F==set(family(r))
        print("exhaustive",r,"at",n,"fixed-origin",len(F),"below 0")
    a=b=0
    for r in range(3,14):
        t=r//2
        f=list(family(r))
        assert len(f)==len(set(f))==(2 if r%2 else 2*factorial(t-1))
        stats=[0,0,0]
        for p in f:
            n=len(p)
            word=tuple(positions(p))
            distances(word,r,True)
            histories(word,r,0,stats)
            # Inflate to more than twice the old length. Read blocks in reverse.
            for m in (n+1,n+t,2*n+3):
                w=[z for i in word for z in reversed(range(i,m,n))]
                distances(w,r,False)
            if r<=5:
                for i in range(n):
                    w=word[i:]+word[:i]
                    a+=deletion_check(w,r-2)
                    if r>=4:
                        b+=deletion_check(w,r-3,True)
        if t>=2:
            assert stats[1]==len(f)*(1<<(t-1))
            if r%2:
                assert 2*stats[2]==stats[1]
            else:
                assert 2*(t-1)*stats[2]==t*stats[1]
        print("growth",r,"nodes, t-th parents, extra",*stats)
    print("literal standardized deletions, ordinary",a,"cylindrical king",b)
    print("PASS")


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("run without -O")
    main()
