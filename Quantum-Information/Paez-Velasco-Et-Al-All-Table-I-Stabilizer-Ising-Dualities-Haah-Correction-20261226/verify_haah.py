# F4 encoding 0, 1, w, 1+w by 0,1,2,3.
M = ((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
inv = (0,1,3,2)
def trim(a):
    while a and a[-1] == 0: a.pop()
    return a
def mul(a,b):
    if not a or not b: return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] ^= M[x][y]
    return trim(c)
def rem(a,b):
    a=trim(a[:])
    while len(a)>=len(b):
        j=len(a)-len(b)
        z=M[a[-1]][inv[b[-1]]]
        for i,y in enumerate(b): a[i+j] ^= M[z][y]
        trim(a)
    return a
def gcd(a,b):
    while b: a,b=b,rem(a,b)
    return [M[x][inv[a[-1]]] for x in a]
def powmod(a,n,h):
    r=[1]
    while n:
        if n&1: r=rem(mul(r,a),h)
        a=rem(mul(a,a),h); n//=2
    return r
h=[1,0,0,1,0,1]
ps=[]
for c in (1,2,3):
    assert powmod([1,c],341,h)==[1]
    p=[1]
    for _ in range(341): p=mul(p,[1,c])
    p[0]^=1
    ps.append(trim(p))
g=gcd(gcd(ps[0],ps[1]),ps[2])
assert len(g)-1==61
assert set(g)<= {0,1}
assert [i for i,x in enumerate(g) if x]==[1,4,7,10,13,16,19,22,31,34,40,46,49,58,61]

print('PASS: exact F4 witness degree 61, log2 GSD 242')
