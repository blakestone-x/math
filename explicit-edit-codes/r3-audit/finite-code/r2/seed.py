"""Reversible first-dependence codec. Exhaustive reduced-parameter test.

Use the AES irreducible polynomial for a public GF(256) polynomial basis.
A two-bit witness identifies a pair of independent binary vectors.
"""
from functools import lru_cache
from collections import Counter
a,p,r,R=8,4,2,2
D=r*R
ell=(D-1).bit_length()
d=(p-1).bit_length()
assert a==D+ell+d
def mul(x,y):
    s=0
    while y:
        if y&1:s^=x
        x=(x<<1)^(0x11b if x&128 else 0)
        y>>=1
    return s
M=[[mul(i,j) for j in range(256)] for i in range(256)]
inv=[None]+[row.index(1) for row in M[1:]]
def trim(c):
    while c and not c[-1]:c.pop()
    return tuple(c)
def div(x,y):
    x=list(x)
    q=[0]*max(0,(len(x)-len(y)+1))
    while len(x)>=len(y):
        i=len(x)-len(y)
        f=q[i]=M[x[-1]][inv[y[-1]]]
        for j,b in enumerate(y): x[i+j]^=M[f][b]
        trim(x)
    return trim(q),trim(x)
def gcd(x,y):
    while y:x,y=y,div(x,y)[1]
    return tuple(M[inv[x[-1]]][v] for v in x)
def plus(f,g):
    return trim([x^y for x,y in zip(f+(0,)*max(0,len(g)-len(f)),g+(0,)*max(0,len(f)-len(g)))])
def square(t,f):
    return div(trim([b for x in t for b in (M[x][x],0)]),f)[1]
def value(f,x):
    v=0
    for c in reversed(f):v=M[x][v]^c
    return v
@lru_cache(None)
def roots(f):
    assert f
    X=(0,1)
    t=X
    for _ in range(a):t=square(t,f)
    z=gcd(plus(t,X),f)
    factors=[z] if len(z)>1 else []
    for i in range(a):
        new=[]
        for u in factors:
            if len(u)==2:new.append(u);continue
            trace=()
            t=(0,1<<i)
            for _ in range(a):
                trace=plus(trace,t)
                t=square(t,u)
            h=gcd(u,trace)
            k,rem=div(u,h)
            assert not rem
            new.extend(v for v in (h,k) if len(v)>1)
        factors=new
    assert all(len(v)==2 and v[-1]==1 for v in factors)
    result=sorted(v[0] for v in factors)
    assert result==[x for x in range(256) if value(f,x)==0]
    return result
def bits(n,l):
    assert 0<=n<1<<l
    return format(n,'0%db'%l) if l else ''
def parity(x):return x.bit_count()%2
def write_free(b,rows):
    return ''.join(str((b>>i)&1) for i in range(a) if i not in rows)
def solve(text,rows):
    chars=iter(text)
    b=sum(int(next(chars))<<i for i in range(a) if i not in rows)
    for i in sorted(rows):
        mask,_=rows[i]
        b^=parity(mask&b)<<i
    return b
families=[(5,11),(10,15),(4,2),(7,8)]
def polys(i):
    return [trim([((f>>k)&1)<<j for k in range(p)]) for f in families[i] for j in range(r)]
def combine(i,used):
    g=()
    for j,f in enumerate(polys(i)):
        if (used>>j)&1:g=plus(g,f)
    return g
@lru_cache(None)
def profile(i,x):
    piv={}
    forms=[]
    for f in polys(i):
        c=value(f,x)
        forms.append(sum((M[c][1<<b]&1)<<b for b in range(a)))
    for j,y in enumerate(forms):
        used=1<<j
        while y:
            hi=y.bit_length()-1
            if hi not in piv:
                piv[hi]=(y,used)
                break
            y^=piv[hi][0];used^=piv[hi][1]
        else:
            return forms,piv,used
    return forms,piv,0
def encode(i,x,b):
    fs,rows,used=profile(i,x)
    assert not any(parity(mask&b) for mask in fs)
    hdr=bits(i,D-2)
    s=len(rows)
    if used:
        g=combine(i,used)
        enc=hdr+'1'+bits(s,ell)+bits(used^(1<<s),s)+bits(roots(g).index(x),d)
    else:
        enc=hdr+'0'+bits(x,a)
    return enc+write_free(b,rows)
def decode(text):
    i=int(text[:2],2)
    if text[2]=='0':
        x=int(text[3:11],2)
        rem=text[11:]
    else:
        s=int(text[3:5],2)
        used=int('1'+text[5:5+s],2)
        g=combine(i,used)
        x=roots(g)[int(text[5+s:7+s],2)]
        rem=text[7+s:]
    fs,rows,used=profile(i,x)
    assert len(rem)==a-len(rows)
    b=solve(rem,rows)
    assert encode(i,x,b)==text
    return i,x,b
def main():
    counts=Counter()
    results=set()
    failed=set()
    for x in range(256):
        for b in range(256):
            for i in range(4):
                fs,rows,used=profile(i,x)
                if any(parity(f&b) for f in fs):continue
                enc=encode(i,x,b)
                assert len(enc)==2*a-1 and enc not in results
                results.add(enc)
                failed.add((x,b))
                assert decode(enc)==(i,x,b)
                counts[len(rows)]+=1
    assert 0 in counts and D in counts
    assert roots((0,0,1))==[0] and roots((0,1,1))==[0,1]
    print("First dependency index (4 if full rank) and counts",sorted(counts.items()))
    print("All field seeds",256**2,"distinct failed seeds",len(failed))
    print("All witness-seed triples",len(results),"unique 15-bit encodings")
    print("Polynomials checked against exhaustive roots",roots.cache_info().currsize)
if __name__=='__main__':main()
