"""Direct sparse polynomial checks. Coordinates ordered x,y,z."""
from math import gcd

def test(s):
    assert s>=3 and s%2
    q=2**s
    t=q+1
    m=q-1
    n=t*m
    L=3*(q*n+1)
    assert gcd(n,L)==3 and L%2 and n*t<3*L
    assert t%3==0 and m%3==1
    assert gcd(2*t,t+1)==2 and gcd(2*t,t)==t
    def mul(P,Q):
        result=set()
        for a,b,c in P:
            for i,j,k in Q:
                v=( (a+i)%t,b+j,(c+k)%2 )
                if v in result:result.remove(v)
                else:result.add(v)
        return result
    def fold(P):
        f=set()
        for a,b,_ in P:
            f.symmetric_difference_update({(m*a+b)%n})
        return f
    def eval_cube(P):
        # Evaluate x=y=omega, z=1, in F4. 1, omega, omega^2 encoded 1,2,3.
        acc=0
        for a,b,_ in P:acc^=(1,2,3)[(a+b)%3]
        return acc
    one={(0,0,0)}
    x={(1,0,0)}
    inv={(t-1,0,0)}
    z={(0,0,1)}
    y={(0,1,0)}
    yt={(0,t,0)}
    A=one^mul(one^x,y)
    B=one^mul(x^inv,yt)
    Ap=one^mul(z^x,y)
    Bp=one^mul(mul(z,x)^inv,yt)
    assert all(len(f)==3 for f in (A,B,Ap,Bp))
    assert all(eval_cube(f)==0 for f in (A,B,Ap,Bp))
    assert fold(B)==fold(mul(A,A))
    assert {i%3 for i in fold(A)}=={0,1,2}
    def geometric(f):
        term=one
        H=set()
        for _ in range(t):
            H^=term
            term=mul(term,f)
        return H
    H=geometric(A^one)
    Hp=geometric(Ap^one)
    K=one^x^inv
    assert mul(A,H)==B and len(H)+1==3**s+3
    assert mul(Ap,Hp)^Bp==mul(mul(one^z,K),yt)
    # A sample short polynomial lift in the exceptional sector.
    p={(i,0,0) for i in range(t) if i%3}
    assert not mul(K,p)
    assert eval_cube(p)==1
    # H p formed row-wise to avoid a dense-by-dense product.
    term=p
    u=set()
    for _ in range(t):
        u^=term
        term=mul(term,A^one)
    W=fold(u^mul(A,p))
    assert len(W)*3==2*n
    assert all((j in W)==(j%3!=0) for j in range(n))
    assert ((3**s+3)*2 < n//3) == (s>=7)
    print(f's={s} t={t} L={L} d≤{3**s+3} d2≥{n//3} folded={len(W)}',flush=True)

if __name__=='__main__':
    for s in (3,5,7,9):test(s)
