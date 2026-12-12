"""Independent lower-bound check via isl. Place beside digits.txt and carries.txt.
Requires Python 3.10+ and the isl integer-set C library. Run python3 isl.py.
"""
import ctypes as C
from ctypes.util import find_library
from itertools import combinations
from pathlib import Path
from sys import argv

root = Path(__file__).resolve().parent
P = C.c_void_p
lib = C.CDLL(find_library('isl') or 'libisl.so.23')
def extern(name, result, *types):
    f = getattr(lib, 'isl_' + name)
    f.argtypes, f.restype = types, result
    return f

ctx = extern('ctx_alloc', P)()
parse = extern('set_read_from_str', P, P, C.c_char_p)
subtract = extern('set_subtract', P, P, P)
empty = extern('set_is_empty', C.c_int, P)
free = extern('set_free', None, P)
dump = extern('set_dump', None, P)
digits = 'i j k l w'.split()

def rows(name):
    for line in (root / name).read_text().splitlines()[1:]:
        yield list(map(int, line.split()))

def read(conditions):
    text = '{ [n,i,j,k,l,w] : ' + ' and '.join(conditions) + ' }'
    s = parse(ctx, text.encode())
    if not s:
        raise ValueError(text)
    return s

def parameters(h):
    b = h + 1
    t = b // 2
    u = h*b + 1
    v = (b**3 if h%2 else b*(u+1)) // 2
    z = v - t*u - t*b
    A,B,D,E = [(5,8,7,6),(5,7,7,9),(4,10,6,4),(7,5,9,3),(6,6,8,8),(6,6,8,6)][h%6]
    X = (2*h**4 + A*h**3+B*h*h+D*h+E)//6
    L,rest = divmod(X,v)
    K,rest = divmod(rest,u)
    J,I = divmod(rest,b)
    return b,t,z,I,J,K,L

def offsets(h, rule):
    b,t,z,I,J,K,L = parameters(h)
    a,d,c,e = rule
    return (a*b+d+c*z+e*I, -a+d*h+c*t+e*J, -d+c*t+e*K, -c+e*L, -e)

def line(x,step):
    return f'({x}+{step}n)' if step >= 0 else f'({x}{step}n)'

def check(H, row, rules):
    h = line(H,30)
    b,t,z,I,J,K,L = parameters(H)
    target = [line(x,y) for x,y in zip(row[4::-1],row[:4:-1],strict=True)]
    less = '0=1'
    for var, bound in zip(digits, target):
        less = f'({var}<{bound} or ({var}={bound} and {less}))'
    remain = read(['n>=0','w>=1',less, f'0<=i<={h}',f'0<=j<={h}',f'0<=k<={line(t,15)}',f'0<=l<={line(L,20)}'])
    for rule in rules:
        base = offsets(H,rule)
        later = offsets(H+30,rule)
        coeffs = [f'({v}+{line(x,y-x)})' for v,x,y in zip(digits,base,later)]
        conditions = []
        # Equivalently, every subset sum belongs to [1-h,h].
        for size in range(1,6):
            for subset in combinations(coeffs,size):
                conditions.append(f'1-{h}<=' + '+'.join(subset) + f'<={h}')
        remain = subtract(remain,read(conditions))
        if not remain:
            raise RuntimeError(('isl error', rule))
    if empty(remain) != 1:
        dump(remain)
        raise RuntimeError(('uncovered', H))
    free(remain)
    print(f'H={H}: {len(rules)} rewritings, no uncovered integer points.',flush=True)

if __name__ == '__main__':
    rules = [[],[]]
    for parity,e,c,*pairs in rows('carries.txt'):
        rules[parity].extend((a,d,c,e) for a,d in zip(pairs[::2],pairs[1::2],strict=True))
    data = {H:row for H,*row in rows('digits.txt')}
    if set(data)!=set(range(22,52)):
        raise ValueError('missing residue')
    for H in map(int,argv[1:]) if len(argv)>1 else data:
        check(H,data[H],rules[H%2])
    extern('ctx_free',None,P)(ctx)
