#!/usr/bin/env python3
"""Supplementary finite integer replay; not needed for the proof."""
from math import gcd, isqrt

def primes_to(n):
    arr = bytearray(b"\1")*(n+1)
    arr[:2] = b"\0\0"
    for p in range(2,isqrt(n)+1):
        if arr[p]:
            arr[p*p:n+1:p] = b"\0"*(((n-p*p)//p)+1)
    return [p for p in range(2,n+1) if arr[p]]

def augment(k, modulus, residue, p):
    assert gcd(modulus,p)==1
    k += ((residue-k)*pow(modulus,-1,p)%p)*modulus
    return k, modulus*p

def good(r,s,k,a):
    return all(gcd(k+a,-r*a+(r+s)*t)==1 for t in range(a+1))

def construct(r,s,A):
    R=r+s
    k,M=0,R
    primes=primes_to(s*A+R)
    for p in primes:
        if (s*R)%p:
            k,M=augment(k,M,-R*pow(s,-1,p)%p,p)
    e=1 if r==1 else (2 if s-r==1 else None)
    if e is not None:
        q=next(p for p in primes if s%p==0)
        k,M=augment(k,M,-e%q,q)
    return k+M

def main():
    pairs=constructions=shift_checks=0
    for s in range(2,33):
        for r in range(1,s):
            if gcd(r,s)!=1 or (r,s)==(1,2): continue
            pairs+=1
            for A in (1,2,3,5,8,13,21):
                k=construct(r,s,A)
                assert k%(r+s)==0
                for a in range(A+1):
                    assert not good(r,s,k,a),(r,s,k,a)
                    shift_checks+=1
                constructions+=1
    for k in range(2,501,2):
        assert good(1,1,k,1) and not good(1,1,k,0)
    for k in range(3,501,3):
        assert not good(1,2,k,0)
        assert good(1,2,k,1)==(k%2==0)
        assert good(1,2,k,2)==(k%2==1)
    print(f"PASS: {pairs} negative coprime pairs, {constructions} CRT constructions, {shift_checks} direct gcd shift checks, 416 positive-case lengths.")
if __name__=='__main__': main()
