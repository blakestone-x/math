"""Recompute all four transcripts. Compiler outputs stay in a temporary directory."""
from geometry import HERE, emit, check
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import os,sys

def output(command,data=None):
    return run(command,cwd=HERE,input=data,text=True,stdout=-1,check=True).stdout

def compare(name,s):
    check(s==(HERE/(name+'.txt')).read_text(),name)
    print(name,'OK',flush=True)

def main():
    with TemporaryDirectory() as temp:
        binary=Path(temp)/'check'
        output([os.environ.get('CXX','g++'),'-std=c++17','-O3','cover.cpp','-o',binary])
        compare('coverage',''.join(output([binary],emit(s)) for s in (False,True)))
    for name,code in [('geometry','verify'),('periodic','periodic'),('audit','audit')]:
        compare(name,output([sys.executable,'-B',code+'.py']))

if __name__=='__main__':
    main()
