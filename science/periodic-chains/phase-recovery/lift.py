"""Integer forward difference certificate for every column spacing L>=4."""
from itertools import permutations
I=[[int(i==j) for j in range(4)] for i in range(4)]
s=(1,1,1,1,1,-1,1,1)
s+=tuple(-x for x in s)


def mul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]


def det(A):
    total=0
    for p in permutations(range(4)):
        sign=(-1)**sum(p[i]>p[j] for j in range(4) for i in range(j))
        value=sign
        for i,j in enumerate(p):
            value*=A[i][j]
        total+=value
    return total


def check(v,lam):
    k,m=-4,0
    def step(prev,cur,nxt):
        l=k+lam*(prev+cur)
        r=k+lam*(cur+nxt)
        return [[-r,2+l+r-m-v*cur,-l,-1],*I[:3]]
    T=step(0,0,0)
    powers=[I]
    for j in range(192):
        powers.append(mul(T,powers[-1]))
    blocks={}
    for bit in (0,1):
        for sign in (1,-1):
            w=[0,0,bit,1,0,0] if sign==1 else [0,0,1,bit,0,0]
            prod=I
            for j in range(1,5):
                prod=mul(step(*w[j-1:j+2]),prod)
            blocks[bit,sign]=prod
    def fingerprint(t,sign):
        B=[mul(powers[t],blocks[bit,sign]) for bit in (0,1)]
        M=I
        for val in s:
            M=mul(B[(val+1)//2],M)
        return det([[M[i][j]+I[i][j] for j in range(4)] for i in range(4)])
    row=[fingerprint(t,1)-fingerprint(t,-1) for t in range(193)]
    coeff=[]
    while row:
        coeff.append(row[0])
        row=[b-a for a,b in zip(row,row[1:])]
    while coeff and not coeff[-1]:
        coeff.pop()
    return coeff


def physical_difference(L):
    """Direct antiperiodic determinants at the specialization, modulo a prime."""
    from check import det as det_mod
    p=2**61-1
    n=16*L
    def physical(sign):
        u=[int((i%L==0 and s[i//L]==1) or i%L==sign%L) for i in range(n)]
        A=[[0]*n for _ in u]
        for i in range(n):
            A[i][i]-=u[i]
            for j,k in ((i+1,-4+u[i]+u[(i+1)%n]),(i+2,1)):
                phase=-1 if j>=n else 1
                j%=n
                A[i][i]+=k
                A[j][j]+=k
                A[i][j]-=phase*k
                A[j][i]-=phase*k
        return det_mod(A,p)
    return (physical(1)-physical(-1))%p


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    coeff=check(1,1)
    assert len(coeff)==52
    print("Degree =",len(coeff)-1)
    for t in range(7):
        print("L =",t+4,"difference =",coeff[0])
        assert coeff[0]!=0
        assert physical_difference(t+4) in {x*coeff[0]%(2**61-1) for x in (-1,1)}
        coeff=[x+y for x,y in zip(coeff,coeff[1:]+[0])]
    assert all(x>0 for x in coeff)
    print("All 52 Newton coefficients at L=11 strictly positive.")
