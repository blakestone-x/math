#!/usr/bin/env python3
"""Sequential authenticated execution, fail closed, with atomic per-block receipts."""
from hashlib import sha256
from pathlib import Path
import fcntl,os,re,resource,subprocess,sys

PLAN='886f7e03380046f2131817fc84ac46517b89aef3fe29af0d0ad1379fe7cf7672'
ROWS='9c543834a1ed0ea319abff3a49e3c998d1102d40ce20773626dc30b909ac2c87'
SOURCE='3ef5dc6d48ca2ab486bc8c721ba36c7b47158d0ccb0d23af06c74313a0b79d90'
PILOT='e0149ee5a06e1a28d3fe6d3685878a9e35da052f94e187f4ba5c6199f5b919b2'
OMIT={0,76,153,229}
PATH_PROFILE=(
    'q8 path external 0 4 -1 4 -1 4 -1 4 5',
    'q8 path external 1 4 -1 -1 -1 4 -1 -1 -1',
    'q8 path external 2 4 -1 4 -1 -1 -1 -1 -1',
    'q8 path external 3 3 4 -1 -1 -1 -1 -1 -1',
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

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*1024*1024,180*1024*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))

def validate(out,b,lo,hi,metadata):
    lines=out.decode('ascii').splitlines()
    n=hi-lo
    assert len(lines)==6+n
    assert lines[0]==f'block {b} retained-slice {lo} {hi}' and tuple(lines[1:5])==PATH_PROFILE
    lower=99
    foldh=FNV
    for vals,line in zip(metadata,lines[5:-1],strict=True):
        m=re.fullmatch(r'root (\d+) seed (\d+) completion-link (\d+) exact5 2002 pass 2002 min-gain (\d+) full-DSU 2002 endpoint-perfect 3 fold ([0-9a-f]{16})',line)
        assert m and tuple(map(int,m.groups()[:3]))==vals
        gain=int(m[4])
        assert gain>=1
        lower=min(lower,gain)
        foldh=fold(foldh,int(m[5],16))
    s=f'q8-only block {b} roots {n} masks {2002*n} pass {2002*n} min-gain {lower} full-DSU {2002*n} endpoint-perfect {3*n} fold {foldh:016x}'
    assert lines[-1]==s
    return lower,foldh

def validate_plan(inputs):
    p=(inputs/'plan.txt').read_bytes()
    full=(inputs/'retained-roots.txt').read_bytes()
    assert sha(p)==PLAN and sha(full)==ROWS
    rows=p.decode('ascii').splitlines()
    assert len(rows)==81 and rows[4]=='block lo hi roots masks root-ids rows-sha'
    assert rows[2]==f'pilot-receipt {PILOT}' and rows[3]==f'retained-roots {ROWS}'
    ids_all=[i for i in range(306) if i not in OMIT]
    concat=b''
    work=[]
    for b,line in enumerate(rows[5:]):
        name,l,h,size,masks,ids,key=line.split()
        l,h,size,masks=map(int,(l,h,size,masks))
        assert name==f'{b:02}' and [l,h]==[302*b//76,302*(b+1)//76]
        assert 3<=size==h-l<=4 and masks==2002*size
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
    assert len(work)==76 and concat==full
    return work

def main(src,inputs,workdir,*args):
    assert args in ((),('--resume',))
    assert sha(src.read_bytes())==SOURCE
    assert not workdir.exists() or args==('--resume',)
    work=validate_plan(inputs)
    workdir.mkdir(exist_ok=bool(args))
    lock=(workdir/".runner.lock").open("a")
    fcntl.flock(lock.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
    for k in workdir.iterdir():
        if k.name.startswith('FAILED-'):
            raise RuntimeError(f"stopped at prior failure {k}")
    bin=workdir/'profile-checker'
    subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(src),'-o',str(bin)],check=True)
    lowest,total,audited=99,0,0
    footer=FNV
    manifest=[]
    for b,l,h,archive,metadata,key in work:
        target=workdir/f'block-{b:02}.txt'
        if target.is_file():
            assert args==('--resume',)
            out=target.read_bytes()
        else:
            try:
                r=subprocess.run([str(bin.resolve()),str(b)],input=archive,capture_output=True,preexec_fn=limits,timeout=50,check=False)
            except subprocess.TimeoutExpired as err:
                atomic(workdir/f'FAILED-{b:02}.txt',b'50 second wall budget exceeded\n'+(err.stdout or b'')+b'\n'+(err.stderr or b''))
                raise
            if r.returncode or r.stderr:
                prefix=f'process exit {r.returncode}\n'.encode()
                atomic(workdir/f'FAILED-{b:02}.txt',prefix+r.stdout+b'\n'+r.stderr)
                raise RuntimeError(f'failed block {b}, see literal failed receipt')
            out=r.stdout
            atomic(target,out)
        try:
            lower,hval=validate(out,b,l,h,metadata)
        except Exception:
            atomic(workdir/f'FAILED-{b:02}.validation.txt',out)
            raise
        manifest.append(f'{b:02} {l} {h} {2002*(h-l)} {3*(h-l)} {lower} {hval:016x} {key} {sha(out)}')
        lowest=min(lowest,lower)
        total+=2002*(h-l)
        audited+=3*(h-l)
        footer=fold(footer,hval)
        print(f'finished exact block {b:02} roots {h-l} masks {2002*(h-l)} min-gain {lower}',flush=True)
    assert (total,audited,lowest)==(604604,906,1)
    assert len(manifest)==76
    summary=f'''plan-sha {PLAN}
root-row-sha {ROWS}
checker-sha {SOURCE}
read-only-four-root-pilot-sha {PILOT}
block retained-lo retained-hi masks endpoint-audits min-gain block-fold rows-sha output-sha
{os.linesep.join(manifest)}
continuation roots 302 q8-pass {total} full-DSU {total} sampled-endpoint-perfect {audited} min-gain {lowest} blocks 76 fold {footer:016x}
read-only pilot roots 4 q8-pass 8008 full-DSU 8008 sampled-endpoint-perfect 12
union roots 306 q8-pass 612612 full-DSU 612612 sampled-endpoint-perfect 918; exact five-mark ten-side only
'''.encode('ascii')
    agg=workdir/'aggregate.txt'
    if agg.is_file():
        assert agg.read_bytes()==summary
    else:
        atomic(agg,summary)
    print('aggregate SHA',sha(summary),flush=True)
if __name__=='__main__':
    assert __debug__ and len(sys.argv) in (4,5)
    main(*map(Path,sys.argv[1:4]),*sys.argv[4:])
