"""Systematic distance-five generalized Reed-Solomon carrier over GF(4096)."""

from functools import reduce
from operator import xor

BITS=12
Q=1<<BITS
SYMS=248
DATA=SYMS-4
K=DATA*BITS

def primitive_table():
    # Find a degree-12 modulus for which X generates all nonzero elements.
    for poly in range(Q+1,2*Q,2):
        z=1
        logs=[-1]*Q
        powers=[]
        while z!=0 and logs[z]<0:
            logs[z]=len(powers)
            powers.append(z)
            z<<=1
            if z>=Q:
                z^=poly
        if z==1 and len(powers)==Q-1:
            return poly,logs,powers+powers
    raise ArithmeticError("no primitive polynomial")

MOD,LOG,EXP=primitive_table()
def mul(a,b):
    return EXP[LOG[a]+LOG[b]] if a and b else 0
def ratio(a,b):
    if not b:
        raise ValueError("zero denominator")
    return EXP[LOG[a]+Q-1-LOG[b]] if a else 0
def dot(row,word):
    return reduce(xor,(mul(a,b) for a,b in zip(row,word)),0)
def columns():
    for t in range(1,SYMS+1):
        yield (1,t,mul(t,t),mul(t,mul(t,t)))
MATRIX=tuple(zip(*columns()))

def left_inverse():
    mat=[list(r[DATA:])+[int(i==j) for j in range(4)] for i,r in enumerate(MATRIX)]
    for i in range(4):
        if not mat[i][i]:
            raise ArithmeticError("singular minor")
        mat[i]=[ratio(v,mat[i][i]) for v in mat[i]]
        for j in range(4):
            if i!=j:
                mat[j]=[v^mul(mat[j][i],u) for v,u in zip(mat[j],mat[i])]
    return tuple(tuple(r[4:]) for r in mat)
INVERSE=left_inverse()

def syndrome(word):
    return tuple(dot(r,word) for r in MATRIX)
def encode(data):
    if len(data)!=K or not set(data)<={"0","1"}:
        raise ValueError("bad data block")
    v=[int(data[i:i+BITS],2) for i in range(0,K,BITS)]
    rhs=syndrome(v)
    return v+[dot(row,rhs) for row in INVERSE]

def quadratic(s,times=mul):
    """Homogeneous locator polynomials. The verifier also evaluates these symbolically."""
    d,e,f,g=s
    return (times(e,e)^times(d,f),times(e,f)^times(d,g),times(f,f)^times(e,g))

def locate(s):
    """Sparse syndrome inverse, with one-based locators."""
    d,e,f,g=s
    if not any(s):
        return ()
    det,un,vn=quadratic(s)
    if not det:
        a=ratio(e,d)
        if not 1<=a<=SYMS:
            raise ValueError("bad single locator")
        return ((a,d),)
    u=ratio(un,det)
    v=ratio(vn,det)
    if not u:
        raise ValueError("no two distinct locators")
    # The two roots sum to u. Check the smaller root first.
    a=next((a for a in range(1,SYMS+1) if mul(a,a^u)==v),None)
    if a is None or not 1<=(a^u)<=SYMS:
        raise ValueError("missing root")
    b=a^u
    x=ratio(e^mul(d,b),u)
    return ((a,x),(b,x^d))

def decode(word):
    if len(word)!=SYMS or any(not 0<=z<Q for z in word):
        raise ValueError("bad carrier")
    v=list(word)
    for j,value in locate(syndrome(v)):
        v[j-1]^=value
    if any(syndrome(v)):
        raise ValueError("outside carrier radius")
    return "".join(f"{z:012b}" for z in v[:DATA])
