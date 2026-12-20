"""Independent finite checks of processes.md. Python 3.10+ standard library."""
from functools import lru_cache
from itertools import product


def subsets(m):
    original=m
    while m:
        yield m
        m=(m-1)&original


def positions(m):
    for i in range(m.bit_length()):
        if m & (1<<i): yield i


def rank(rows,mask):
    basis={}
    for r in rows:
        v=r & mask
        while v:
            j=v.bit_length()
            if j in basis: v ^= basis[j]
            else:
                basis[j]=v
                break
    return len(basis)


def ranked(rows,levels):
    ahead=(1<<len(rows))-1
    all_rows=[]; k=0
    for j in range(max(levels)+1):
        old=rank(all_rows,ahead)
        new=[v for v,t in enumerate(levels) if t==j]
        all_rows.extend(rows[v] for v in new)
        k+=rank(all_rows,ahead)-old
        for v in new: ahead^=1<<v
    return k


def direct(rows):
    """Search over all adaptive batch choices and all potentially useful guesses."""
    n=len(rows)
    xy=[sum((((x & v).bit_count() % 2)<<i) for i,v in enumerate(rows)) for x in range(1<<n)]
    @lru_cache(None)
    def best(m,available,r):
        if not m: return len(available)
        if not r: return 0
        score=0
        for call in ([m] if r==1 else subsets(m)):
            groups={}
            for x in available:
                guess=xy[x]&call
                groups.setdefault(guess,{}).setdefault(x&call,[]).append(x)
            for returns in groups.values():
                score=max(score,sum(best(m^call,tuple(t),r-1) for t in returns.values()))
        return score
    return [best((1<<n)-1,tuple(range(1<<n)),r) for r in range(1,n+1)]


def status(rows):
    n=len(rows)
    for i,v in enumerate(rows):
        for j in positions(v):
            if rows[j] & ~v: return False
    return True


def check_full(rows):
    n=len(rows)
    used=0
    for v in rows: used|=v
    heights=[0]
    for m in range(1,1<<n):
        i=m.bit_length()-1
        h=m^(1<<i)
        heights.append(max(heights[h],1+heights[rows[i]&h]))
    for r in range(1,n+1):
        keep=max([0]+[T.bit_count() for T in subsets(used) if heights[T]<r])
        opt=n
        for t in product(range(r),repeat=n):
            bad=0
            for i,mask in enumerate(rows):
                for z in positions(mask):
                    if t[z]>=t[i]: bad|=1<<z
            opt=min(opt,bad.bit_count())
            if opt==0: break
        assert opt==used.bit_count()-keep
    return n


def run():
    tested=full=0
    for n in range(1,6):
        for rows in product(*(range(1<<i) for i in range(n))):
            if n<=4:
                exact=direct(rows)
                for r,success in enumerate(exact,1):
                    k=min(ranked(rows,t) for t in product(range(r),repeat=n))
                    assert success==(1<<(n-k)),(rows,r,success,k)
                    tested+=1
            if status(rows):
                full+=check_full(rows)
    chains=0
    for n in range(1,7):
        rows=tuple((1<<i)-1 for i in range(n))
        for r in range(1,n+1):
            target=(n-1)//r
            cyc=tuple(i%r for i in range(n))
            assert ranked(rows,cyc)==target
            assert all(ranked(rows,t)>=target for t in product(range(r),repeat=n))
            chains+=1
    print(f"Adaptive optimum versus rank-completion formula, {tested} cases passed")
    print(f"All-predecessor record exponent versus union of antichains, {full} cases passed")
    print(f"Chain prefix exponents against exhaustive schedules, {chains} cases passed")


if __name__=="__main__": run()
