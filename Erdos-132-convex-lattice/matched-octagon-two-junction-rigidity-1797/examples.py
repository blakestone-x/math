"""Radical checks for the regular two-junction constructions."""
from math import isqrt

S = 10**15
def val(x):return x*S,x*S
def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[1],x[1]-y[0]
def times(a,x):return a*x[0],a*x[1]
def mul(x,y):
    assert min(x[0],y[0])>=0
    return x[0]*y[0]//S,x[1]*y[1]//S+1
def sq(x):return mul(x,x)
def div(x,y):
    assert x[0]>=0 and y[0]>0
    return x[0]*S//y[1],x[1]*S//y[0]+1
def root(x):
    assert x[0]>=0
    return isqrt(S*x[0]),isqrt(S*x[1])+1

for k in [4,5]:
    one,two,four=map(val,(1,2,4))
    s=div(root(sub(two,root(two))),two) if k==4 else div(sub(root(val(5)),one),four)
    c=root(sub(one,sq(s)))
    a=div(s,c)
    r=div(one,times(2,c))
    q=sub(root(sub(one,div(sq(a),four))),div(one,two))
    c3=sub(times(4,mul(c,sq(c))),times(3,c))
    assert c[0]>c3[1] and c3[0]>0
    v=add(sq(q),sq(r))
    b=times(2,mul(q,r))
    palette=[a,times(2,s),times(2,q),
             root(sub(v,mul(b,c))),root(sub(v,mul(b,c3))),
             root(add(v,mul(b,c3)))]
    if k==4:
        palette.append(div(val(3),val(10)))
    else:
        palette.append(div(sub(times(3,s),times(4,mul(s,sq(s)))),c))
    palette.sort()
    assert palette[0][0]>0
    for x,y in zip(palette,palette[1:]+[one]):
        assert x[1]<y[0] and y[1]<=2*x[0]
    print(2*k,'ranks in millionths',[(l//10**9,h//10**9+1)for l,h in palette])
