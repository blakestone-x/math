"""Compile from source and compare exact integer certificates for A351871."""
import argparse
from collections import Counter,defaultdict
from math import gcd
from pathlib import Path
import os
import subprocess
import sys
import tempfile

ROOT=Path(__file__).resolve().parent
def lines(name):
    return (ROOT/name).read_text(encoding='ascii').splitlines()
def run(*args):
    return subprocess.check_output([str(a) for a in args],text=True).splitlines()
def build(tmp,name):
    src=ROOT/(name+'.cpp')
    if name=='small':
        raw=(ROOT/'cycles.cpp').read_text()
        assert raw.count('constexpr I MINR=65538;')==1
        src=Path(tmp)/'small.cpp'
        src.write_text(raw.replace('constexpr I MINR=65538;','constexpr I MINR=2;'))
    exe=Path(tmp)/(name+('.exe' if os.name=='nt' else ''))
    subprocess.run([os.environ.get('CXX','c++'),'-O3','-std=c++20',str(src),'-o',str(exe)],check=True)
    return exe

def literal(M):
    B=8*M*M
    S={(a,b):set(range(-B+(a+b)%2,B+1,2))
       for a in range(1,M+1) for b in range(1,M+1) if gcd(a,b)==1}
    out=[]
    for k in range(1000):
        u=sum(1 for Z in S.values() for w in Z if w-2 not in Z)
        out.append(f'{k} {len(S)} {u} {sum(map(len,S.values()))}')
        if not S:return out
        N=defaultdict(set)
        for (a,b),Z in S.items():
            for c in range(1,M+1):
                g,r=divmod(a+b,c)
                if r or g%2!=(a+b)%2:continue
                for w in Z:
                    v,t=divmod(g*g*b-w,g)
                    if not t and abs(v)<=B and v%2==(b+c)%2:
                        N[b,c].add(v)
        S=N
    raise ValueError('unresolved')

def slopes(P,N=33):
    def walk(a,b,i):
        if i==P:return int((a,b)==(A,B))
        return sum(walk(b,(a+b)//g,i+1) for g in range(1,a+b+1)
                   if (a+b)%g==0 and g%2==(a+b)%2)
    total=0
    for A in range(1,N+1,2):
        for B in range(1,N+1,2):
            if gcd(A,B)==1:total+=walk(B,1,1)
    return total

def depth(M):
    freq=Counter()
    def visit(a,b,x,y,k):
        freq[k]+=1
        if a*y==b*x:
            if a*b%2:visit(b,1,y,x//a+a+b,k+1)
            return
        for g in range(1,gcd(x+y,a+b)+1):
            if (x+y)%g or (a+b)%g or gcd(4,x,y)!=gcd(4,g):continue
            h=(a+b)//g; w=(x+y)//g+g
            if (h+w)%2:visit(b,h,y,w,k+1)
    for a in range(1,M+1,2):
        for b in range(1,M+1,2):
            if gcd(a,b)==1:
                for r in (0,2):visit(b,1,b*r,r+a+b,1)
    return 'depths '+' '.join(str(freq[j]) for j in range(1,1+max(freq)))

def finish():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('mode',nargs='?',default='controls',choices=['controls','intervals','directions','periods','quartic','all'])
    mode=ap.parse_args().mode
    if not __debug__:raise SystemExit('Enable Python assertions')
    with tempfile.TemporaryDirectory()as tmp:
        if mode in ('controls','all'):
            images=build(tmp,'images')
            quotients=build(tmp,'quotients')
            for m in (2,4,7,12):
                ref=literal(m)
                assert ref==run(images,m)==run(quotients,m)
            f=build(tmp,'forward');d=build(tmp,'determinant')
            for m in (1,3,11,51):
                r,s=run(f,m),run(d,m)
                assert r[:2]+r[-1:]==s and r[-1]==depth(m)
            small=build(tmp,'small')
            cases=run(small,3,6)
            assert [int(l.split()[5])for l in cases]==[slopes(p)for p in range(3,7)]==[1,2,2,5]
            print('Controls passed',flush=True)
        if mode in ('intervals','all'):
            ref=lines('layers.txt')
            assert len(ref)==211 and ref[-1]=='210 0 0 0'
            for name in ('images','quotients'):
                assert run(build(tmp,name),1024)==ref
                print('Verified',name,flush=True)
        if mode in ('directions','all'):
            ref=lines('directions.txt')
            assert len(ref[-1].split())==132
            assert run(build(tmp,'forward'),65536)==ref
            print('Verified forward',flush=True)
            assert run(build(tmp,'determinant'),65536)==ref[:2]+ref[-1:]
            print('Verified determinant',flush=True)
        if mode in ('periods','all'):
            ref=lines('periods.txt')
            assert [int(t.split()[0])for t in ref]==list(range(3,17))
            assert run(build(tmp,'cycles'),3,16)==ref
            print('Verified periods',flush=True)
        if mode in ('quartic','all'):
            assert run(sys.executable,'-B',ROOT/'quartic.py',3,15)==lines('quartic.txt')
            print('Verified quartic',flush=True)

if __name__=='__main__':finish()
