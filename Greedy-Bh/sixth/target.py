"""Independent admissibility proof for the sixth greedy term.
Reads digits.txt, needs only Python 3.10+ standard library. Run python3 target.py.
"""
from pathlib import Path
from sys import argv


def require(b):
    if not b:
        raise ArithmeticError("proof check failed")


def newton(vals):
    while vals:
        yield vals[0]
        vals = [b-a for a,b in zip(vals,vals[1:])]


def data(H,n,row):
    h = H + 30*n
    b = h+1
    u = h*b + 1
    v = b**3//2 if h%2 else b*(u+1)//2
    A,B,C,D = [(5,8,7,6),(5,7,7,9),(4,10,6,4),(7,5,9,3),(6,6,8,8),(6,6,8,6)][h%6]
    X = (2*h**4+A*h**3+B*h*h+C*h+D)//6
    basis = [1,b,u,v,X]
    Q,R,S,T,U = [x+n*y for x,y in zip(row[:5],row[5:],strict=True)]
    Y = sum(c*w for c,w in zip((U,T,S,R,Q),basis))
    return h,*basis,Y


def check(H,row):
    # Each polynomial here has degree at most 5. Store values at n=0,...,5.
    N = range(6)
    h,one,b,u,v,X,Y = zip(*(data(H,n,row) for n in N))
    # Strictly 2Y>hX excludes two or more copies. Y>X as h>=22.
    test = list(newton([2*Y[n]-h[n]*X[n] for n in N]))
    require(test[0]>0 and min(test)>=0)
    basis = [one,b,u,v,X]
    branches = 0
    # Each partial signed subsum is (constant,slope). Intersect admissible
    # parameter intervals using 1-h <= subset sum <= h.
    def extend(subs,lo,hi,c,s):
        more = []
        for a,d in subs:
            a,d = a+c,d+s
            more.append((a,d))
            for p,q in ((a-H,d-30),(1-H-a,-30-d)):
                # p+q*n <= 0
                if q>0:
                    cap = -p//q
                    hi = cap if hi is None else min(cap,hi)
                elif q<0:
                    lo = max(lo,-(p//q))
                elif p>0:
                    return None
                if hi is not None and lo>hi:
                    return None
        return subs+more,lo,hi

    def search(i,res,subs,lo,hi):
        nonlocal branches
        if i==0:
            c,s = res[0],res[1]-res[0]
            require(all(c+s*n==res[n] for n in N))
            require(extend(subs,lo,hi,c,s) is None)
            return
        # If g=A[i], w=A[i-1], remaining value res, then the next
        # coefficient d must satisfy res-hw <= d*g <= res+hw.
        g,w = basis[i],basis[i-1]
        denom = list(newton(g))
        num = list(newton(res))
        require(min(denom[:i+1])>0 and not any(denom[i+1:]+num[i+2:]))
        # In Newton basis the leading coefficient of n*g is (i+1)*denom[i].
        slope,rem = divmod(num[i+1],(i+1)*denom[i])
        require(rem==0)
        low,high = [list(newton([res[n]-slope*n*g[n]+side*h[n]*w[n] for n in N])) for side in (-1,1)]
        require(not any(low[i+1:]+high[i+1:]))
        # Since binom(n,j)>=0, each ratio is between the extreme coefficient ratios.
        a = min(-((-low[j])//denom[j]) for j in range(i+1))
        z = max(high[j]//denom[j] for j in range(i+1))
        for c in range(a,z+1):
            branches += 1
            args = extend(subs,lo,hi,c,slope)
            if args is not None:
                nextres = [res[n]-(c+slope*n)*g[n] for n in N]
                search(i-1,nextres,*args)
    search(4,Y,[(0,0)],0,None)
    print(f"H={H}: {branches} branches, no signed representation.")


if __name__=='__main__':
    rows = Path(__file__).with_name('digits.txt').read_text().splitlines()[1:]
    table = {H:row for H,*row in (list(map(int,line.split())) for line in rows)}
    require(set(table)==set(range(22,52)))
    for H in map(int,argv[1:]) if len(argv)>1 else table:
        check(H,table[H])
