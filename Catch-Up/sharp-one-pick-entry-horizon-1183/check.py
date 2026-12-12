"""Replay the recursive packing and actual turn boundaries. Assertions required."""
from math import isqrt
assert __debug__

def pack(n,m):
    assert m>=1 and (m<=n<2*m or n>=3*m-1)
    if n==m:return [[i+1] for i in range(m)]
    if n==3*m-1:
        return [([i] if i else [])+[m+i,3*m-1-i] for i in range(m)]
    if n<2*m:
        r=n-m
        b=(r*(r+1)+2*m-1)//(2*m)
        a=r+b
        assert 1<=b<=m//2 and a>=3*b-1
        return [[i] for i in range(a+1,n+1)]+pack(a,b)
    q=n//m-1
    t=n-q*m
    B=pack(t,m)
    if q%2:
        h=m//2
        for i in range(m):
            y=(i+h)%m
            z=3*h-i-y if m%2 else (2*h-1-2*i if i<h else 4*h-2-2*i)
            B[i].extend((t+i+1,t+m+y+1,t+2*m+z+1))
        t+=3*m
    for a in range(t,n,2*m):
        for i in range(m):B[i].extend((a+1+i,a+2*m-i))
    return B

def audit(n,m):
    B=pack(n,m)
    assert len(B)==m
    assert sorted(x for p in B for x in p)==list(range(1,n+1))
    assert all(2*m*(sum(p)-i)-3*m<=n*(n+1)-m*(m+1)
               for i,p in enumerate(B,1))
    return B

count=0
for m in range(1,65):
    for n in [*range(m,2*m),*range(3*m-1,9*m+1)]:
        audit(n,m)
        count+=1
print('PASS: interval packings',count)

for N in [*range(1000,2001),4095,8192,16385,32770,65539,620628]:
    a=N+1-isqrt((4*N*N)//5)
    m=a+(N-a)%4
    C=(N-m)//2
    assert C%2==0 and 4*m<C and (C-2*m)**2<5*m*m
    B=audit(C-1,m)
    turns=[]
    for i,row in enumerate(B,1):
        prep=[v for v in row if v!=1]
        f=2*C+i
        turns.append((f-sum(prep),f,prep))
    turns.sort()
    assert 2<=turns[0][0]<=turns[-1][0]<C//2
    history=[[1],[turns[0][1]]]
    for i,(_,f,prep) in enumerate(turns):
        history.append(prep+[C if i==m-1 else turns[i+1][1]])
    assert len(history)==m+2
    assert sorted(v for row in history for v in row)==list(range(1,C+1))+list(range(2*C+1,N+1))
    gap=0
    for row in history:
        assert len(row)==1 or sum(row[:-1])<gap
        gap=sum(row)-gap
        assert gap>0
    k=C//2
    assert k<=gap<=C+1 and C+1>=2*k-1+(gap-k)%2
    if N==1000 or N>=2000:print('N',N,'T',len(history),'remaining',C,'lead',gap,'slack range',turns[0][0],turns[-1][0])
