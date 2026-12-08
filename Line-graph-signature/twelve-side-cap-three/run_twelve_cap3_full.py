#!/usr/bin/env python3
"""Bounded disjoint authenticated execution, fail closed, with atomic per-block receipts."""
from hashlib import sha256
from pathlib import Path
import argparse,fcntl,os,re,subprocess
from concurrent.futures import ThreadPoolExecutor

PLAN='a5b55e9e9fbde0bc4b5ac6e7f3ca39b0f1ed721eccfbcfa01a29c2a209211c2f'
ROWS='e36a193f813b4fcebc9ad442cec08a6e379d4499da0a506c41814c9100c1a514'
SOURCE='7e50e138b07d507b335f9cbfbb46cf0ef76fc97f49fd95869118c85d46138e8b'
PILOT='fc0aee32841937c11df9fd0a9fd9ae85e6ecb71becbfca98637eee3737a1db07'
OMIT={0,417,834,1251}
PATH_PROFILE=(
    'q7 path external 0 3 -1 4 -1 4 -1 4 -1',
    'q7 path external 1 3 -1 -1 -1 3 4 -1 -1',
    'q7 path external 2 3 -1 3 4 -1 -1 -1 -1',
    'q7 path external 3 3 -1 -1 -1 -1 -1 -1 -1',
)
MOD=(1<<64)-1
FNV=0xcbf29ce484222325
def fold(a,b):
    for _ in range(8):
        a=((a^(b&255))*0x100000001b3)&MOD
        b>>=8
    return a

def sha(s):
    return sha256(s).hexdigest()

def atomic(path,data):
    tmp=path.with_name(path.name+f'.write-{os.getpid()}')
    with tmp.open('xb') as f:
        f.write(data)
        f.flush()
        os.fsync(f.fileno())
    os.replace(tmp,path)

def validate(out,b,lo,hi,metadata):
    lines=out.decode('ascii').splitlines()
    n=hi-lo
    assert len(lines)==6+n
    assert lines[0]==f'block {b} retained-slice {lo} {hi}' and tuple(lines[1:5])==PATH_PROFILE
    lower=99
    foldh=FNV
    for vals,line in zip(metadata,lines[5:-1],strict=True):
        m=re.fullmatch(r'root (\d+) seed (\d+) completion-link (\d+) exact3 680 pass 680 min-gain (\d+) full-DSU 680 endpoint-perfect 3 fold ([0-9a-f]{16})',line)
        assert m and tuple(map(int,m.groups()[:3]))==vals
        gain=int(m[4])
        assert gain>=1
        lower=min(lower,gain)
        foldh=fold(foldh,int(m[5],16))
    s=f'q7-only block {b} roots {n} masks {680*n} pass {680*n} min-gain {lower} full-DSU {680*n} endpoint-perfect {3*n} fold {foldh:016x}'
    assert lines[-1]==s
    return lower,foldh

def validate_plan(inputs):
    p=(inputs/'plan.txt').read_bytes()
    full=(inputs/'retained-roots.txt').read_bytes()
    assert sha(p)==PLAN and sha(full)==ROWS
    rows=p.decode('ascii').splitlines()
    assert len(rows)==421 and rows[4]=='block lo hi roots masks root-ids rows-sha'
    assert rows[2]==f'pilot-receipt {PILOT}' and rows[3]==f'retained-roots {ROWS}'
    ids_all=[i for i in range(1668) if i not in OMIT]
    concat=b''
    work=[]
    for b,line in enumerate(rows[5:]):
        name,l,h,size,masks,ids,key=line.split()
        l,h,size,masks=map(int,(l,h,size,masks))
        assert name==f'{b:02}' and [l,h]==[4*b,4*(b+1)]
        assert size==h-l==4 and masks==680*size
        taken=[int(x) for x in ids.split(',')]
        assert taken==ids_all[l:h] and not OMIT.intersection(taken)
        archive=(inputs/f'roots-{name}.txt').read_bytes()
        assert sha(archive)==key
        concat+=archive
        ar=archive.decode('ascii').splitlines()
        assert len(ar)==size and all(x.startswith('root ') for x in ar)
        vals=[tuple(map(int,x.split()[1:4])) for x in ar]
        assert [x[0] for x in vals]==taken and len(set(vals))==size
        work.append((b,l,h,archive,vals,key))
    assert len(work)==416 and concat==full
    return work

def commit(path,new):
    if path.exists():
        assert path.read_bytes()==new
    else:
        atomic(path,new)

