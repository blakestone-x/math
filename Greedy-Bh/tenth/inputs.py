"""Assemble the exact one-copy batches from the prior term certificates."""
from functools import cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
NINE = HERE.parent/'ninth'
sys.path.insert(0, str(NINE/'finite'))
from orders import earlier, ninth
from ninth import LABEL, E, START, denom, slope, rays, dot, basis, digits, require

PREFIX = [tuple(map(int,line.split())) for line in (NINE/'terms.txt').read_text().splitlines()]
require(len(PREFIX) == 112 and START == 23324)
DIRECT = sorted(set(range(4,513)) | {517,539,587,589,607,659,727,799})
GROUPS = (513,800,1500,5000)
MODELS = (0,1,2,3,13)


@cache
def order(h):
    if h <= 112:
        H,*w = PREFIX[h-1]
        require(h == H and w[-1] == ninth(h))
    else:
        w = [*earlier(h),ninth(h)]
    require(len(w) == 9 and w[0] == 1 and all(a < b <= h*a+1 for a,b in zip(w,w[1:])))
    return tuple(w)


@cache
def increment(j):
    D = denom(j)
    return tuple(tuple(x*D for x in col) for col in slope(j))+(E[j],)


def formula(h):
    return tuple(v+(0,) for v in basis(h))+(digits(h)+(-1,),)


def columns(h):
    w = order(h)
    j = LABEL[h%600]
    L = 600*denom(j)
    B = []
    for i,col in enumerate(formula(h)):
        if dot(col,w):
            # An exceptional old term. Center the lower residual at
            # the predicted next coefficient, ending at unit weight.
            require(h < START)
            r,z = w[i+1],[]
            for k in reversed(range(i+1)):
                c = 0 if k == 0 else increment(j)[i][k-1]*h
                q = (2*(r*L-c*w[k-1])+L*w[k])//(2*L*w[k])
                z.append(q)
                r -= q*w[k]
            col = tuple(reversed(z))+(-1,)+(0,)*(7-i)
        require(dot(col,w) == 0 and col[i+1:] == (-1,)+(0,)*(7-i))
        B.append(col[:8])
    return tuple(B)


def batches():
    direct = set(DIRECT)
    require(set(LABEL) == set(MODELS))
    ids = {key:[] for key in [(s,j) for s in GROUPS for j in MODELS]}
    for h in range(4,START):
        if h not in direct:
            s = max(t for t in GROUPS if t <= h)
            ids[s,LABEL[h%600]].append(h)
    require(len(DIRECT)+sum(map(len,ids.values())) == START-4)
    count = 0
    for (start,j),hs in ids.items():
        L = 600*denom(j)
        A = increment(j)
        roots = []
        if start == GROUPS[-1]:
            rs = rays(j)
            require(sorted(rs) == [r for r in range(L) if LABEL[r%600] == j])
            roots = [r+(START-r+L-1)//L*L for r in rs]
            count += len(roots)
        lines = [[len(hs)+len(roots)+bool(roots),start,j,L],*A]
        for h in hs+roots:
            w,B = order(h),columns(h)
            hi = tuple((b-1)//a for a,b in zip(w,w[1:]))
            p = h-h//4
            if h >= START:
                require(START <= h < START+L)
                C = tuple(tuple(x-y for x,y in zip(c,d)) for c,d in
                          zip(formula(h+L),formula(h)))
                require(C == tuple(v+(0,) for v in A))
                # The earlier canonicity theorem gives the diagonal
                # bound on the entire ray. Use it also at this endpoint.
                hi = tuple(B[i][i] for i in range(8))
                require(all(b < (v+1)*a for a,b,v in zip(w,w[1:],hi)))
                p = 3*h//4
            lines.append((h,p,h-1,*hi))
            lines.extend(B)
        if roots:
            lines.append((L,3*L//4,L,*(A[i][i] for i in range(8))))
            lines.extend(A)
        yield lines
    require(count == 4300)


if __name__ == '__main__':
    if sys.argv[1:] == ['--low']:
        for h in DIRECT:
            print(h,*order(h))
    elif len(sys.argv) == 1:
        for block in batches():
            for row in block:
                print(*row)
        print(0)
    else:
        sys.exit('usage: python3 inputs.py [--low]')
