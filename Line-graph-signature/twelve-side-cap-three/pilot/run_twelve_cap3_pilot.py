#!/usr/bin/env python3
"""Exact rank-20 q7 order-12 transfer pilot; only four specified roots."""
from hashlib import sha256
from pathlib import Path
import os,resource,re,subprocess,sys

SEED='5072590993ab7e17da0056845cc3830ca372768d5eb82aaf7b3fea11871d1197'
CPP='1b3dac0479688bfb54eb5b5b15eaefb4bb608815d56b7343dadd07515aacad2f'
PICKS=tuple(1668*i//4 for i in range(4))
assert PICKS==(0,417,834,1251)

def sha(b):return sha256(b).hexdigest()

def atomic(p,x):
    f=p.with_name(p.name+f'.{os.getpid()}.tmp')
    with f.open('xb') as w:
        w.write(x);w.flush();os.fsync(w.fileno())
    os.replace(f,p)

def guard():
    resource.setrlimit(resource.RLIMIT_AS,(180*2**20,180*2**20))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))

def freeze(path):
    x=path.read_bytes();assert sha(x)==SEED
    lines=x.decode('ascii').splitlines()
    assert lines[0]=='catalog 12 size 365' and len(lines)==366
    n=0;roots=[]
    for sid,line in enumerate(lines[1:]):
        m=re.fullmatch(r'seed (\d+) aut (\d+) forced (\d+) : (.*)',line)
        assert m and int(m[1])==sid
        E=tuple(tuple(map(int,j.split('-'))) for j in m[4].split())
        assert len(E)==18 and all(0<=a<b<12 for a,b in E)
        assert all(sum(j in e for e in E)==3 for j in range(12))
        for i,(a,b) in enumerate(E):
            r=E[:i]+E[i+1:]
            if len(set(r))!=17:continue
            if n in PICKS:
                row=(f'root {n} {sid} {i} {a} {b} '+' '.join(f'{u}-{v}' for u,v in r)+'\n').encode('ascii')
                roots.append(((n,sid,i),row))
            n+=1
    assert n==1668 and tuple(j[0] for j,_ in roots)==PICKS
    return roots

def validate(x,meta):
    z=x.decode('ascii').splitlines()
    assert len(z) in (5,11)
    for i,t in enumerate(z[:4]):
        a=t.split()
        assert a[:4]==['q7','path','external',str(i)] and len(a)==12
    m=re.fullmatch(r'root (\d+) seed (\d+) completion-link (\d+) exact3 680 pass (\d+) fail (\d+) min-gain (-?\d+) full-DSU 680 endpoint-perfect 3 fold ([0-9a-f]{16})',z[-1])
    assert m and tuple(map(int,m.groups()[:3]))==meta
    P,B,M=map(int,m.groups()[3:6]);assert P+B==680 and ((M>=1)==(B==0))
    if B:
        assert len(z)==11 and z[4].startswith('first unsuccessful profile ') and z[5].startswith('literal edges ')
        for i,t in enumerate(z[6:10]):
            a=t.split()
            assert a[:2]==['target',str(i)] and len(a)==10
    else:
        assert len(z)==5
    return P,B,M,m[7]

def main(src,seed,out):
    assert sha(src.read_bytes())==CPP
    R=freeze(seed)
    out.mkdir(exist_ok=False)
    rows=b''.join(j for _,j in R)
    atomic(out/'roots.txt',rows)
    plan=('shard root seed deletion exact3 sha\n'+''.join(f'{i} '+ ' '.join(map(str,meta))+f' 680 {sha(row)}\n' for i,(meta,row) in enumerate(R))).encode('ascii')
    atomic(out/'plan.txt',plan)
    print('selected rows SHA',sha(rows),'plan SHA',sha(plan),flush=True)
    exe=out/'profile-checker'
    subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(src),'-o',str(exe)],check=True)
    allp=allb=0;mine=99
    rec=[]
    for i,(meta,row) in enumerate(R):
        path=out/f'shard-{i}.txt'
        inp=out/f'root-{i}.txt'
        atomic(inp,row)
        try:
            p=subprocess.run([str(exe.resolve()),str(i)],input=inp.read_bytes(),capture_output=True,check=False,preexec_fn=guard,timeout=50)
        except subprocess.TimeoutExpired as e:
            atomic(out/f'FAILED-{i}.txt',b'timeout\n'+(e.stdout or b'')+b'\n'+(e.stderr or b''))
            raise
        if p.returncode or p.stderr:
            atomic(out/f'FAILED-{i}.txt',f'exit {p.returncode}\n'.encode()+p.stdout+b'\n'+p.stderr)
            raise RuntimeError(f'failed shard {i}')
        x=p.stdout
        atomic(path,x)
        P,B,M,H=validate(x,meta)
        rec.append(f'{i} {meta[0]} 680 {P} {B} {M} {H} {sha(row)} {sha(x)}')
        allp+=P;allb+=B;mine=min(mine,M)
        print(f'root {meta[0]} pass {P} fail {B} min-gain {M}',flush=True)
    assert allp+allb==2720
    a=(f'seed12 SHA {SEED}\nchecker SHA {CPP}\nroot stream SHA {sha(rows)}\nplan SHA {sha(plan)}\n'
       +'shard root masks pass fail gain fold rows-sha output-sha\n'+'\n'.join(rec)+'\n'
       +f'four roots 2720 exact3 profiles q7-pass {allp} fail {allb} min-gain {mine} full-DSU 2720 endpoint-perfect 12\n'
       +'Fixed four-root order-twelve pilot only; local transfer failure is not a full graph counterexample.\n').encode('ascii')
    atomic(out/'aggregate.txt',a)
    print('aggregate SHA',sha(a),flush=True)
if __name__=='__main__':
    assert __debug__ and len(sys.argv)==4
    main(*map(Path,sys.argv[1:]))
