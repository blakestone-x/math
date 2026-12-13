"""Check the finite diameter-n-3 placements, ranks and proof constants."""
from math import isqrt
from pathlib import Path


def path(n):
    return [i*(i+1)//2+(n-i-1)*(n-i)//2 for i in range(n)]


def score(t):
    return sum((2*i+1-len(t))*x for i,x in enumerate(sorted(t)))


def unit(n,i):
    v = [t+abs(j-i)+1 for j,t in enumerate(path(n-1))]
    return v+[v[i]+n-2]


def twins(n,i,j):
    v = [t+abs(k-i)+abs(k-j)+2 for k,t in enumerate(path(n-2))]
    return v+[v[i]+n-2,v[j]+n-2]


def length_two(n,i):
    v = [t+2*abs(k-i)+3 for k,t in enumerate(path(n-2))]
    return v+[v[i]+n-4,v[i]+2*n-6]


def central(n):
    a = (n-3)//2
    return twins(n,a,a)


def table(n):
    # n=15,16 base values and slopes under n -> n+2.
    def linear(t):
        v,x,y = t[:-2],t[-2],t[-1]
        return score(v)+2*sum(v)-len(v)*(x+y)+abs(x-y)

    r = (n-3)//2
    s = 1-n%2
    for i in range(r-2,r+1):
        for j in range(i,n-2-i):
            a,b = n-3-2*i,n-3-2*j  # twice the offsets
            if a==b==s:
                continue
            D = (a*a+b*b-2*s)//4
            delta = D+abs(a-b)
            z = (a+b)//2-s
            h = D+delta-z
            val = linear(central(n))-linear(twins(n,i,j))
            assert val>0 and h>0 and delta+abs(z)<=2*h
            nxt = linear(central(n+2))-linear(twins(n+2,i+1,j+1))
            assert nxt-val==2*h
            print(f"base n={n} offsets2={a},{b} base_gap={val} slope={h} error_factor={delta+abs(z)}")


def candidates(n):
    for i in range(1,(n-3)//2+1):
        for j in range(i,n-2-i):
            yield score(twins(n,i,j)),(i,j)
        if i>=2:
            yield score(length_two(n,i)),(2,i,n-3-i)


def rank(n,best):
    p = score(path(n))
    ts = [score(unit(n,i)) for i in range(n//2-1,0,-1)]
    ahead = {p}|{x for x in ts if x>best}
    if n>=21:
        r = isqrt(n-1)+2
        assert ts[-1]>best and ts[r]<best
        assert all(ts[j]>ts[j+1] for j in range(r))
        assert all(x<best for x in ts[r:-1])
        j = sum(x>best for x in ts[:r])
        assert len(ahead)+1 == 3+j-int(ts[-1] in ts[:j])
    return len(ahead)+1,[i for i,x in enumerate(ts) if x==best]


def tail_check(n):
    p = sorted(path(n))
    v = central(n)
    o = sorted(v[:-2])
    for k in range(1,n//2+1):
        d = sum(p[-k:])-sum(p[:k])-sum(o[-k:])
        u = k//2
        want = 2*u*(u+1) if k%2==0 else 2*u*(u+2)+n%2
        assert d+sum(o[:k])==want
        if k>=2:
            cap = 2*n-3 if n%2 else 2*n-2-2*(k%2)
            assert d+sum(o[:k-2])+sum(v[-2:])==cap


def main():
    for n in (15,16):
        table(n)
    rows = [list(map(int,row.split())) for row in
            Path(__file__).with_name("diameter.txt").read_text().splitlines()]
    assert len(rows)==105
    total = 0
    for n in range(5,112):
        scores = list(candidates(n))
        total += len(scores)
        best = max(x for x,_ in scores)
        winners = [obj for x,obj in scores if x==best]
        if n>=21:
            assert winners==[((n-3)//2,)*2]
        r,ties = rank(n,best)
        margin = None
        if n>=7:
            order,*ls = rows[n-7]
            assert n==order and len(ls)==n//2
            margin = 2*sum(ls)-(n%2==0)*ls[-1]-score(path(n))+best
            assert margin>0
        print(f"n={n} best={best} rank={r} winners={winners} unit_ties={ties} margin={margin}")
    print(f"{total} placements at orders 5 through 111.")
    for n in range(21,442):
        tail_check(n)
        if n>=112:
            r,ties = rank(n,score(central(n)))
            if ties:
                print(f"n={n} rank={r} unit_ties={ties}")
    print("Central tail formulas and rank cutoffs checked at every order 21 through 441.")


if __name__=="__main__":
    main()
