"""Compare the optimized C++ carry test with a direct big-integer decoder."""
from random import Random
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
rng=Random(830071)
# No access to the true word here. Test the rounded observed pair.
def direct(x, y, b):
    for _ in range(30):
        a, c = x % b, y % b
        if a==b-1: a=-1
        if c==b-1: c=-1
        if (a,c) not in {(-1,0),(-1,1),(0,-1),(0,0),(0,1),(1,-1),(1,0)}:
            return False
        x, y=(x-a)//b,(y-c)//b
    return x==y==0

cases, expected=[],[]
for base in (6,7,8,64,4096):
    for _ in range(2000):
        l, c, r = (rng.getrandbits(30) for _ in range(3))
        i, j = (rng.randrange(rng.choice([2,10,13000])) for _ in range(2))
        def value(bits):
            return sum(base**k for k in range(30) if (bits>>k)&1)
        cases.append(f"{l} {c} {r} {i} {j} {base}\n")
        expected.append(direct(value(c)-value(l)+i,value(r)-value(c)+j,base))

code = r'''
#define main street_replay
#include "streets.cpp"
#undef main
#include <iostream>
int main(){
    uint64_t m,b,p;
    int l,r,B;
    while(std::cin>>m>>b>>p>>l>>r>>B)
        std::cout << valid(l,r,m,b,p,B);
}
'''
with TemporaryDirectory() as d:
    exe = str(Path(d)/'decoder')
    run(['g++','-O2','-std=c++17','-I',str(Path(__file__).resolve().parent),
         '-x','c++','-','-o',exe],input=code,text=True,check=True)
    result = run([exe], text=True, capture_output=True, check=True, input=''.join(cases))
    assert result.stdout == ''.join('1' if v else '0' for v in expected)
print("Direct integer checks",len(expected),"accepted",sum(expected),"mismatches 0")
