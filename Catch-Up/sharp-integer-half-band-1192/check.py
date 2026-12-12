"""Exact pricing checks and independent minimax; standard library only."""
from functools import lru_cache


def safe(N,r):
    return 2*r>=N+5


def budget():
    cases = [0,0,0]
    for N in range(5,1601):
        first = (N+6)//2
        assert not safe(N,first-1) and safe(N,first)
        for x in {first-1, (first-1+N)//2, N-1}:
            b, a = N-x, 2*x-N
            B, A = b+1,a-3
            assert x>=4 and A>=0
            assert x-2>b
            if b>=3:
                assert x>=6
                if x>=7: assert x-3>1
            for s in range(1,b+1):
                t,S = x+s,s+1
                J = min(2*t-N-1,(t-1)//2)
                assert J == min(A+2*S,(A+B+S)//2)
                assert S<=J<t-J and t-S<x and t-J>N-t
                h = J-S+1
                price = (S+J)*h//2
                I = max(0,(3*(S-3)+7)//8)
                assert not I or 8*(I-1)+9<3*S
                if 2*(A+2*S)<=A+B+S:
                    assert 3*price > 4*S*S-3*S-1
                    cases[0]+=1
                elif 2*S<=B:
                    assert price > (S-1-I)*(B-S)-1
                    cases[1]+=1
                else:
                    assert price > h*(B-1-I-h)
                    cases[2]+=1
    print("price checks [short, middle, high]:", cases)
    print("first covered r:",[(N,(N+6)//2) for N in (20,50,100,1000,10**9)])


@lru_cache(None)
def value(mask,d):
    # One pick at a time; tied or overtaking picks switch the mover.
    if not mask:
        return -int(d>0)
    best = -1
    choices = mask
    while choices:
        bit = choices & -choices
        choices -= bit
        j = bit.bit_length()
        v = value(mask^bit,d-j) if d>j else -value(mask^bit,j-d)
        if v==1:
            return v
        best = max(best,v)
    return best


def games():
    strip, interval = 0,0
    results = [0,0,0]
    for N in range(1,15):
        all_bits = (1<<N)-1
        for x in range(1,N+1):
            if 3*x < 2*N+3:
                continue
            required = (1<<x) - (1<<(N-x))
            optional = all_bits^required
            subset = optional
            while True:
                assert value(required | subset,x)>=0
                strip += 1
                if not subset:
                    break
                subset = (subset-1)&optional
    for N in range(2,18):
        for r in range(2,N+1):
            if not safe(N,r):
                continue
            mask = (1<<N)-2-(1<<(r-1))
            v = value(mask,r-1)
            results[v+1]+=1
            assert v>=0
            interval += 1
    print("strip-support tests through N=14:",strip)
    print("interval tests through N=17:",interval,"[loss, draw, win]:",results)
    print("minimax states:",value.cache_info().currsize)


if __name__=="__main__":
    budget()
    games()
    assert value((1<<6)-2-(1<<4),4)==-1
    assert value(sum(1<<(x-1) for x in (3,4,5,8)),7)==1
    print("PASS: sharpness N=6, r=5 and terminal exception checked")
