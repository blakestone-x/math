C = [-1, 2, -1, 1, -2, 1]
for k in range(1,1001):
    n = 12*k-1
    D = (n-1)//2
    def c(x):
        x %= n
        if x == 0: return 0
        if x <= D: return C[x%6]
        return -C[(n-x)%6]
    for t in (-1,1,3):
        vals = [(i+t*c(i))%n for i in range(1,D+1)]
        assert {min(v,n-v) for v in vals} == set(range(1,D+1))
    assert {x for x in range(n) if (c(x)-2*x)%n == 0} \
           == {0,1,n-1}

print('PASS: 1000 moduli N=12k-1, all three signed permutations, exact c(x)=2x fiber')

# Independent check of all ten source-listed exception pairs.
from itertools import product, permutations
def no_partner(p,d):
    order=(p-1)//d
    H=[x for x in range(1,p) if pow(x,order,p)==1]
    C=[]; covered=set()
    for x in range(1,p):
        if x not in covered:
            coset={x*h%p for h in H}
            C.append(coset); covered |= coset
    assert len(C)==d
    total=orthos=exact=partner=0
    for A in product(range(2,p),repeat=d):
        total+=1
        f=[0]*p
        for a,U in zip(A,C):
            for x in U: f[x]=a*x%p
        if len(set(f))!=p: continue
        if len({(y-x)%p for x,y in enumerate(f)})!=p: continue
        orthos+=1
        K=sum(all(f[u*x%p]==u*y%p for x,y in enumerate(f))
              for u in range(1,p))
        if (p-1)//K!=d: continue
        exact+=1
        if any(len({(y-b*x)%p for x,y in enumerate(f)})==p
               for b in range(2,p)): partner+=1
    assert partner==0
    print('excluded',p,d,'assignments',total,'orthos',orthos,'exact',exact,'partners',partner)
for p,d in [(2,1),(3,1),(3,2),(5,2),(5,4),(7,2),(7,3),(7,6),(13,4)]:
    no_partner(p,d)

# F4 represented by binary polynomial residues mod X^2+X+1.
def mul4(a,b):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1; a <<= 1
        if a&4: a ^= 7
    return z
exact4=0; ortho4=0
for values in permutations((1,2,3)):
    f=(0,)+values
    if len({x^f[x] for x in range(4)})!=4: continue
    ortho4+=1
    K=sum(all(f[mul4(u,x)]==mul4(u,y) for x,y in enumerate(f))
          for u in range(1,4))
    if 3//K==3: exact4+=1
assert (ortho4,exact4)==(2,0)
print('excluded',4,3,'assignments',6,'orthos',ortho4,'exact',exact4,'partners',0)
print('PASS: independently verified all ten source-listed exclusions')

# Illustrative exact finite-field checks for distinct branches of the geometric proof.
def cycle_example(p,s,h):
    H=[x for x in range(1,p) if pow(x,s,p)==1]
    Z=next(x for x in range(1,p)
       if pow(x,h,p)==1 and len({pow(x,j,p) for j in range(h)})==h)
    V=next([ (c+pow(Z,i,p))%p for i in range(h) ]
         for c in range(1,p)
         if len({(c+pow(Z,i,p))*u%p for i in range(h) for u in H})==s*h
         and all((c+pow(Z,i,p))%p for i in range(h)))
    inv=lambda x: pow(x%p,-1,p)
    r=(1-Z*Z)*inv(Z-Z*Z)%p
    f=[r*x%p for x in range(p)]
    for i in range(h):
        for u in H: f[V[i]*u%p]=r*V[(i+1)%h]*u%p
    B=[r*(Z-pow(Z,k,p))*inv(1-pow(Z,k,p))%p for k in range(1,h)]
    assert len(set(B))==h-1 and B[:2]==[0,1]
    assert all(len({(y-b*x)%p for x,y in enumerate(f)})==p for b in B)
    assert [u for u in range(1,p) if all(f[x*u%p]==u*y%p for x,y in enumerate(f))]==H
    print('cycle example',p,s,h,'partners',B[2:])
for p,s,h in [(157,3,6),(127,2,6),(251,2,5)]:
    cycle_example(p,s,h)
