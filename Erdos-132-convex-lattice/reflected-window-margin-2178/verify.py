# Python 3. Rigorous fixed-point interval arithmetic, only integer operations.
from math import isqrt

B = 10**12
class I:
    def __init__(self, a, b=None):
        if b is None:
            self.l = self.h = B*a
        else:
            self.l, self.h = a, b
        assert self.l <= self.h

    def __add__(x, y):
        y = coerce(y)
        return I(x.l+y.l, x.h+y.h)
    __radd__ = __add__

    def __neg__(x):
        return I(-x.h, -x.l)
    def __sub__(x,y):
        return x + (-coerce(y))
    def __rsub__(x,y):
        return coerce(y) + (-x)
    def __mul__(x,y):
        y = coerce(y)
        v = [a*b for a in (x.l,x.h) for b in (y.l,y.h)]
        return I(min(v)//B, -((-max(v))//B))
    __rmul__ = __mul__
    def __truediv__(x,y):
        y = coerce(y)
        if y.l <= 0:
            raise ArithmeticError
        return x*I(B*B//y.h, -((-B*B)//y.l))

def coerce(y):
    return y if isinstance(y,I) else I(y)
def sq(x):
    return x*x
def root(x):
    if x.l < 0:
        raise ArithmeticError
    return I(isqrt(B*x.l),isqrt(B*x.h)+1)
def cs(s):
    return root(1-sq(s))

def test(s,k,x):
    D=1+s; p=s*(2+s); delta=k*p
    if (sq(x)+delta).l>B:
        return "excluded"
    a=x/(2*D)
    b=(p+delta+sq(x))/(2*D*x)
    c=(delta+sq(x))/(2*x)
    g=root((1+cs(a)*cs(b)-a*b)/2)
    r=(1+k)/(2*x*g)
    y=r*p
    if (sq(y)+delta).l>B:
        return "excluded"
    m=root((1+cs(b)*cs(c)-b*c)/2)
    t=(1+D-sq(x)-delta)/(4*D*x*m)
    f=(k/r+y)/2
    u=y/(2*D)
    sf=f*cs(u)-cs(f)*u
    cf=cs(f)*cs(u)+f*u
    gap=2*cf-s+4*t*cs(s*t)*sf-4*(D-cf)*s*sq(t)-k*(D+1)
    return "strict" if gap.l>B//5 else None

def run():
    stack=[((I(0,54*B//1000),I(0,B),I(28*B//100,B)),0)]
    stats={"strict":0,"excluded":0}
    depth=0
    while stack:
        box,n=stack.pop()
        depth=max(n,depth)
        try:
            result=test(*box)
        except ArithmeticError:
            result=None
        if result:
            stats[result]+=1
            continue
        if n>60:
            raise AssertionError([(x.l,x.h) for x in box])
        widths=(20,1,2)
        j=max(range(3),key=lambda i:widths[i]*(box[i].h-box[i].l))
        a,b=box[j].l,box[j].h; m=(a+b)//2
        assert a<m<b
        for z in (I(a,m),I(m,b)):
            stack.append((box[:j]+(z,)+box[j+1:],n+1))
    print("strict",stats["strict"],"excluded",stats["excluded"],"max_depth",depth)
if __name__=="__main__":
    run()
