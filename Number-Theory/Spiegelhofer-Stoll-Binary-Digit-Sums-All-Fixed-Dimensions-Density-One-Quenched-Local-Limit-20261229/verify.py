#!/usr/bin/env python3
'''Exact integer checks of the favorable-block phase differences, not a proof substitute.'''
checks=0
for m in range(1,65):
    r=(m+1).bit_length()
    a=m.bit_length()
    B=r+a+2
    for j in range(1,m+1):
        W=(1<<r)*((1<<a)-j)
        Wp=(1<<r)*((1<<(a+1))-j)
        assert 0<=W<Wp<1<<B
        for ell in range(1,m+1):
            for kappa in range(ell):
                for carry in (0,1):
                    beta=(ell<<r)+kappa
                    x=W+beta+carry
                    xp=Wp+beta+carry
                    assert x>>B==xp>>B==0
                    g=x.bit_count()-W.bit_count()
                    gp=xp.bit_count()-Wp.bit_count()
                    assert gp-g==-(ell>=j),(m,j,ell,kappa,carry)
                    checks+=1
# Direct exact finite carry/variance identities by enumeration of all low inputs.
var_checks=0
for K in range(1,10):
    mask=(1<<K)-1
    for t in range(1<<K):
        numerator=sum((((n+t)&mask).bit_count()-n.bit_count())**2 for n in range(1<<K))
        # Sum over bit mismatch probabilities, multiplied by 2^K.
        expected=0
        for i in range(K):
            lower=t&((1<<i)-1)
            count=(1<<i)-lower if t>>i&1 else lower
            expected+=count<<(K-i)
        assert numerator==expected,(K,t,numerator,expected)
        var_checks+=1
print('PASS exact favorable-block coordinate checks:',checks)
print('PASS exact finite martingale variance checks:',var_checks)
