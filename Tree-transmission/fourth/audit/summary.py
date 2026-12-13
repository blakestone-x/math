"""Independent direct comparison of displaced leaves and the fork.

Run in a directory containing center.txt, with the manuscript's exact.txt
as the sole argument. The calculations need the Python standard library.
"""
from math import isqrt
from pathlib import Path
from sys import argv

def require(ok):
    if not ok:
        raise ValueError("audit failed")


def path(n):
    tri = [x*(x+1)//2 for x in range(n)]
    return [tri[x]+tri[n-1-x] for x in range(n)]


def tails(t):
    t = sorted(t)
    D = [0]
    for i in range(len(t)//2):
        D.append(D[-1] + t[-1-i] - t[i])
    return D


def leaves(n,sites):
    # Extend a path by adding one new leaf at each site, allowing repetition.
    d = path(n-len(sites))
    val = [a+sum(1+abs(j-i) for i in sites) for j,a in enumerate(d)]
    val.extend(d[i]+len(d)+sum(2+abs(i-j) for j in sites)-2 for i in sites)
    return tails(val)


def contrast(a,b):
    return [x-y for x,y in zip(a,b)]


def total(n,d):
    return 2*sum(d) - (d[-1] if n%2 == 0 else 0)


def by_order(n):
    m,e = divmod(n,2)
    p = tails(path(n))
    t = [contrast(p,leaves(n,[m-1-i])) for i in range(m-1)]
    gaps = [total(n,x) for x in t]
    F = n*n-9*n+22
    require(gaps[-1] == F)
    require(0 < gaps[0] < gaps[1] < min(gaps[2:]))
    require(min(gaps[3:-1]) > min(F,gaps[2]))
    require((gaps[2]>F)==(bool(e) and n<23))
    require((gaps[2]==F)==(n==23))
    stop = sum(x<=F for x in gaps[:-1])
    require(all(a<b for a,b in zip(gaps[:stop-1],gaps[1:stop])))
    require(max(gaps[:stop])<=F and min(gaps[stop:-1],default=F+1)>F)
    if n in (20,23):
        require(t[-2][-1]<t[2][-1])
    if n>=22+3*e:
        require(t[2][2:5] == [4+e,4+e,8+2*e])
        for row in t[3:-1]:
            require(all(a<=b for a,b in zip(t[2],row)))
        require(all(t[2][k]<=min(k*k//4*2,2*n-12) for k in range(5,m+1)))
        if e:
            four=contrast(p,leaves(n,[m-2,m-2]))
            require(four[2:5]==[4,7,12])
    if n>=17:
        double = contrast(p,leaves(n,[1,n-4]))
        require(all(x==2*n-12 for x in double[4:]))
    if n>=64:
        r=isqrt(n-1)+2
        require(all(a<b for a,b in zip(gaps[:r],gaps[1:r+1])))
        for row in t[r:-1]:
            for k in range(1,m+1):
                require(row[k]>=min(max(2*(k*k//4),(2*r-1)*(k//2)),2*n-16))
    if n==23:
        print("n=23, fourth value",total(n,p)-F,"fork and two-step gap",F)
    if n in (20,23):
        print("n",n,"last tail losses, T2 then penultimate",t[2][-1],t[-2][-1])


def compare():
    lines = Path(argv[1]).read_text().splitlines()
    for n in range(12,21):
        first = lines[n-12].split(" margin=")[0].split(" gaps ")[1]
        second = Path("center.txt").read_text().splitlines()[n-1].split(" gaps ")[1]
        require(first==second)
    print("Independent centroid census and exact gaps agree for n=12..20.")


if __name__ == "__main__":
    compare()
    for order in range(15,301):
        by_order(order)
    print("Direct path extension checks passed for n=15..300.")
