"""Exact target exclusion and uniform witnesses that one copy can fail."""
from tenth import *

# A second direction, independent of E. It suffices to avoid m=1 here.
W = {
    0:  (23389,2910,8870,1650,5026,2634,1925,3599,9446),
    2:  (2910,8870,23389,1650,5026,2634,1925,3599,9446),
    3:  (21551,2910,8870,1650,5026,2634,1925,3599,9446),
    13: (21551,2910,23389,1650,5026,2634,1925,3599,9446),
}


def direction(j,second):
    if not second:
        return period(j),E[j],slope(j)
    L = 27000
    A = tuple(tuple(x*L//period(j) for x in a) for a in slope(j))
    require(all(x*period(j)==L*y for a,b in zip(A,slope(j)) for x,y in zip(a,b)))
    return L,W[j],A


@cache
def other_system(j):
    L,e,A = direction(j,True)
    c = []
    for v,z in shifts(A,e,1,L):
        s = max((1,-1),key=lambda s:cost(v,s))
        u = tuple(s if s*x>0 else 0 for x in v)
        require(dot(u,v)==L)
        c.append((z,s,u))
    require(len(c)==9)
    return c,inverse([u for _,_,u in c],18)


def witness(h):
    c,R = other_system(model(h))
    B = basis(h)
    rhs = tuple(h+1-(s<0)-sum(k*dot(u,a) for k,a in zip(z,B))+max(0,sum(u))
                for z,s,u in c)
    w = [dot(row,rhs)//18 for row in R]
    w[7] -= 30
    w[8] += 55
    return tuple(w)


def inverse_norm(A,L):
    cols = []
    for k in range(8):
        y = [0]*8
        for i in reversed(range(8)):
            y[i] = F(L*(k==i)-sum(y[j]*A[j][i] for j in range(i+1,8)),A[i][i])
        cols.append(y)
    return max(sum(map(abs,row)) for row in zip(*cols))


def test(j,second=False):
    L,e,A = direction(j,second)
    T = oldperiod(j)
    require(L%T==0 and all(0<=x<=L for x in e) and 4*e[-1]>L)
    require(inverse_norm(A,L)<=10)
    require(all(10*a[i]>=3*L and not any(a[i+1:]) and max(map(abs,a))<=L
                for i,a in enumerate(A)))
    errors = {}
    for r in prev.rays(j):
        B = basis(r)
        require(all((y-x)*L==u*T for b,c,a in zip(B,basis(r+T),A)
                    for x,y,u in zip(b,c,a)))
        errors[r] = tuple(tuple(L*y-r*x for x,y in zip(a,b)) for a,b in zip(A,B))
        require(sum(abs(x) for col in errors[r] for x in col)<=200*L)
    require(sorted(errors)==[r for r in range(T) if model(r)==j])
    ids = [h for h in range(START,START+L) if model(h)==j]
    t = {}
    for h in ids:
        d = witness(h) if second else digits(h)
        t[h] = tuple(L*x-h*y for x,y in zip(d,e))
        require(sum(map(abs,t[h]))<=250*L)
        require(all(0<=x<=h for x in d) and 4*d[-1]>h)
        if second:
            require(witness(h+L)==tuple(x+y for x,y in zip(d,e)))
        else:
            require(5*d[-2]<=h and 5*e[-2]<=L)
    if second:
        # Compare the affine tops with different periods using error bounds.
        gap = F(E[j][-1],period(j))-F(e[-1],L)
        low = min(F(period(j)*base(r)[-1]-r*E[j][-1],period(j)) for r in rays(j))
        high = max(F(v[-1],L) for v in t.values())
        require(gap>0 and START*gap+low-high>5,low,high)
    nums = []
    for m in range(1,2 if second else 4):
        Z = 45
        for it in range(3):
            budget = L+(250*m+200*Z)*L//START
            possible = list(shifts(A,e,m,budget))
            Z = min(Z,max((abs(y) for v,z in possible for y in z),default=0))
        nums.append(len(possible))
        for v,z in possible:
            s = max((1,-1),key=lambda s:cost(v,s))
            I = tuple(i for i,x in enumerate(v) if s*x>0)
            g = cost(v,s)-L
            require(g>=0)
            offsets = {r:s*sum(k*sum(b[i] for i in I) for k,b in zip(z,B))
                       for r,B in errors.items()}
            for h in ids:
                q = g*h+offsets[h%T]+s*m*sum(t[h][i] for i in I)+L*m*(s<0)
                require(q>0,j,second,h,m,z,q)
    print('witness' if second else 'target',j,'rays',len(ids),'candidate counts',*nums,
          'largest sum error',F(max(sum(map(abs,u)) for u in t.values()),L))


if __name__=='__main__':
    for j in E:
        test(j)
        if j!=1:
            test(j,True)
