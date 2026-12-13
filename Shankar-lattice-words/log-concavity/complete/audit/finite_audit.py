"""Alternative exact review of prefix packing and the two Newton certificates.
Run in the directory containing the reproduced full.txt and top.txt files.
"""
from math import comb
from collections import Counter
from functools import lru_cache


def rows(name):
    table = {}
    for line in open(name):
        key, *values = line.split()
        k = int(key)
        table[k] = {3*k//2-i: int(x,16) for i,x in enumerate(values)}
    return table


def prefix_test(maximum, table):
    # Keep the paired letters of each color as bit masks.
    seen = set()
    words = Counter()

    def walk(abc, last, blocked, mask, cut, j):
        key = abc,mask,cut
        assert key not in seen
        seen.add(key)
        a,b,c = abc
        if a == b == c and a > 0:
            words[a,j] += 1
        for val,allowed in enumerate([a<maximum and not blocked,b<a,c<b]):
            if not allowed:
                continue
            hit = last>val
            new = list(mask)
            nxt = list(abc)
            if hit:
                new[last] |= 1<<(abc[last]-1)
                new[val] |= 1<<abc[val]
            nxt[val] += 1
            walk(tuple(nxt),val,blocked or (val==1 and c>0),
                 tuple(new),b if val==0 else cut,j+hit)
    walk((0,0,0),-1,False,(0,0,0),0,0)
    for k in range(1,maximum+1):
        for j,w in table[k].items():
            assert words[k,j] == w
    print(len(seen),'distinct prefix encodings, direct word counts match through',maximum)


def crossed_lists(k, x):
    # Count list pairs directly by sizes and by the number of terminal-free marks.
    pairs = Counter()
    short = (1<<(x-1))-1
    masks = [(1<<i)-1 for i in range(1,x)]
    for p in range(1<<x):
        for q in range(1<<(k-1)):
            if all((p&b).bit_count()>=(q&b).bit_count() for b in masks):
                pairs[p.bit_count(),q.bit_count(),(p&short).bit_count()] += 1
    return pairs


def surplus_test(table):
    cases = 0
    for k in range(1,10):
        excess = Counter()
        accepted = Counter()
        pairs = {x:crossed_lists(k,x) for x in range(1,k)}
        for x in range(1,k):
            for (a,b,m),left in pairs[x].items():
                for (c,f,_),right in pairs[k-x].items():
                    if a+f != b+c:
                        continue
                    if m>=b:
                        excess[a+f,m-b]+=left*right
                    else:
                        accepted[a+f]+=left*right
        for j in range(3*k//2+1):
            binary = comb(k,j)*comb(k,j+1)//k
            excess[j,0]+=binary
            assert accepted[j]+binary==table[k][j]
            def H(r):
                return 0 if j<r else comb(k,j+r+1)*comb(2*k-1,j-r)
            for r in range(j+1):
                assert excess[j,r]==H(r)-2*H(r+1)+H(r+2)
                cases+=1
    print(cases,'fixed-surplus second differences, all four-list counts through 9')


@lru_cache(None)
def pascal(k):
    coefs=[1]
    for i in range(k):
        coefs.append(coefs[-1]*(k-i)//(i+1))
    return coefs


def differences(values):
    while values:
        yield values[0]
        values=[b-a for a,b in zip(values, values[1:])]


def interpolate(values, degree, step, first, stop):
    # Backwards from the last available degree+1 values; evaluate directly.
    offset = len(values)-degree-1
    assert offset>=0
    coeffs=list(differences(values[offset:]))
    res={}
    for i in range(len(values), (stop-first)//step+1):
        n=i-offset
        res[first+step*i]=sum(a*b for a,b in zip(coeffs,pascal(n)))
    for i,v in enumerate(values):
        res[first+step*i]=v
    # Check the same interpolant at every required data point.
    assert not any(list(differences(values))[degree+1:])
    return res


def check_family(columns, j, k_range, spacing):
    lo,mid,hi=columns[j-spacing],columns[j],columns[j+spacing]
    vals=[mid[k]**2-lo[k]*hi[k] for k in k_range]
    delta=list(differences(vals))
    assert all(c>0 for c in delta)
    return len(delta)


def main():
    allrows=rows('full.txt')
    top=rows('top.txt')
    assert len(allrows)==285 and len(top)==586
    prefix_test(6,allrows)
    surplus_test(allrows)
    for K,R,B in [(285,855,896),(586,204,960)]:
        bits=((K+1)*comb(3*K,min(3*K//2,R+1))).bit_length()
        assert bits<B
        print('Row ceiling',K,'requires at most',bits,'bits, allocated',B)
    cnt=0
    for k in range(1,286):
        row=allrows[k]
        assert all(row[j]==a for j,a in top[k].items())
        assert row[0]==1 and row[3*k//2]==0
        for j in range(1,3*k//2-1):
            assert row[j]**2>row[j-1]*row[j+1]
            cnt+=1
    print(cnt,'interior inequalities in complete rows')
    lo={j:interpolate([allrows[k].get(j,0) for k in range(1,286)],2*j+1,1,1,688)
        for j in range(102)}
    ct=sum(check_family(lo,j,range(286,286+4*j+3),1) for j in range(1,101))
    print(ct,'positive lower Newton coefficients')
    hi={}
    for r in range(195):
        vals=[top[k][(3*k-2-r)//2] for k in range(r+4,587,2)]
        assert len(vals)>=r+1
        hi[r]=interpolate(vals,r,2,r+4,1056)
    ct=sum(check_family(hi,r,range(286+r%2,286+r%2+4*r+2,2),2) for r in range(2,193))
    print(ct,'positive upper Newton coefficients')
    assert 97*333 > 75*430
    print('Complement: 97*333 - 75*430 =',97*333-75*430)


if __name__ == '__main__':
    assert __debug__
    main()
