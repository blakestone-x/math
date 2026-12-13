"""Uniform exclusion by bounding deviations from the limiting slope."""
from fractions import Fraction as F
from ninth import (E,LABEL,START,base,basis,denom,digits,dot,ninth,require,slope,weights)

W = {
    0:  (2580,5622,2742,40,2322,1462,1002,1848),
    3:  (382,5622,2742,40,2322,1462,1002,1848),
    2:  (5622,2742,2580,40,2322,1462,1002,1848),
    13: (382,5622,2580,40,2322,1462,1002,1848),
}


def witness(h):
    return tuple(h*t//6000 for t in W[LABEL[h%600]])


def norm(A):
    """Induced max norm of inverse on seven lower coordinates."""
    columns = []
    for j in range(7):
        x = [F(0)]*7
        for i in reversed(range(7)):
            x[i] = (F(i==j)-sum(A[k][i]*x[k] for k in range(i+1,7)))/A[i][i]
        columns.append(x)
    return max(sum(map(abs,row)) for row in zip(*columns))


def shifts(A,e,m,D,budget):
    """Enumerate the entire enlarged slope region; no pruning heuristics."""
    def visit(i,v,p,n,z):
        if i<0:
            yield v,z
            return
        a = A[i][i]*D
        for k in range(-((n+v[i])//a),(p-v[i])//a+1):
            y = tuple(t+k*D*x for t,x in zip(v,A[i]))
            yield from visit(i-1,y,p-max(0,y[i]),n-max(0,-y[i]),(k,)+z)
    if budget>=m*e[-1]:
        yield from visit(6,tuple(m*x for x in e),budget-m*e[-1],budget,())


def cost(d,s):
    return sum(max(0,s*x) for x in d)


def test(j,second=False):
    H = START if second else 4124
    A = slope(j)
    D = 10 if second else denom(j)
    e = W[j] if second else E[j]
    f = witness if second else base
    M = 1 if second else 3
    L = 600*D
    ids = [r for r in range(L) if LABEL[r%600]==j]
    err = {r: tuple(tuple(L*y-r*D*x for x,y in zip(a,b)) for a,b in zip(A,basis(r)))
           for r in ids if r<600}
    t = {r: tuple(L*x-r*y for x,y in zip(f(r),e)) for r in ids}
    a = max(sum(abs(x) for col in B for x in col) for B in err.values())
    b = max(sum(map(abs,v)) for v in t.values())
    R = norm(A)
    require(600*R*a<L*H)
    bound = R*(M+1)*600/(1-R*a/(D*H))
    Z = int(bound)
    for r in ids:
        h = H+(r-H)%L
        d = tuple(x+(h//L)*y for x,y in zip(f(r),e))
        require(all(0<=x<=h and 0<=y<=L for x,y in zip(d,e)))
        if second:
            # Every lower witness digit lies below its weight ratio.
            require(d[-1]>1 and d[-1]<digits(h)[-1] and 2*E[j][-1]>e[-1])
            from derive import differences
            for k in range(1,8):
                def margin(x):
                    w = weights(x)
                    return w[k]-dot(w[:k],witness(x)[:k])
                seq = [margin(h+n*L) for n in range(9)]
                require(seq[0]>0 and min(differences(seq))>=0)
        else:
            require(d[-1]>1 and 4*d[-1]>h and 4*e[-1]>L)
    counts = []
    bad = []
    for m in range(1,M+1):
        slack = (m*b+Z*a)//H
        count = 0
        for v,z in shifts(A,e,m,D,L+slack):
            count += 1
            s = max((-1,1),key=lambda k:cost(v,k))
            I = [i for i,x in enumerate(v) if x*s>0]
            g = cost(v,s)-L
            require(g>=0)
            for r in ids:
                h = H+(r-H)%L
                B = err[r%600]
                y = [m*x+dot(z,col) for x,col in zip(t[r],zip(*B))]
                # Exclusion from one fixed subset, exceeding its budget forever.
                c = s*sum(y[i] for i in I)+(L*m if s<0 else 0)
                if g*h+c>0:
                    continue
                require(g>0,r,m,z)
                # Positive slope leaves a finite interval. Test exactly.
                while g*h+c<=0:
                    w = tuple((h*x+u)//L for x,u in zip(v,y))
                    require(all(h*x+u==L*p for x,u,p in zip(v,y,w)))
                    if cost(w,1)<=h and cost(w,-1)<=h-m:
                        bad.append((h,m,w))
                    h += L
        counts.append(count)
    print('witness' if second else 'target',j,'norm bound',Z,'shifts',*counts,
          'collisions',len(bad))
    return bad


if __name__=='__main__':
    failures = [p for j in E for p in test(j)]
    print('Last inadmissible order from 4124:',max(failures,default=None))
    require(max(failures)[0]==START-1)
    print('distinct inadmissible orders from 4124',len(set(h for h,m,v in failures)))
    for h,m,v in failures:
        require(dot(weights(h),v)==m*ninth(h))
    for j in W:
        require(not test(j,True))
