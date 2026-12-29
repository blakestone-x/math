#!/usr/bin/env python3
"""Exact reservoir-width and inverse-bijection checks; no third-party dependencies."""
from itertools import permutations
from math import factorial

def direct_widths(p):
    n=len(p)
    left=[max(p[:i+1]) for i in range(n)]
    right=[max(p[i:]) for i in range(n)]
    widths=[]
    run=0
    for i,h in enumerate(p):
        if min(left[i],right[i])>h:
            run+=1
        elif run:
            widths.append(run); run=0
    if run:
        widths.append(run)
    return sorted(widths)

def cycles(p):
    m=p.index(len(p))
    out=[]
    for color,word in enumerate((p[:m],p[m+1:][::-1])):
        block=[]
        for x in word:
            if not block or x>block[0]:
                if block:
                    out.append((color,tuple(block)))
                block=[x]
            else:
                block.append(x)
        if block:
            out.append((color,tuple(block)))
    return tuple(out)

def invert(c,n):
    words=[]
    for color in (0,1):
        blocks=sorted((b for side,b in c if side==color),key=lambda b:b[0])
        words.append(tuple(x for b in blocks for x in b))
    return words[0]+(n,)+words[1][::-1]

def recurrence(n,previous,second_previous):
    out=[0]*(n//2+2)
    for i,v in enumerate(previous):
        out[i]+=n*v
    for i,v in enumerate(second_previous):
        out[i]-=2*(n-2)*v
        out[i+1]+=2*(n-2)*v
    while len(out)>1 and not out[-1]:
        out.pop()
    return out

total=0
previous=[1]
second_previous=[0]
for n in range(1,10):
    hist=[0]*((n-1)//2+1)
    for p in permutations(range(1,n+1)):
        actual=direct_widths(p)
        c=cycles(p)
        assert invert(c,n)==p
        assert actual==sorted(len(b)-1 for _,b in c if len(b)>1)
        hist[len(actual)]+=1
    assert sum(hist)==factorial(n)
    if n>=2:
        expected=recurrence(n,previous,second_previous)
        assert hist==expected,(n,hist,expected)
        second_previous,previous=previous,hist
    total+=sum(hist)
    print(n,sum(hist),hist)
print("Total permutations checked:",total)

