"""Independent exact balanced tripartite color-word count. Python standard library."""
from functools import lru_cache
from math import factorial
from fractions import Fraction

def word_count(m):
    @lru_cache(None)
    def dp(a,b,c,last):
        if a+b+c == 0:
            return int(last != 0)
        rem = [a,b,c]
        total = 0
        for j in range(3):
            if j != last and rem[j]:
                nxt = rem.copy()
                nxt[j] -= 1
                total += dp(*nxt,j)
        return total
    # Fix initial color 0 and multiply by 3 for symmetry.
    return 3 * dp(m-1,m,m,0)

for m in [5,10,20,30,50]:
    n = 3*m
    w = word_count(m)
    ratio = Fraction(w*factorial(m)**3*3**n, factorial(n)*2**n)
    print(m,w,format(float(ratio),'.12f'))
