"""Alternative reversible repeat-removal and toy buffer checks.
These are component tests, not an implementation of full catalogue generation.
Run with python3 selfcheck.py. No external dependencies.
"""
from itertools import product
from random import Random

RNG = Random(72)

def ceil_log(n,q):
    a=0
    while q**a < n: a+=1
    return a

def digits(x,n,q):
    assert 0<=x<q**n
    return tuple((x//q**i)%q for i in reversed(range(n)))

def value(w,q):
    z=0
    for x in w:
        z=z*q+x
    return z

def compress(w,q,n):
    e=ceil_log(n,q)
    h=2*e+2
    m=len(w)
    while True:
        seen={}
        for j in range(len(w)-h+1):
            v=w[j:j+h]
            if v in seen:
                i=seen[v]
                w=(1,)+digits(i,e,q)+digits(j,e,q)+w[:j]+w[j+h:]
                break
            seen[v]=j
        else: break
    d=m-len(w)
    if d<h+4:
        ans=w+(0,)*d
        side=d
    else:
        z=(1,)
        for ctr in range(n):
            z+=(0,)*(h+1)+(1,)+digits(ctr,e,q)+(1,)
            if len(z)>=d: break
        ans=w+z[:d]
        side=None
    k=6*h
    assert len(ans)==m
    assert len({ans[j:j+k] for j in range(m-k+1)})==max(m-k+1,0)
    return ans,side

def decompress(ans,side,q,n):
    e=ceil_log(n,q)
    h=2*e+2
    if side is None:
        j=next(i for i in range(len(ans)) if ans[i:i+h+1]==(0,)*(h+1))
        w=ans[:j-1]
    else:
        w=ans[:len(ans)-side]
    while w[0]==1:
        i,j=value(w[1:1+e],q),value(w[1+e:h-1],q)
        y=w[h-1:]
        z=list(y[:j])
        for c in range(h):
            z.append(z[i+c])
        w=tuple(z)+y[j:]
    assert w[0]==0
    return w

def core(tail,q,m,n):
    raw=(0,)+digits(value((1,)+tail,2),m-1,q)
    return compress(raw,q,n)

def inverse_core(x,side,q,n):
    raw=decompress(x,side,q,n)[1:]
    j=value(raw,q)
    return digits(j,j.bit_length(),2)[1:]

def witness(x,p):
    # A single nonzero toy column, including deterministic x-dependent pivot.
    v=[(sum((j+1)*a for j,a in enumerate(x[i::p]))+i)%2 for i in range(p)]
    if not any(v): v[0]=1
    return v

def bad_certificate(H,x,p):
    v=witness(x,p)
    i=v.index(1)
    rows=H[:p],H[p:]
    if any(sum(a*b for a,b in zip(v,row))%2 for row in rows):
        return None
    return tuple(b for row in rows for j,b in enumerate(row) if j!=i)

def extract(C,x,p):
    v=witness(x,p)
    i=v.index(1)
    z=()
    for row in [C[:p-1],C[p-1:]]:
        y=row[:i]+(0,)+row[i:]
        pivot=sum(a*b for a,b in zip(v,y))%2
        z+=y[:i]+(pivot,)+y[i+1:]
    return z

def roundtrip(payload,p,q,m,n):
    S=2*p
    b=(0,)+payload
    steps=0
    while len(b)>S:
        x,side=core(b[S:],q,m,n)
        cert=bad_certificate(b[:S],x,p)
        if cert is None: break
        b=(1,)+cert+b[S:]
        steps+=1
    terminal=len(b)==S
    z=b[:S] if terminal else b[:S]+inverse_core(x,side,q,n)
    while z[0]:
        tail=z[S-1:]
        previous_x,_=core(tail,q,m,n)
        z=extract(z[1:S-1],previous_x,p)+tail
    assert z==(0,)+payload
    return steps,terminal

if __name__=='__main__':
    profiles=set()
    reps=0
    for q in (2,3,5):
        for m in (95,181,257,401):
            n=m+17
            for g in range(100):
                period=RNG.randrange(1,m+1) if g else 1
                v=tuple(RNG.randrange(q) for i in range(period))
                w=(0,)+tuple(v[j%period] for j in range(m-1))
                x,side=compress(w,q,n)
                assert w==decompress(x,side,q,n)
                profiles.add(side)
                reps+=1
    print('repeat preprocessing', reps, 'cases including long padding',None in profiles)
    steps=[]
    for q,m in [(2,4),(3,4),(2,5)]:
        p=3
        n=m+40
        msg=2*p+(q**(m-1)).bit_length()-3
        for payload in product((0,1), repeat=msg):
            steps.append(roundtrip(payload,p,q,m,n))
    print('toy exhaustive buffers',len(steps),'terminal',sum(v for _,v in steps),'max retries',max(t for t,_ in steps))
    assert any(v for _,v in steps)
    for q in (2,3,5):
        n=500
        m=225
        p=6
        msg=2*p+(q**(m-1)).bit_length()-3
        for g in range(200):
            payload=tuple(RNG.randrange(2) for _ in range(msg))
            roundtrip(payload,p,q,m,n)
    print('600 long buffer inversions passed')
