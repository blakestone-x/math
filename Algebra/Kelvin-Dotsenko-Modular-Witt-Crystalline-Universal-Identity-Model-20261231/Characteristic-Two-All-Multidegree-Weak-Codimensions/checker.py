#!/usr/bin/env python3
# Exact GF(2) all-word multidegree weak codimensions; no external packages.
def partitions(n, lo=1):
    if n==0:
        yield ()
        return
    for i in range(lo,n+1):
        for tail in partitions(n-i,i):
            yield (i,)+tail

def rank_add(basis,v):
    while v:
        j=v.bit_length()-1
        if j not in basis:
            basis[j]=v
            return
        v^=basis[j]

def check(d):
    # Coefficient bitset for each entry indexed by mixed-radix exponents.
    stride=[]; width=1
    for a in d:
        stride.append(width); width*=a+1
    N=sum(d)
    full={}; row={}; count=0
    limits=list(d)
    def rec(M,level):
        nonlocal count
        a,b,c,e=M
        if level==N:
            count+=1
            rank_add(full,a|(b<<width)|(c<<(2*width))|(e<<(3*width)))
            rank_add(row,a^b)
            return
        for i,q in enumerate(limits):
            if not q:continue
            sh=stride[i];limits[i]-=1
            # M * [[0,c_i],[c_i,1]], with bit shift = multiply by c_i.
            rec((b<<sh,(a<<sh)^b,e<<sh,(c<<sh)^e),level+1)
            limits[i]+=1
    rec((1,0,0,1),0)
    expected=width-N
    assert len(full)==len(row)==expected,(d, len(full),len(row),expected)
    return count,expected

words=0;cases=0;sumrank=0
for N in range(9):
    for d in partitions(N):
        c,r=check(d)
        words+=c;cases+=1;sumrank+=r
for d in [(3,3,3),(4,3,2),(2,2,2,2,1),(5,3,2),(4,4,2),(3,3,2,2)]:
    c,r=check(d);words+=c;cases+=1;sumrank+=r
print('PASS',cases,'multidegrees;',words,'distinct multiset words;',sumrank,'sum of exact ranks')

