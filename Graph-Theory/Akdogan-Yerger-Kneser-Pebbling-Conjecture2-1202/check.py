from math import comb
assert 9**200 * 3**218 * 4**(218*600) * 2**(200*600) >= \
       400**200 * 4**218 * 9**(200*600)
assert 4**218 * 2**200 > 9**200
for t in range(55, 600):
    S = (t+1)*sum(2**(t+1-d)*comb(t,d//2)*
                  comb(t,(d+1)//2-1)
                  for d in range(1,t+2))
    c = 3*t//2+1 if t%2==0 else 3*(t+1)//2
    B = S//c+1
    n = comb(2*t+1,t)
    h = n.bit_length()-1
    assert 200**200*B**200 <= 9**200*n**218*h**109, t
print("PASS: tail and all 545 finite inequalities")
