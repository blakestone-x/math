#!/usr/bin/env python3
"""Pin order-eight roots, then execute only the heavy local profiles."""
from hashlib import sha256
from pathlib import Path
import os,sys,re,resource,subprocess

SEED_SHA='8880883a0925e30c6c738d035591c6e69434a2da51b3b295dcc53246fc0b3a15'
CHECKER_SHA='ff90d25886ef1196a9c6f6e0b6fc4e5f1d90f06ddad5d0fab38744c8964bf8ac'
COUNTS=(165,55)
FNV=0xcbf29ce484222325

def sha(data):return sha256(data).hexdigest()

def atomic(name,b):
    tmp=name.with_name(name.name+f'.tmp-{os.getpid()}')
    with tmp.open('xb') as o:
        o.write(b);o.flush();os.fsync(o.fileno())
    os.replace(tmp,name)

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*2**20,180*2**20))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))

def roots(seed):
    b=seed.read_bytes()
    assert sha(b)==SEED_SHA
    lines=b.decode('ascii').splitlines()
    assert len(lines)==17 and lines[0]=='catalog 8 size 16'
    R=[]
    for sid,line in enumerate(lines[1:]):
        m=re.fullmatch(r'seed (\d+) aut (\d+) forced (\d+) : (.*)',line)
        assert m and int(m[1])==sid
        E=tuple(tuple(map(int,link.split('-'))) for link in m[4].split())
        assert len(E)==12 and all(0<=a<b<8 for a,b in E)
        assert all(sum(v in e for e in E)==3 for v in range(8))
        for idx,(a,b) in enumerate(E):
            f=E[:idx]+E[idx+1:]
            if len(set(f))==11:
                row=f'root {len(R)} {sid} {idx} {a} {b} '+' '.join(f'{x}-{y}' for x,y in f)+'\n'
                R.append(((len(R),sid,idx),row.encode('ascii')))
    assert len(R)==68 and len(set(t[0] for t in R))==68
    return R

def fold(u,x):
    for _ in range(8):
        u=((u^(x&255))*0x100000001b3)&((1<<64)-1);x>>=8
    return u

