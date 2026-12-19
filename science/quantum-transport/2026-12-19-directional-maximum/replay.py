"""Verify the compact directional exclusion. Python 3.11+ and GNU C++17."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

if not __debug__:
    raise RuntimeError("Use Python without -O.")

here = Path(__file__).resolve().parent
from fees import fee,check_constants

def data():
    rows=iter((here/"prices.txt").read_text().splitlines())
    paths=iter((here/"trees.txt").read_text().splitlines())
    left=0
    checked=[]
    for row in rows:
        lo,hi,n,k=map(int,row.split())
        assert lo==left<hi<=12000 and n>1 and 1000%(2*n)==0 and 1<=k<=26
        checked.append(row)
        for _ in range(k):
            line=next(rows)
            *z,bound,base=map(int,line.split())
            assert (bound,base)==fee(lo,hi,n,z)
            checked.append(line)
        start,path=next(paths).split()
        assert int(start)==lo
        checked.append(path)
        left=hi
    assert left==12000 and next(paths,None) is None
    return "\n".join(checked)+"\n"


def main():
    check_constants()
    payload=data()
    with TemporaryDirectory() as folder:
        binary=Path(folder)/"verify"
        subprocess.run(["g++","-std=c++17","-O3","-Wall","-Wextra","-Wconversion",
                        "-fsanitize=undefined","-fno-sanitize-recover=all",
                        str(here/"verify.cpp"),"-o",str(binary)],check=True)
        print("Columns are bias endpoints in thousandths, n, binary cuts, "
              "cell bounds, endpoint bounds, delegated, maximum depth",flush=True)
        subprocess.run([str(binary)],input=payload,text=True,check=True)
    print("Passed. Outside the central region, power is at most 0.37428.")


if __name__=="__main__":
    main()
