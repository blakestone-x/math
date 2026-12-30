from itertools import product
def run(p,n):
    U=list(product(range(p),repeat=n));V=U[1:];D=len(V)
    zero=U[0];cnt=0
    def mul(x,y):
        a,b,c,d=x;u,v,w,z=y
        return (a*u%p,b*v%p,c*w%p,(a*v+c*z)%p)
    def sub(x,y):return tuple((u-v)%p for u,v in zip(x,y))
    def assoc(x,y,z):return sub(mul(mul(x,y),z),mul(x,mul(y,z)))
    def lifted(f,a,b,c,extra):
        return (int(f==a),int(f==b),int(f==c),extra)
    for f,g,h in product(V,repeat=3):
        # For c=0 subtraction, the first two terms cancel; verify every restricted
        # basis evaluation using actual multiplication, with variable lift d.
        for a,b,c in product(V,repeat=3):
            X=lifted(f,a,b,c,1);Y=lifted(g,a,b,c,2%p);Z=lifted(h,a,b,c,1)
            X0=lifted(f,a,b,zero,2%p);Y0=lifted(g,a,b,zero,1);Z0=lifted(h,a,b,zero,0)
            value=sub(assoc(X,Y,Z),assoc(X0,Y0,Z0))
            assert value==(0,0,0,-int((c,a,b)==(f,g,h))%p)
            cnt+=1
    return p,n,D**3,cnt
for p,n in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1)]:
 print(run(p,n))
print("PASS")