def check_block(args,verifier,workdir,resume):
    b,l,h,archive,check_ids,key=args
    target=workdir/f'block-{b:03}.txt'
    canon=workdir/f'canonical-{b:03}.txt'
    if target.is_file():
        assert resume
        out=target.read_bytes()
    else:
        assert not canon.exists()
        limit=['prlimit','--as=188743680:188743680','--cpu=40:40','--core=0:0','--',str(verifier.resolve()),str(b)]
        try:
            result=subprocess.run(limit,input=archive,capture_output=True,timeout=50,check=False)
        except subprocess.TimeoutExpired as err:
            atomic(workdir/f'FAILED-{b:03}.txt',b'50 second wall budget exceeded\n'+(err.stdout or b'')+b'\n'+(err.stderr or b''))
            raise
        if result.returncode or result.stderr:
            msg=f'process exit {result.returncode}\n'.encode()
            atomic(workdir/f'FAILED-{b:03}.txt',msg+result.stdout+b'\n'+result.stderr)
            raise RuntimeError(f'failed block {b}, see literal failed receipt')
        out=result.stdout
        atomic(target,out)
    try:
        low,H=validate(out,b,l,h,check_ids)
        assert h-l==4
        line=f'{b:03} {l} {h} 2720 12 {low} {H:016x} {key} {sha(out)}'
        commit(canon,(line+'\n').encode('ascii'))
    except Exception:
        atomic(workdir/f'FAILED-{b:03}.validation.txt',out)
        raise
    return b,low,H,line

def main(src,inputs,workdir,resume,jobs):
    assert sha(src.read_bytes())==SOURCE
    assert not workdir.exists() or resume
    work=validate_plan(inputs)
    assert sum(680*(hi-lo) for _,lo,hi,*_ in work)==1131520 and len(work)==416
    workdir.mkdir(exist_ok=resume)
    lock=(workdir/'.runner.lock').open('a')
    fcntl.flock(lock.fileno(),fcntl.LOCK_EX|fcntl.LOCK_NB)
    for k in workdir.iterdir():
        if k.name.startswith('FAILED-'):
            raise RuntimeError(f'stopped at earlier failure {k}')
    binary=workdir/'profile-checker'
    subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(src),'-o',str(binary)],check=True)
    results=[]
    # No later batch starts until all participants of the current batch succeed.
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        for off in range(0,416,jobs):
            candidates=[pool.submit(check_block,x,binary,workdir,resume) for x in work[off:off+jobs]]
            part=[f.result() for f in candidates]
            assert [b for b,*_ in part]==list(range(off,min(416,off+jobs)))
            results.extend(part)
            print(f'checked exact blocks [{off},{off+len(part)}) with {2720*len(part)} modes',flush=True)
    assert len(results)==416 and [b for b,*_ in results]==list(range(416))
    sections=[]
    lowest=min(k[1] for k in results)
    H=FNV
    for _,_,h,_ in results:
        H=fold(H,h)
    assert lowest==1
    for k in range(8):
        lo,hi=52*k,52*(k+1)
        name=f'index-{k:02}.txt'
        payload=('block lo hi mode-count endpoint-audits min block-fold input-sha output-sha\n'
                 +'\n'.join(r[-1] for r in results[lo:hi])+'\n').encode('ascii')
        commit(workdir/name,payload)
        sections.append(f'{name} [{lo},{hi}) {sha(payload)}')
    total=2720*len(results)
    audits=12*len(results)
    a=(f'plan SHA {PLAN}\nroot stream SHA {ROWS}\nchecker SHA {SOURCE}\nread-only pilot SHA {PILOT}\n'
       +'\n'.join(sections)+'\n'
       +f'continuation 1664 roots 416 blocks {total} exact-three q7-pass {total} full-DSU {total} endpoint-perfect {audits} min-gain {lowest} fold {H:016x}\n'
       +'read-only pilot 4 roots 2720 exact-three q7-pass 2720 full-DSU 2720 endpoint-perfect 12\n'
       +'union 1668 roots 1134240 exact-three q7-pass 1134240 full-DSU 1134240 endpoint-perfect 5004; twelve-side local theorem only\n').encode('ascii')
    assert (total,audits)==(1131520,4992)
    commit(workdir/'aggregate.txt',a)
    print('aggregate SHA',sha(a),flush=True)

if __name__=='__main__':
    assert __debug__
    cmd=argparse.ArgumentParser()
    for s in ('src','inputs','workdir'):
        cmd.add_argument(s,type=Path)
    cmd.add_argument('--resume',action='store_true')
    cmd.add_argument('--jobs',type=int,choices=(1,2,3,4),default=4)
    p=cmd.parse_args()
    main(p.src,p.inputs,p.workdir,p.resume,p.jobs)
