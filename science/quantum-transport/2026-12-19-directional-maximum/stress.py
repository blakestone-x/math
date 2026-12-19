"""Perturb the two certificates in independent directions. Keep the inputs unchanged."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import sys
here=Path(__file__).resolve().parent
if not __debug__:raise RuntimeError("Use Python without -O")

def change(s,a,b):
    assert s.count(a)==1,a
    return s.replace(a,b)

def main():
    with TemporaryDirectory() as folder:
        d=Path(folder)
        for f in ["middle.py","replay.py","fees.py","trees.txt","choices.txt","prices.txt"]:
            (d/f).write_bytes((here/f).read_bytes())
        s=(here/'middle.cpp').read_text()
        for a,b in [('sum+=1200','sum+=2400'),('+20000;','+40000;'),
                    ('+11000000-mul','+22000000-mul'),
                    ('cols[4]={0,1,2,3}','cols[4]={3,2,1,0}')]:
            s=change(s,a,b)
        (d/'middle.cpp').write_text(s)
        print("Double the sliver, primitive and tail charges and reverse initial column order.",flush=True)
        subprocess.run([sys.executable,'-B','middle.py','--contacts',str(here.parent/'2026-12-19-contacts')],cwd=d,check=True)
        s=(here/'verify.cpp').read_text()
        s=change(s,'T=10000000000000LL','T=30000000000000LL')
        s=change(s,'GAIN=3742800','GAIN=3742840')
        i=s.index('   if(d.s==0){',s.index(" bool pass("))
        j=s.index("   if(d.s &&",i)
        s=s[:i]+s[j:]
        (d/'verify.cpp').write_text(s)
        s=(d/'replay.py').read_text()
        s=change(s,'0.37428.','0.374284.')
        (d/'replay.py').write_text(s)
        print("Use direct summation, three times the occupation scale and 0.000004 exterior slack.",flush=True)
        subprocess.run([sys.executable,'-B','replay.py'],cwd=d,check=True)
if __name__=="__main__":main()
