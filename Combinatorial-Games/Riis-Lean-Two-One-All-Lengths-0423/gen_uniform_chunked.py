exec(open('gen_uniform_blocks.py').read().split('for N,M in')[0])
N,M,o=100,236,2
g=blocks(o,N,M)
chunks=[g[i:i+200] for i in range(0,len(g),200)]
def shp(a):return '⟨'+str(a[2])+','+('none' if a[3]<0 else 'some '+str(a[3]))+',none⟩'
def block(b):return '['+','.join(shp(a) for a in b)+']'
pre='import RiisUniformChunkedFormal\nopen RiisFiniteProfile RiisUniformBlocks RiisUniformChunked RiisUniformFiniteCheck\nnamespace RiisUniformBlockExamples\nset_option maxRecDepth 100000\nset_option maxHeartbeats 4000000\n'
out=[pre]
for i,c in enumerate(chunks):
 out.append(f'def chunk{i} : List (List Shape) := ['+','.join(block(b) for b in c)+']')
 out.append(f'theorem all{i} : chunk{i}.all (blockCheck {M} {o})=true := by decide')
 out.append(f'theorem adj{i} : adjacentBlocks {N} {M} {o} chunk{i}=true := by decide')
for i in reversed(range(len(chunks))):
 if i==len(chunks)-1:
  out.append(f'def rows{i} := chunk{i}')
  out.append(f'theorem allRows{i} : rows{i}.all (blockCheck {M} {o})=true := all{i}')
  out.append(f'theorem adjRows{i} : adjacentBlocks {N} {M} {o} rows{i}=true := adj{i}')
 else:
  out.append(f'def rows{i} := chunk{i}++rows{i+1}')
  out.append(f'theorem allRows{i} : rows{i}.all (blockCheck {M} {o})=true := chunk_all_append {M} {o} chunk{i} rows{i+1} all{i} allRows{i+1}')
  a,b=block(chunks[i][-1]),block(chunks[i+1][0])
  out.append(f'theorem adjRows{i} : adjacentBlocks {N} {M} {o} rows{i}=true := adjacent_append {N} {M} {o} chunk{i} rows{i+1} {a} {b} (by decide) (by decide) adj{i} adjRows{i+1} (by decide)')
out.append('def blocks100_236 := rows0')
out.append('theorem check100_236 : verifyBlocks 100 236 2 blocks100_236=true := combine_verified 100 236 2 blocks100_236 (by decide) allRows0 adjRows0')
out.append('#print axioms check100_236\nend RiisUniformBlockExamples')
open('RiisUniformBlocks100_236Chunked.lean','w').write('\n'.join(out)+'\n')
print(len(chunks),'chunks')