def verify(block,members,out):
    lines=out.decode('ascii').splitlines()
    assert all(l.startswith(('path ','first local failure ','edges ','target ','root ','block ')) for l in lines)
    p=[l for l in lines if l.startswith('path ')]
    assert len(p)==8
    for i,line in enumerate(p):
        f=line.split()
        assert f[:4]==['path',str(10+i//4),'exterior',str(i%4)] and len(f)==12
        assert all(-1<=int(x)<=6 for x in f[4:])
    C=[0,0];B=[0,0];gain=[99,99];dig=FNV
    rows=[l for l in lines if l.startswith('root ')]
    assert len(rows)==8
    for (meta,_),pair in zip(members,zip(rows[::2],rows[1::2]),strict=True):
        for v,line in enumerate(pair):
            m=re.fullmatch(r'root (\d+) seed (\d+) deletion (\d+) marks ([89]) masks (\d+) pass (\d+) fail (\d+) min (-?\d+) full-DSU (\d+) sample-perfect 3 fold ([0-9a-f]{16})',line)
            assert m and tuple(map(int,m.groups()[:3]))==meta and int(m[4])==8+v
            tested,passed,bad,mn,audit=map(int,m.groups()[4:9])
            assert COUNTS[v]==tested==audit==passed+bad and ((mn>=1)==(bad==0))
            C[v]+=passed;B[v]+=bad;gain[v]=min(gain[v],mn);dig=fold(dig,int(m[10],16))
    fp=[l for l in lines if l.startswith('first local failure ')]
    assert len(fp)==sum(x>0 for x in B)
    normalized=[l for l in lines if l.startswith(('first local failure ','edges ','target '))]
    assert len(normalized)==6*len(fp)
    for i in range(len(fp)):
        h,e,*states=normalized[6*i:6*i+6]
        assert h.startswith('first local failure ') and e.startswith('edges ') and len(states)==4
        for j,v in enumerate(states):
            x=v.split()
            assert x[:2]==['target',str(j)] and len(x)==10
    assert lines[-1]==f'block {block} roots 4 masks 880 s8 pass {C[0]} fail {B[0]} s9 pass {C[1]} fail {B[1]} full-DSU 880 sample-perfect 24 fold {dig:016x}'
    return C,B,gain,dig,fp

def main(src,seed,out):
    assert sha(src.read_bytes())==CHECKER_SHA
    R=roots(seed)
    out.mkdir(exist_ok=False)
    binary=out/'verifier'
    records=[]
    stream=b''.join(b for _,b in R)
    atomic(out/'roots.txt',stream)
    plan=[]
    for block in range(17):
        l,h=4*block,4*(block+1)
        B=b''.join(b for _,b in R[l:h])
        plan.append(f'{block:02} {l} {h} 660 220 {sha(B)}')
        atomic(out/f'input-{block:02}.txt',B)
    owner=('block lo hi masks8 masks9 rows-sha\n'+'\n'.join(plan)+'\n').encode('ascii')
    atomic(out/'plan.txt',owner)
    print('root stream SHA',sha(stream),'plan SHA',sha(owner),flush=True)
    subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(src),'-o',str(binary)],check=True)
    P=[0,0];F=[0,0];G=[99,99];D=FNV
    first=[None,None]
    for block in range(17):
        l,h=4*block,4*(block+1)
        bounds=R[l:h]
        B=(out/f'input-{block:02}.txt').read_bytes()
        assert B==b''.join(b for _,b in bounds)
        try:
            r=subprocess.run([str(binary.resolve()),str(block)],input=B,capture_output=True,check=False,preexec_fn=limits,timeout=50)
        except subprocess.TimeoutExpired as err:
            atomic(out/f'FAILED-{block:02}.txt',b'timeout\n'+(err.stdout or b'')+b'\n'+(err.stderr or b''))
            raise
        if r.returncode or r.stderr:
            atomic(out/f'FAILED-{block:02}.txt',f'exit {r.returncode}\n'.encode()+r.stdout+b'\n'+r.stderr)
            raise RuntimeError(f'block {block} failed verification')
        s=r.stdout
        atomic(out/f'block-{block:02}.txt',s)
        try:
            p,f,g,d,failrows=verify(block,bounds,s)
        except Exception:
            atomic(out/f'FAILED-{block:02}.validation.txt',s)
            raise
        for v in range(2):
            P[v]+=p[v];F[v]+=f[v];G[v]=min(G[v],g[v])
            if first[v] is None and f[v]:
                ms=[j for j in failrows if f' marks {v+8} ' in j]
                assert len(ms)==1
                first[v]=ms[0]
        D=fold(D,d)
        records.append(f'{block:02} {p[0]} {f[0]} {p[1]} {f[1]} {g[0]} {g[1]} {d:016x} {sha(B)} {sha(s)}')
        print(f'finished block {block:02}; s8 {p[0]} pass/{f[0]} fail, s9 {p[1]} pass/{f[1]} fail',flush=True)
    assert len(records)==17 and [P[i]+F[i] for i in range(2)]==[11220,3740]
    agg=(f'seed SHA {SEED_SHA}\nchecker SHA {CHECKER_SHA}\nretained roots SHA {sha(stream)}\nplan SHA {sha(owner)}\n'
         +'block s8pass s8fail s9pass s9fail s8gain s9gain block-fold rows-sha receipt-sha\n'
         +'\n'.join(records)+'\n'
         +''.join(f's={v+8} profiles {P[v]+F[v]} pass {P[v]} fail {F[v]} lowest-gain {G[v]}\n' for v in range(2))
         +''.join(f'{z}\n' for z in first if z is not None)
         +f'68 roots 14960 literal profiles 14960 full-DSU 408 endpoint-perfect samples fold {D:016x}\n'
         +'Local non-dominance only, not a whole-graph counterexample; previously verified opposite 12-side method is unchanged.\n').encode('ascii')
    atomic(out/'aggregate.txt',agg)
    print('aggregate SHA',sha(agg),flush=True)
if __name__=='__main__':
    assert __debug__ and len(sys.argv)==4
    main(*map(Path,sys.argv[1:]))
