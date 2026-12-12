"""Recreate design sweep with exact integer comparisons; no random sampling."""
from pathlib import Path
from subprocess import check_output,run
from tempfile import TemporaryDirectory
from os import chdir
chdir(Path(__file__).resolve().parent)
CASES=[
 (7,1,64),(8,2,192),(9,3,448),(10,3,896),(11,3,1792),
 (8,3,224),(9,4,480),(10,4,960),(10,4,912),(11,4,1824),
 (12,4,3344),(13,4,7680),(11,5,1984),(12,5,3968),
 (13,5,7936),(14,5,15872),(15,5,31744)]
def group(r,blocks):
    for count in range(1,20):
        if 1<<(r*count)>blocks//count>=5:
            return r*count,blocks//count
    raise ValueError
def main():
    with TemporaryDirectory() as td:
        exe=td+"/build"
        run(["g++","-O3","-std=c++17","construct.cpp","-o",exe],check=True)
        print("width wild_bits wild_mask seed options blocks dropped raw_bits calls field_bits symbols message_bits")
        best=None
        for w,r,mask in CASES:
            for seed in [7,11,19]:
                vals=list(map(int,check_output([exe,str(w),str(r),str(mask),str(seed)]).split()))
                m,n=group(r,vals[5])
                ratebits=m*(n-4)+17
                print(*vals,m,n,ratebits,flush=True)
                option=(ratebits,(-w,-r,-mask,-seed))
                if best is None or option>best:best=option
        w,r,mask,seed=[-v for v in best[1]]
        print("best",w,r,mask,seed,best[0])
        out=td+"/pattern.txt"
        check_output([exe,str(w),str(r),str(mask),str(seed),out])
        if Path("pattern.txt").exists() and Path("pattern.txt").read_bytes()!=Path(out).read_bytes():
            raise ValueError("pattern mismatch")
        if not Path("pattern.txt").exists():
            Path("pattern.txt").write_bytes(Path(out).read_bytes())
if __name__=="__main__":main()
