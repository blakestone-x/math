import json,sys,hashlib
raw=sys.stdin.buffer.read(); requested=int(sys.argv[1]); chosen=None
for target in (1,313,625):
    line,sep,tail=raw.partition(b'\n')
    assert sep and len(line)<2000
    env=json.loads(line); row=env['row']; size=row['bytes']
    assert row['selector']==target and 0<size<=160000 and len(tail)>=size
    packet=tail[:size]
    assert hashlib.sha256(packet).hexdigest()==row['packetDigest']
    if target==requested: chosen=line+sep+packet
    raw=tail[size:]
assert not raw and chosen is not None
sys.stdout.buffer.write(chosen)
