"""One-class counterexample to the fixed threshold in Nathanson, Problem 16.
Python 3.10+, standard library only. Run python3 threshold.py.
Assume only the known first four terms. The weights are 1,b,u,v,X, with
b=h+1, u=hb+1, t=h/2, v=tu+tb+(t+1), X=Lv+Ku+Jb+I. For h=10+30m we
check X for m>=0 and Y=QX+Rv+Su+Tb+U for m>=1. See the accompanying note.
"""
from functools import lru_cache
from itertools import product
from math import gcd


def require(condition, info):
    if not condition:
        raise ArithmeticError(info)


def add(*vs):
    return tuple(map(sum, zip(*vs, strict=True)))


def scale(s,v):
    return tuple(s*x for x in v)


def neg(v):
    return scale(-1,v)


def sub(x,y):
    return add(x,neg(y))


def const(a):
    return (0,0,0,0,0,a)


def violation(v):
    return sub(const(1),v)


# A row is a linear form <=0. Its last two slots give slope in n and
# intercept. Relaxes a cell by retaining one row for each nonzero normal.
# Discard the whole cell only on a contradiction valid for all n>=1.
def merge(rows):
    out={}
    for row in rows:
        normal,rhs=row[:-2],row[-2:]
        if not any(normal):
            if rhs[0]>=0 and sum(rhs)>0:
                return None
        elif normal not in out or out[normal]<rhs:
            out[normal]=rhs
    for normal,r in out.items():
        opp=neg(normal)
        if opp in out and r[0]+out[opp][0]>=0 and sum(r)+sum(out[opp])>0:
            return None
    return tuple(sorted(k+r for k,r in out.items()))


@lru_cache(20000)
def survives(rows):
    if rows is None:
        return False
    if not rows:
        return True
    def cost(i):
        return sum(v[i]>0 for v in rows)*sum(v[i]<0 for v in rows)
    col=min(range(len(rows[0])-2),key=cost)
    pos,negative,projected=[],[],[]
    for row in rows:
        s=row[col]
        v=row[:col]+row[col+1:]
        if s>0:
            pos.append((s,v))
        elif s<0:
            negative.append((-s,v))
        else:
            projected.append(v)
    for s,v in pos:
        for t,w in negative:
            # Positive combination cancels the column. Divide and round up
            # the constant when all variable coefficients share a divisor.
            u=tuple(t*x+s*y for x,y in zip(v,w,strict=True))
            g=gcd(*u[:-1]) or 1
            if g>1:
                u=tuple(x//g for x in u[:-1])+(-((-u[-1])//g),)
            projected.append(u)
    return survives(merge(projected))


def subtract(cell,region):
    if not survives(merge(cell+region)):
        yield cell
        return
    for row in region:
        bad=cell+[violation(row)]
        if survives(merge(bad)):
            yield bad
            cell=cell+[row]


def verify(sixth):
    # n>=1 throughout. m=n-1 for X, m=n for Y.
    i,j,k,l=[tuple(int(p==q) for q in range(6)) for p in range(4)]
    def lin(a,b):
        return (0,0,0,0,b,a if sixth else a-b)
    h,b,t,z=lin(10,30),lin(11,30),lin(5,15),lin(6,15)
    I,J,K,L=lin(3,5),lin(2,5),lin(1,5),lin(7,20)
    if sixth:
        top=lin(5,16)
        targets=(lin(3,1),lin(9,23),lin(2,7),lin(1,6))
        variables,bounds=(i,j,k,l),(h,h,t,L)
    else:
        top= L
        targets=(I,J,K)
        variables,bounds=(i,j,k),(h,h,t)

    def domains():
        base=[]
        for v,limit in zip(variables,bounds,strict=True):
            base += [neg(v),sub(v,limit)]
        # For smaller top digits the same carry decreases the top
        # coefficient only, and that coefficient stays nonnegative.
        yield sub(top,const(1)),base
        for v,limit in reversed(list(zip(variables,targets,strict=True))):
            yield top,base+[violation(sub(limit,v))]
            base += [sub(limit,v),sub(v,limit)]

    def rules():
        for a,d in product((-1,0),repeat=2):
            yield a,d,0,0
        for a,d in [(-1,0),(0,-1),(0,0)]:
            yield a,d,-1,0
        for a,d in product((0,1),repeat=2):
            yield a,d,-2,0
        if sixth:
            yield -1,-1,1,-1
            for a,d in product((-1,0),repeat=2):
                yield a,d,0,-1
            for a,d in [(0,0),(0,1),(1,0)]:
                yield a,d,-1,-1
            yield 1,1,-2,-1
            yield 0,0,0,-2

    def signed(digits,a,d,c,e):
        x,y,w,r,*q=digits
        vec=[add(x,scale(a,b),const(d),scale(c,z),scale(e,I)),
             add(y,const(-a),scale(d,h),scale(c,t),scale(e,J)),
             add(w,const(-d),scale(c,t),scale(e,K)),
             add(r,const(-c),scale(e,L))]
        return vec+([add(q[0],const(-e))] if sixth else [])

    def region(q,rule):
        *low,high=signed((*variables,q),*rule)
        # All rewritings used below have 0<=high<=h.
        for mask in product((0,1),repeat=len(low)):
            if any(mask):
                v=add(*(x for x,u in zip(low,mask) if u))
                yield sub(add(v,high),h)
                yield sub(violation(v),h)

    counts=[]
    for q,base in domains():
        cells=[base]
        peak=1
        for rule in rules():
            poly=list(region(q,rule))
            cells=[child for old in cells for child in subtract(old,poly)]
            peak=max(peak,len(cells))
        require(not cells,("uncovered",sixth,q))
        counts.append(peak)
        survives.cache_clear()

    # At the target 2X>hv or 2Y>hX. Use the triangular carry bounds.
    size=7 if sixth else 3
    tested=0
    for a,d,c,e in product(range(-size,size+1),range(-size,size+1),
                           range(-4,5) if sixth else range(-2,3),
                           range(-2,3) if sixth else [0]):
        D=signed((*targets,top),a,d,c,e)
        def excluded(v):
            slope,intercept=v[-2:]
            return slope>=0 and slope+intercept>0
        for mask in product((0,1),repeat=len(D)):
            if any(mask):
                v=add(*(x for x,u in zip(D,mask) if u))
                if excluded(sub(v,h)) or excluded(sub(violation(v),h)):
                    break
        else:
            raise ArithmeticError(('target',sixth,a,d,c,e))
        tested+=1
    print('Y' if sixth else 'X','peak cell counts',counts,'target exclusions',tested)


if __name__=='__main__':
    verify(False)
    verify(True)
    X=7*616+111+2*11+3
    Y=5*X+616+2*111+9*11+3
    require(Y==23180 and Y+9==3*111+616+5*X, 'exception')
    print('h=10: 23180 + 9 x 1 = 3 x 111 + 616 + 5 x 4448 + 0.')
