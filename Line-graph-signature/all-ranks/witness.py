"""Exact independent vertex-space check of the alternating cycle family.
Standard Python 3. Dicts store sparse rows, with explicit symmetry maintained.
The rank-90 member follows blakestone-x/math, Line-graph-signature/rank90-witness.
"""
from fractions import Fraction as F
def witness(c):
    start=0
    edges=[]
    for j in range(c):
        length=5-j%2
        if j: edges.append((previous,start))
        edges.extend((start+i,start+(i+1)%length) for i in range(length))
        previous=start+(j!=0)
        start+=length
    assert len(edges)-start+1==c
    assert len(set(tuple(sorted(e)) for e in edges))==len(edges)
    return start,edges

def inertia(c):
    n,E=witness(c)
    A={i:{} for i in range(n)}
    for i,j in E:
        A[i][j]=A[j][i]=F(1)
    for i in A:
        if len(A[i])!=2:A[i][i]=F(len(A[i])-2)
    p=z=m=0
    while A:
        i=next(iter(A))
        # Choose a nonsingular block involving i or remove a zero row.
        if not A[i]:
            del A[i];z+=1;continue
        if i in A[i]:
            d=A[i][i]
            p+=int(d>0);m+=int(d<0)
            piv=(i,)
            inv=((1/d,),)
        else:
            j=next(iter(A[i]))
            v=A[i][j]
            piv=(i,j)
            inv=((-A[j].get(j,0)/(v*v),1/v),(1/v,0))
            p+=1;m+=1
        adj=set().union(*(set(A[t]) for t in piv))-set(piv)
        for u in adj:
            for v in adj:
                x=A[u].get(v,0)-sum(A[u].get(t,0)*inv[r][s]*A[w].get(v,0)
                                  for r,t in enumerate(piv) for s,w in enumerate(piv))
                if x:A[u][v]=x
                else:A[u].pop(v,None)
        for t in piv:
            for u in adj:A[u].pop(t,None)
            del A[t]
    assert p+z+m==n
    return n,len(E),(p,z,m+c-1)
if __name__=='__main__':
    for c in range(1,101):
        n,m,(pos,zero,neg)=inertia(c)
        assert pos-neg==(c+1)//2 and pos+zero+neg==m
        if c in (1,2,3,89,90,91,100):
            print(f'c={c}, vertices={n}, edges={m}, inertia={(pos,zero,neg)}, signature={pos-neg}')
    print('Checked 100 lower witnesses by exact rational arithmetic.')
