import sys,subprocess,time,os
p=subprocess.Popen(sys.argv[1:]); start=time.monotonic(); _,s,r=os.wait4(p.pid,0);print(f'wall={time.monotonic()-start:.3f}s user={r.ru_utime:.3f}s system={r.ru_stime:.3f}s maxrss={r.ru_maxrss} KiB',file=sys.stderr);sys.exit(os.waitstatus_to_exitcode(s))
