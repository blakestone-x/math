"""Finite word and availability checks, not a proof of surjectivity."""
from itertools import permutations
from math import gcd

def word(x,b):
    ret=[]
    while x:
        ret.append(x%b)
        x//=b
    return tuple(reversed(ret))

def legal(s,x,b):
    u,v=word(x,b),word(s+x,b)
    return any(v[i:i+len(u)]==u for i in range(len(v)-len(u)+1))

def next_term(s,used,b):
    # A word longer than the sum x+s would be impossible. If x occurs
    # with a trailing digit, (b-1)x <= s. If it is a suffix, s is
    # a nonzero multiple of b^len(x) > x, so again x < s.
    return next((x for x in range(1,s+1) if x not in used and legal(s,x,b)),None)

steps=stalls=prefixes=internal=arith=0
for b in range(2,9):
    for a,c in permutations(range(1,b+3),2):
        used={a,c};s=a+c
        for i in range(28):
            x=s//(b-1)
            if x>max(a,c,2*b):
                assert x not in used and legal(s,x,b)
                prefixes+=1
            z=next_term(s,used,b)
            if z is None:
                assert x<=max(a,c,2*b)
                stalls+=1
                break
            assert z not in used
            used.add(z);s+=z;steps+=1
    for d in (2,3,5,7):
        D=b**d-1
        for r in range(1,2*d):
            if r!=d:
                assert gcd(b**r-1,D)==b-1
                arith+=1
        for h in range(d+1,d+5):
            for y in range(b**h//b+1,b**h, max(1,b**h//90)):
                x=y//D
                if b**(h-d-1)<=x<b**(h-d) and y+x<b**h:
                    assert legal(2*b**h+y,x,b)
                    internal+=1
assert next_term(3,{1,2},3) is None
print('PASS:',steps,'greedy choices;',stalls,'stalls;',prefixes,'large-prefix checks;')
print(internal,'internal-word checks;',arith,'Mersenne gcd checks.')
