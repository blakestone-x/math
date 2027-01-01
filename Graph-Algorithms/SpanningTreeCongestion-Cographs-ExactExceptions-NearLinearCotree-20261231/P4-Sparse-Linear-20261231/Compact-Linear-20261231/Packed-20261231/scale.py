import sys,subprocess
def independent(n):return 'V'+' V U'*(n-1)
def trip(n):
    return independent(2)+' '+independent(n)+' J '+independent(n)+' J'
def balanced(k):
    s='V V U'
    for i in range(1,k+1):s=s+' '+s+(' J' if i%2 else ' U')
    return s
def deep(n):
    return 'V V U'+' V J V U'*n+' V V U V U J'
def run(exe,s):
    p=subprocess.run([exe,'--stats'],input=s+'\n',capture_output=True,text=True)
    assert p.returncode==0,p.stderr
    a=[int(i) for i in p.stdout.split()]
    assert len(a)==int(p.stderr.split()[0])*2-1
    print(a[0],p.stderr.strip(),flush=True)
    return a[0]
if __name__=='__main__':
    print('value n tests scans hits misses scalar clipped nodes tags packets portions forks big groups replay')
    for k in range(7,int(sys.argv[2])+1,2):
        n=2**k
        assert run(sys.argv[1],trip(n))==2*n+2
        run(sys.argv[1],balanced(k))
        run(sys.argv[1],deep(n))
