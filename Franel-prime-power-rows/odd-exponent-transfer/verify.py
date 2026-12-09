"""Exact arithmetic for odd-character transfer; no third-party packages."""
from math import comb

CASES = [(17,7,13,16,13),(31,9,14,7,29),(31,19,17,24,29),
         (37,31,17,4,5),(41,19,40,1,1),(43,13,3,0,None),
         (43,27,26,24,24),(59,43,43,33,13)]

def row_mod(n,p,M):
    x=1
    for k in range(n+1):
        yield x
        if k<n:
            u,v=n-k,k+1
            while v%p==0:
                assert u%p==0
                u//=p; v//=p
            assert u%p
            x=x*u*pow(v,-1,M)%M

def ordinary(n,p,r,M):
    return sum(pow(c,r,M) for c in row_mod(n,p,M))%M

def table():
    nb=0
    for p,e,A,B,root in CASES:
        n=p-2; M=p**2
        cs=[comb(n,k) for k in range(n+1)]
        ws=[pow(c,p,M) for c in cs]
        h0=sum(pow(w,e,M) for w in ws)%M
        h1=sum(pow(w,e,M)*(c*pow(w,-1,M)-1) for w,c in zip(ws,cs))%M
        assert (h0,h1)==(A*p,B*p)
        assert (None if not B else -A*pow(B,-1,p)%p)==root
        # Two positive exponents in each residue class mod p, period p-1.
        # Direct, higher level, no use of transfer to evaluate.
        q=2 if p==17 else 1
        n=(p-1)*p**q-1
        cs=list(row_mod(n,p,M))
        if n<10000:
            for k in [0,1,3,n//3,n//2,n-2,n]:assert cs[k]==comb(n,k)%M
        for z in range(p):
            r=e+(p-1)*((e-z)%p)
            for v in [r,r+p*(p-1)]:
                assert sum(pow(c,v,M) for c in cs)%M==p*((A+B*z)%p)
                nb+=1
    print("eight branch certificates;",nb,"literal positive-exponent checks")

def quadratic():
    for p,a,e,B,D,other in [(43,32,21,28,5,3),(79,8,39,4,7,22)]:
        M=p**3
        vals=[]
        cs=[comb(a-1,k) for k in range(a)]
        ws=[pow(c%p,p**2,M) for c in cs]
        assert sum(1 if pow(c%p,e,p)==1 else -1 for c in cs)==0
        for z in (0,1,2):
            h=sum(pow(w,e-z,M)*pow(c,z,M) for w,c in zip(ws,cs))%M
            assert h%p**2==0
            vals.append(h//p**2)
        d=(vals[2]-2*vals[1]+vals[0])*pow(2,-1,p)%p
        b=(vals[1]-vals[0]-d)%p
        assert (vals[0],b,d)==(0,B,D)
        assert -b*pow(d,-1,p)%p==other
        # Confirm the quadratic coefficient polynomial at level 1 directly.
        cs=list(row_mod(a*p-1,p,M))
        ws=[pow(c%p,p**2,M) for c in cs]
        for z in range(p):
            assert sum(pow(w,e-z,M)*pow(c,z,M) for w,c in zip(ws,cs))%M==p**2*((B*z+D*z*z)%p)
    print("two quadratic branches; 122 higher-row direct checks")

def transfer():
    total=0; sharp=[]
    for p in (5,7,11,13):
        for q in (1,2,3):
            M=p**(q+3)
            for a in (1,2,p-1):
                n0=a*p**(q-1)-1
                n1=a*p**q-1
                W=pow(2,n1-n0,M)
                # All even and odd z, with a fixed odd branch e independent of z.
                for e,z in [(1,0),(1,1),(1,2),(3,2),(3,3),(3,5)]:
                    def branch(n):
                        cs=row_mod(n,p,M)
                        return sum(pow(pow(c%p,p**(q+2),M),e-z,M)*pow(c,z,M) for c in cs)%M
                    u=(branch(n1)-pow(W,z,M)*branch(n0))%M
                    assert u%p**(q+2)==0,(p,q,a,e,z,u)
                    if u and not any(ex[1]==q for ex in sharp):
                        sharp.append((p,q,a,e,z,u//p**(q+2)))
                    total+=1
    print("transfers at q=1,2,3:",total)
    print("nonzero next-digit witnesses (p,q,a,e,z,digit):",sharp)

if __name__=="__main__":
    table()
    quadratic()
    transfer()
