"""Independent scalar-pivot heat check, reads supplied dual meshes but no checker code."""
from fractions import Fraction as Q
from pathlib import Path
from sys import argv
if not __debug__:raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
def cell(length,g,k):
    # s = p/h, v = q/h^2 and R = r/h^2. Nodal slopes are physical.
    h=10**32
    p=k*k*length**2
    q=p*(p-g*g*length**2)
    r=420*h*h+min(q,0)
    assert r>0
    M=q*(r-2*q)
    T=2*p*h*r
    K=(r-8*p*p)*h*h
    # 420 times local Gram tensors obtained by exact polynomial integration.
    # floor in units of 10^-24, lower both repeated diagonal entries by 4.
    den=420*h*h*r*length**3
    def entry(x,degree):
        return (x * 10**(54-10*degree)*length**degree)//den
    A=entry(156*M+504*T+5040*K,0)-4
    B=entry(22*M+42*T+2520*K,1)
    C=entry(4*M+56*T+1680*K,2)-4
    L=entry(54*M-504*T-5040*K,0)
    F=entry(-13*M+42*T+2520*K,1)
    H=entry(-3*M-14*T+840*K,2)
    return [[A,B,L,F],[B,C,-F,H],[L,-F,A,-B],[F,H,-B,C]]
def pivot(a):
    d=a[0][0]
    assert d>0
    # For the trailing submatrix of size n, round correction entries up
    # by <1, then subtract n on the diagonal for diagonal dominance.
    n=len(a)-1
    y=a[0][1:]
    return [[e+(-b*c)//d-(n if i==j else 0) for j,(c,e) in enumerate(zip(y,row[1:]))]
            for i,(b,row) in enumerate(zip(y,a[1:]))]
def audit(budget):
    mesh=[tuple(map(int,z.split())) for z in (root/(str(budget)+'.txt')).read_text().splitlines()]
    assert all(l>0 and g>0 for l,g in mesh)
    assert sum(l for l,_ in mesh)==5*10**9
    assert [g for _,g in mesh]==sorted([g for _,g in mesh],reverse=True)
    k=10**6
    count=full=0
    while k<mesh[0][1]:
        a=None
        for d,g in mesh:
            if k*d>2*10**16:
                assert k>=g
                if a:
                    assert pivot(a)[0][0]>0
                break
            x=cell(d,g,k)
            if a is None:
                a=[r[2:] for r in x[2:]]
            else:
                for i in range(2):
                    for j in range(2):x[i][j]+=a[i][j]
                a=pivot(pivot(x))
        else:
            assert a[0][0]>0 and a[1][1]>0
            full+=1
        new=k+k//100
        assert 100*new<=101*k and new>k
        k=new
        count+=1
    I=sum(Q(l*g,5*10**15) for l,g in mesh)
    J=sum(Q(l*g*g,5*10**21) for l,g in mesh)
    U=(J+Q(20201,40400)*budget**2)/I**2
    assert U*10**6 < {100:11061708,1000:271871430}[budget]
    print(budget,count,full,count-full,'last k',Q(k,10**6),'integrals',I,J,'upper',U)
if __name__=='__main__':
    for b in argv[1:] or [100,1000]:audit(int(b))
