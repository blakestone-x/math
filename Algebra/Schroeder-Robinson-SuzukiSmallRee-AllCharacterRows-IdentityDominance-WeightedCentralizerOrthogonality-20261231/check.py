from itertools import product
from collections import Counter
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&8:a^=0b1011
    return c
def sq(a):return mul(a,a)
def phi(A,i):
    for _ in range(i):A=tuple(map(sq,A))
    return A
def mat(A,B):
    a,b,c,d=A;e,f,g,h=B
    return (mul(a,e)^mul(b,g),mul(a,f)^mul(b,h),mul(c,e)^mul(d,g),mul(c,f)^mul(d,h))
def prod(A,B):
    a,i=A;b,j=B
    return (mat(a,phi(b,i)),(i+j)%3)
def inv(A):
    (a,b,c,d),i=A
    return (phi((d,b,c,a),(-i)%3),(-i)%3)
I=((1,0,0,1),0)
S=[(a,b,c,d) for a,b,c,d in product(range(8),repeat=4) if mul(a,d)^mul(b,c)==1]
assert len(S)==504
G=[(A,i) for A in S for i in range(3)]; gs=set(G)
ginv=[inv(g) for g in G]
assert all(prod(g,gi)==I for g,gi in zip(G,ginv))
def order(g):
    h=g;k=1
    while h!=I:
        h=prod(h,g);k+=1
    return k
def fixed(g):
    (a,b,c,d),i=g
    out=int(c==0)
    for x in range(8):
        y=phi((x,),i)[0]
        den=mul(c,y)^d;num=mul(a,y)^b
        if den and mul(x,den)==num:out+=1
    return out
C=[]
while gs:
    g=min(gs)
    cl={prod(prod(h,g),hi) for h,hi in zip(G,ginv)}
    assert cl<=gs
    gs-=cl
    C.append((g[1],order(g),len(G)//len(cl),fixed(g)-1,len(cl)))
C.sort()
print(C)
assert len(C)==11
assert sum(c[-1] for c in C)==1512
expected=[(0,1,1512,8),(0,2,24,0),(0,3,27,-1),(0,7,7,1),(0,9,9,-1),(1,3,18,2),(1,6,6,0),(1,9,9,-1),(2,3,18,2),(2,6,6,0),(2,9,9,-1)]
assert [c[:4] for c in C]==expected
print('PASS exact field, group, all conjugacy classes, centralizers, orders and Steinberg values')
