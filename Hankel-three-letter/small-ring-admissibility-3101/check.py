"""Validate all printed longest witnesses by division-free characteristic polynomials.
Usage: python3 check.py < replay.txt
The upper bound comes from the separate exhaustive verifier, not this script.
"""
import sys
from collections import Counter
from itertools import product
from math import comb

def require(condition):
    if not condition:
        raise ValueError("witness check failed")

def tables(name):
    # Operations are specified as (cardinality, one, addition table, product table).
    products = {
        "Z6": ("Z2", "Z3"), "F2^2": ("Z2", "Z2"),
        "F2^3": ("Z2", "F2^2"), "F4x2": ("F4", "Z2"),
        "D4x2": ("Z2", "D4"), "Z4x2": ("Z2", "Z4"),
        "F3^2": ("Z3", "Z3"),
    }
    if name in products:
        (q, i, a, m), (r, j, b, n) = map(tables, products[name])
        def combine(t, u):
            return [[t[x % q][y % q] + q*u[x // q][y // q]
                     for y in range(q*r)] for x in range(q*r)]
        return q*r, i + q*j, combine(a, b), combine(m, n)
    q = int(name[-1])
    if name.startswith("Z"):
        return (q, 1,
                [[(x+y) % q for y in range(q)] for x in range(q)],
                [[x*y % q for y in range(q)] for x in range(q)])
    a = [[0]*q for _ in range(q)]
    m = [[0]*q for _ in range(q)]
    # Basis table for 1,u,v in the six non-field constructions of degree 2 or 3.
    # For characteristic 4 the basis vectors have orders (4,2), with v=2.
    if name.startswith("R"):
        enc = lambda x,y: (x % 2) + 2*(y % 2) + 4*((x // 2) % 2)
        def dec(x):
            return (x % 2 + 2*(x // 4), (x // 2) % 2)
        for i, j in product(range(q), repeat=2):
            x, y = dec(i)
            z, w = dec(j)
            a[i][j] = enc(x+z, y+w)
            m[i][j] = enc(x*z + 2*int(name[1])*y*w, x*w + z*y)
    else:
        p = 3 if q == 9 else 2
        degree = 3 if q == 8 else 2
        powers = {
            "F4": [1,2,3], "F8": [1,2,4,3,6], "F9": [1,3,2],
            "D4": [1,2,0], "D9": [1,3,0], "N18": [1,2,4,0,0],
            "N08": [1,2,0,0,0],
        }[name]
        vec = [[x//p**k % p for k in range(degree)] for x in range(q)]
        def plus(x, y):
            return sum(p**k*((u+v) % p) for k,(u,v) in enumerate(zip(vec[x],vec[y])))
        for i, j in product(range(q), repeat=2):
            a[i][j] = plus(i, j)
            for k, l in product(range(degree), repeat=2):
                g = powers[k+l]
                if name == "N08" and (k,l) in [(0,2),(2,0)]:
                    g = 4
                for _ in range(vec[i][k]*vec[j][l]):
                    m[i][j] = plus(m[i][j], g)
    return q, 1, a, m

def check_word(word, ring):
    q, one, add, mul = ring
    neg = [row.index(0) for row in add]
    def dot(u,v):
        x = 0
        for a,b in zip(u,v):
            x = add[x][mul[a][b]]
        return x
    checks = 0
    for s in range(len(word)):
        coeff = [one]
        block = []
        for k in range((len(word)-s+1)//2):
            v = word[s+k:s+2*k]
            w = v
            tail = [one, neg[word[s+2*k]]]
            for j in range(k):
                tail.append(neg[dot(v,w)])
                if j+1 < k:
                    w = [dot(row,w) for row in block]
            coeff = [dot(tail[:i+1], reversed(coeff[:i+1])) if i<len(coeff)
                     else dot(tail[1:], reversed(coeff)) for i in range(k+2)]
            require(coeff[-1] != 0)
            checks += 1
            for row, b in zip(block, v):
                row.append(b)
            block.append(v + [word[s+2*k]])
    return checks

rows = [s.split() for s in sys.stdin if s.strip()]
totals = Counter()
infinite = Counter()
maxima = Counter()
checks = 0
searched = 0
for row in rows:
    label, representative, orbit = row[:3]
    ring = tables(label)
    totals[label] += int(orbit)
    if row[3] == "infinite":
        infinite[label] += int(orbit)
        x, y, z = map(int, representative)
        q, one, add, mul = ring
        require(q==9 and label!="Z9" and add[add[x][y]][z]==0)
        require(one in mul[add[x][add[y].index(0)]])
    else:
        length, count, population = map(int, row[3:6])
        word = list(map(int,row[6]))
        require(0 < count <= population and len(word)==length)
        require(set(word) <= set(map(int,representative)))
        maxima[label] = max(maxima[label], length)
        searched += population
        checks += check_word(word, ring)
require(len(rows)==157 and len(totals)==21)
for label, n in totals.items():
    require(n == comb(tables(label)[0]-1, 3))
require(dict(infinite)=={"F3^2":4, "D9":6, "F9":8})
require(searched==122264035)
print("rows",len(rows),"finite",len(rows)-3,"nonzero factors checked",checks)
for label in sorted(totals):
    print(label, "triples",totals[label],"successful",infinite[label],"finite max",maxima[label])
