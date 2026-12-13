"""Independent exact angular and combinatorial diagnostics; not a proof."""
from itertools import combinations

def radial():
    # m=1, radii sqrt(q)*(integer/36). q=3 tests the exact width sqrt(3)/2.
    D=36
    for q in (1,3):
        cases=full=feasible=high=equal=0
        def cosine(a,b):
            return q*(a*a+b*b)-D*D, 2*q*a*b
        for x in range(1,81):
            if q*x*x<D*D:
                continue
            for y in range(x,x+32):
                P,U=cosine(x,y)
                for w in range(max(1,y-32),x+32):
                    if q*w*w<D*D:
                        continue
                    spread=max(x,y,w)-min(x,y,w)
                    if 4*q*spread*spread>3*D*D:
                        continue
                    cases+=1
                    full+=4*q*spread*spread==3*D*D
                    A,V=cosine(x,w)
                    B,W=cosine(y,w)
                    assert 0<P<U and 0<A<V and 0<B<W
                    # cos(F_xw+F_yw) >= cos(F_xy), cleared denominators.
                    diff=A*B*U-P*V*W
                    side=U*U*(V*V-A*A)*(W*W-B*B)
                    if diff<0 or diff*diff<side:
                        continue
                    feasible+=1
                    assert w>y
                    high+=4*q*spread*spread==3*D*D
                    # w_phys >= sqrt(x_phys^2-1/4)+sqrt(3)/2.
                    b=2*q*(w*w-x*x)-D*D
                    assert b>0 and b*b>=3*D*D*(4*q*x*x-D*D)
                    if b*b==3*D*D*(4*q*x*x-D*D):
                        equal+=1
                        assert x==y and diff*diff==side
        if q==3:
            assert full and high and equal
        print('radial q, cases, exact width, feasible, feasible full width, height equality:',
              q,cases,full,feasible,high,equal)

def cyclic():
    fixtures=sharp=paid=0
    for n in range(4,13):
        allmask=(1<<n)-1
        def nextbit(x):
            return ((x<<1)&allmask)|(x>>(n-1))
        for ears in range(1<<n):
            if ears & nextbit(ears):
                continue
            f=ears.bit_count()
            used=ears|nextbit(ears)
            assert used.bit_count()==2*f
            for missing in range(1<<n):
                fixtures+=1
                g=missing.bit_count()
                first=ears&missing
                second=nextbit(ears^first)&missing
                assert not first&second
                paid+=bool(second)
                eq=nextbit(ears)&~missing&~nextbit(missing)
                M=n-g+f
                assert first.bit_count()+second.bit_count()==f-eq.bit_count()<=g
                assert M<=n+n//2 and eq.bit_count()>=max(0,M-n)
                sharp+=M==n+n//2
    print('cyclic fixtures, max-count masks, second-gap payments:',fixtures,sharp,paid)

def hexagon():
    A=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
    B=[(x+u,y+v) for (x,y),(u,v) in zip(A,A[1:]+A[:1])]
    def sq(p,q):
        a,b=p[0]-q[0],p[1]-q[1]
        return a*a+a*b+b*b
    for add in (False,True):
        S=A+B+([(0,0)] if add else [])
        lengths=[sq(p,q) for p,q in combinations(S,2)]
        assert min(lengths)==1 and lengths.count(1)==18+6*add
        print('hexagon: center included, n, M:',add,len(S),lengths.count(1))

radial()
cyclic()
hexagon()
print('PASS')
