from math import gcd, isqrt
from itertools import permutations


def prime(p):
    return p >= 2 and all(p % j for j in range(2,isqrt(p)+1))


def root_order(w,n,p):
    return pow(w,n,p) == 1 and len({pow(w,i,p) for i in range(n)}) == n


def split_square():
    N = 5*7*11*13
    units = [k for k in range(N) if gcd(k,N) == 1]
    live = {c:set(range(N//2+1)) for c in range(1,N) if N%c == 0}
    def size():
        return sum(map(len,live.values()))
    print("trace cutoff", N, len(live), size())
    for p,w in [(350351,317906)]:
        assert p > N and prime(p) and root_order(w,N,p)
        tr = [(pow(w,i,p)+pow(w,-i,p))%p for i in range(N)]
        squares = {i*i%p for i in range(p)}
        for j,I in live.items():
            scans = [(k,4-4*tr[j*k%N]) for k in units]
            live[j] = {i for i in I if all(
                (tr[i*k%N]**2+C)%p in squares for k,C in scans)}
        print("prime",p,"root",w,"remaining",size(),
              "off-diagonal", [(i,j) for j,I in live.items() for i in sorted(I) if i!=j])
    assert all(I == {j} for j,I in live.items())


def determinant(M):
    n = len(M)
    ans = 0
    for s in permutations(range(n)):
        inv = sum(k > l for i,k in enumerate(s) for l in s[i+1:])
        val = (-1)**inv
        for i,k in enumerate(s):
            val *= M[i][k]
        ans += val
    return ans


def coefficients(kind,t):
    # Ascending powers in u; variable t is x for A and B.
    if kind == "A":
        return [t**3 + 3*t**2 + 2*t - 2, t**2 + t - 1]
    if kind == "B":
        return [-2*t**5 - 9*t**4 - 6*t**3 + 10*t**2 - 1,
                t**5 + 3*t**4 - 2*t**2, t**4 + 2*t**3 - 2*t**2]
    assert kind == "C"
    f = t*(t+2)
    return [1-f,-f,f]


def eliminant(kind,t):
    f = coefficients(kind,t)
    y = t*t-2 if kind == "C" else t*t+2*t-2
    g = coefficients(kind,y)
    if len(g) == 2:
        a,b = g
        g = [a-2*b, 0, b]
    else:
        a,b,c = g
        g = [a-2*b+4*c,0,b-4*c,0,c]
    d,e = len(f)-1,len(g)-1
    rows = [[0]*j + f + [0]*(e-1-j) for j in range(e)]
    rows += [[0]*j + g + [0]*(d-1-j) for j in range(d)]
    return determinant(rows)


def witness(kind,n):
    for k in range(1,500):
        p = 1+2*k*n
        if not prime(p):
            continue
        for b in range(2,100):
            w = pow(b,2*k,p)
            if not root_order(w,n,p):
                continue
            t = w + pow(w,-1,p) - int(kind!="C")
            if eliminant(kind,t%p) % p:
                return (p,w)
            break
    return None


def gates():
    phis = list(range(6401))
    for p in range(2,6401):
        if phis[p] == p:
            for n in range(p,6401,p):
                phis[n] -= phis[n]//p
    for kind,d,excepted in [('A',12,set()),('B',40,{5}),('C',16,{9})]:
        val = eliminant(kind,2)
        assert val
        eligible = [n for n in range(5,(2*d)**2+1,2)
                    if phis[n] <= 2*d and (kind == "C" or n%3)]
        hits = {}
        for n in eligible:
            if n not in excepted:
                hits[n] = witness(kind,n)
                assert hits[n] is not None, (kind,n)
        assert set(eligible)-hits.keys() == excepted
        print(kind,"R(2)",val,"eligible",len(eligible),"excluded",len(hits),
              "exceptions",sorted(excepted))
        print("n:p:w"," ".join(f"{n}:{p}:{w}" for n,(p,w) in hits.items()))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    split_square()
    gates()
