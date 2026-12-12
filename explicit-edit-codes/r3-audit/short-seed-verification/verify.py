"""Generate and check SMT-LIB 2 obligations. Stdlib + libz3.
Each check uses a fresh context. See ASSUMPTIONS.md for the interfaces.
"""
from ctypes import CDLL, c_char_p, c_void_p
from ctypes.util import find_library
from pathlib import Path
from hashlib import sha256
import sys
Z=CDLL(find_library("z3") or 'libz3.so.4')
def fn(name,result,*args):
    f=getattr(Z,'Z3_'+name)
    f.argtypes=list(args)
    f.restype=result
    return f
P=c_void_p
version=fn('get_full_version',c_char_p)
mk_cfg=fn('mk_config',P)
drop_cfg=fn('del_config',None,P)
mk_ctx=fn('mk_context',P,P)
drop_ctx=fn('del_context',None,P)
run=fn('eval_smtlib2_string',c_char_p,P,c_char_p)
out=Path(__file__).resolve().parent/'obligations'
out.mkdir(exist_ok=True)
passed=[]
print('Python',sys.version.split()[0],'Z3',version().decode())
def decl(kind,names):
    return ''.join(f'(declare-const {name} {kind})\n' for name in names.split())
def prove(name,ctx,hyp,goal,instances=''):
    code=f"""; {name}. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
{ctx}
(assert {hyp})
{instances}
(check-sat)
(assert (not {goal}))
(check-sat)
"""
    file=out/(name+'.smt2')
    file.write_text(code,encoding='utf8')
    cfg=mk_cfg()
    c=mk_ctx(cfg)
    try: ans=run(c,code.encode()).decode().strip().split()
    finally:
        drop_ctx(c)
        drop_cfg(cfg)
    print(file.name,' '.join(ans),sha256(code.encode()).hexdigest()[:16],flush=True)
    if ans!=['sat','unsat']: raise SystemExit('FAILED '+name)
    passed.append(name)
bits="""
(define-sort Bits () (Seq Bool))
(define-fun len ((x Bits)) Int (seq.len x))
(define-fun slice ((x Bits)(i Int)(k Int)) Bits (seq.extract x i k))
(define-fun nil () Bits (as seq.empty Bits))
"""
prove('01_slice',bits+decl('Bits','x y z'),'true',
      '(= (slice (seq.++ x y z) (len x) (len y)) y)')
def slices(parts):
    if '01_slice' not in passed: raise RuntimeError('Missing slice lemma')
    def cat(w):
        return '(seq.++ '+' '.join(w)+')' if len(w)>1 else (w[0] if w else 'nil')
    ret='; Specializations of 01_slice to the consecutive packet fields.\n'
    for j,mid in enumerate(parts):
        pre,post=cat(parts[:j]),cat(parts[j+1:])
        ret+=f'(assert (= (slice (seq.++ {pre} {mid} {post}) (len {pre}) (len {mid})) {mid}))\n'
    return ret

prove('02_boolean_linearity',decl('Bool','a b t u v w'),'true',"""
(and (= (and a (xor b t)) (xor (and a b) (and a t)))
     (= (xor (xor u v) (xor a b)) (xor (xor u a) (xor v b)))
     (= (xor (and a (xor v w)) (and b (xor v w)))
        (xor (and (xor a b) v) (and (xor a b) w))))""")
# Pivot z + v.y = f. Eliminate it from b*z + w.y = g.
prove('03_affine_pivot',decl('Bool','z f vy b wy g'),
      '(= (xor z vy) f)',"""
(and (= (xor f vy) z)
     (= (= (xor (and b z) wy) g)
        (= (xor wy (and b vy)) (xor g (and b f)))))""")
# Combine the other equations with the first row weighted by their aggregate
# pivot b. Independence gives a coordinate separating this combination from
# zero. This coordinate must survive elimination.
prove('04_nonzero_combination',decl('Bool','pivot_coordinate b w v'),
      '(ite pivot_coordinate (xor b b) (xor w (and b v)))',
      '(and (not pivot_coordinate) (xor w (and b v)))')
# Test a zero functional at inv(q)*oneL, where L(oneL)=1.
prove('05_pairing',"""
(declare-sort F 0)
(declare-fun mul (F F) F)
(declare-fun lin (F) Bool)
(declare-const zero F)
(declare-const one F)
(declare-const oneL F)
(declare-const q F)
(declare-const iq F)
""","""(and (lin oneL) (distinct zero one)
  (=> (distinct q zero) (= (mul q iq) one))
  (= (mul q (mul iq oneL)) (mul (mul q iq) oneL))
  (= (mul one oneL) oneL)
  (not (lin (mul q (mul iq oneL)))))""",'(= q zero)')
prove('06_root_capacity',decl('Int','degree p roots index codeSpace s D B sSpace'),
      '''(and (>= degree 0) (< degree p) (<= roots degree)
          (>= index 0) (< index roots) (<= p codeSpace)
          (>= s 0) (< s D) (<= D B) (<= B sSpace))''',
      '(and (< index codeSpace) (< s sSpace))')
prove('07_budget',decl('Int','a s D c ell d B'),"""
(and (>= ell 0) (>= d 0) (>= c 1) (< c D) (<= D B)
     (<= (+ B ell d) a) (>= s 0) (< s D))""","""
(and (>= (- D c 1) 0) (>= (- a D) 0) (>= (- a s) 0)
     (>= (- a D ell d) 0)
     (= (+ (- D c 1) 1 a (- a D)) (- (* 2 a) c))
     (= (+ (- D c 1) 1 ell s d (- a s) (- a D ell d))
        (- (* 2 a) c)))""")
# Common parser, with no access to hidden seed or test.
context=bits+decl('Bits','x hdr alpha beta free mag comb index pad')+decl('Int','a B c D ell s d')+"""
(declare-fun headSize (Bits Bits) Int)
(declare-fun parseNat (Bits) Int)
(declare-fun selectRoot (Bits Bits Int Bits Bits) Bits)
(declare-fun backSolve (Bits Bits Bits Int Bits) Bits)
"""
common="""
(define-fun h () Int (headSize x pkt))
(define-fun parsedH () Bits (slice pkt 0 h))
(define-fun after () Int (+ h 1))
(define-fun dep () Bool (= (slice pkt h 1) (seq.unit true)))
(define-fun count () Int (ite dep (parseNat (slice pkt after ell)) (+ after c)))
(define-fun rel () Bits (slice pkt (+ after ell) count))
(define-fun idx () Bits (slice pkt (+ after ell count) d))
(define-fun readA () Bits (ite dep (selectRoot x parsedH count rel idx) (slice pkt after a)))
(define-fun off () Int (ite dep (+ after ell count d) (+ after a)))
(define-fun readF () Bits (slice pkt off (- a count)))
(define-fun readB () Bits (backSolve x parsedH readA count readF))
"""
for dep in (False,True):
    fields=(['hdr','(seq.unit true)','mag','comb','index','free','pad'] if dep else
            ['hdr','(seq.unit false)','alpha','free'])
    packet='(define-fun pkt () Bits (seq.++ '+' '.join(fields)+'))\n'
    pre="""(and (>= c 1) (< c D) (<= D B) (>= ell 0) (>= d 0)
      (>= a (+ B ell d)) (= (len alpha) a) (= (len beta) a)
      (= (len hdr) (- D c 1)) (= (headSize x pkt) (len hdr))
      (= (len free) (- a s)) (= (backSolve x hdr alpha s free) beta)
    """+(""" (>= s 0) (< s D) (= (len mag) ell) (= (parseNat mag) s)
      (= (len comb) s) (= (len index) d) (= (len pad) (- a D ell d))
      (= (selectRoot x hdr s comb index) alpha))""" if dep else '(= s D))')
    goal="""(and (= (len pkt) (- (* 2 a) c)) (= parsedH hdr)
      (= count s) (= readA alpha) (= readF free) (= readB beta)
    """+('(= rel comb) (= idx index) dep)' if dep else '(not dep))')
    prove('09_deficient_decode' if dep else '08_full_decode',
          context+packet+common,pre,goal,slices(fields))

prove('10_adaptivity',bits+decl('Bits','x seed1 seed2 packet1 packet2')+
      '(declare-fun decode (Bits Bits) Bits)',"""
(and (= packet1 packet2) (= (decode x packet1) seed1)
     (= (decode x packet2) seed2))""",'(= seed1 seed2)')
# A candidate parsed from any input is accepted only after validating failure
# and re-encoding. This is equivalent to membership assuming valid packets parse.
prove('11_check_recompression',bits+decl('Bits','z seed')+"""
(declare-fun encode (Bits) Bits)
(declare-fun decode (Bits) Bits)
(declare-fun failure (Bits) Bool)
(declare-fun parses (Bits) Bool)
(define-fun accepted () Bool
 (and (parses z) (failure (decode z)) (= (encode (decode z)) z)))""",
      '(=> (failure seed) (and (parses (encode seed)) (= (decode (encode seed)) seed)))',
      '''(and (=> (and (failure seed) (= z (encode seed))) accepted)
              (=> accepted (and (failure (decode z)) (= (encode (decode z)) z))))''')
prove('12_reverse_retry',bits+decl('Bits','sigma u compressed')+decl('Int','S')+"""
(declare-fun payload (Bits) Bits)
(declare-fun restore (Bits Bits) Bits)
(define-fun step () Bits (seq.++ compressed u))
(define-fun A () Bits (slice step 0 (- S 1)))
(define-fun V () Bits (slice step (- S 1) (+ (- (len step) S) 1)))
(define-fun undo () Bits (seq.++ (restore (payload V) A) V))
""","""(and (>= S 1) (> (len u) 0) (= (len sigma) S)
  (= (len compressed) (- S 1))
  (= (restore (payload u) compressed) sigma))""","""
(and (= (len step) (- (len (seq.++ sigma u)) 1))
     (>= (len step) S) (= V u) (= A compressed) (= undo (seq.++ sigma u)))""",
      slices(['compressed','u']))

# Invariant after k failures. Check its base and step symbolically.
trace=bits+decl('Bits','initial prev last')+decl('Int','m S k')+"""
(declare-fun undo (Bits) Bits)
(declare-fun replay (Int Bits) Bits)
(define-fun Inv ((j Int)(z Bits)) Bool
    (and (= (len z) (- m j)) (>= (len z) S)
         (<= j (- m S)) (= (replay (- m (len z)) z) initial)))
"""
prove('13_history_zero',trace,
      '(and (= (len initial) m) (>= m S) (>= S 1) (= (replay 0 initial) initial))',
      '(Inv 0 initial)')
prove('14_history_succ',trace,"""(and (>= k 0) (>= S 1) (Inv k prev) (> (len prev) S)
   (= (len last) (- (len prev) 1)) (= (undo last) prev)
   (= (replay (+ k 1) last) (replay k (undo last))))""",
   '(Inv (+ k 1) last)')

# K=ceil(h/g), g=ceil(log_2 h). No integer logarithm operation is needed
# after h<=Kg and g<=w. Solve over a domain including non-integral values.
qvars=decl('Real','h g K t R w c')
qpre='''(and (>= h 2) (>= t 2) (>= g 1) (>= K 1)
(<= h (* K g)) (>= w g) (>= R 1)
(<= c (+ (* (- (* 2 t) 1) R) (ite (> R K) 1 0))))'''
prove('15_short_cap',qvars,qpre,"""
(<= (+ 1 (* c h) (* (+ 3 (* 90 t R)) w))
    (+ 1 (* (- (* 2 t) 1) R h) (* (+ 4 (* 90 t)) R w)))""")
prove('16_description_slack',qvars,qpre,"""
(and (<= (+ 1 (* (- (* 2 t) 1) R h) (* (+ 4 (* 90 t)) R w))
        (- (* (+ (* (- (* 2 t) 1) h) (* 512 (+ t 1) w)) R) 2))
     (<= (+ 1 (* (- (* 2 t) 1) h) (* (+ 2 (* 10 (+ t 1))) w))
         (- (+ (* (- (* 2 t) 1) h) (* 512 (+ t 1) w)) 2)))""")
prove('17_dependence_components',decl('Real','t i R c'),
      '(and (>= t 2) (>= i 2) (>= R i) (<= (* 2 c) (* 2 t (+ i 1))))',
      '(<= (+ c (* (- (* 2 t) 1) (- R i))) (* (- (* 2 t) 1) R))')
prove('18_large_block_cap',decl('Real','t K R'),
      '''(and (>= t 2) (>= K 1) (> R K)
            (or (<= R (+ 1 (* 6 t K))) (<= R (* 2 K))))''',
      '(<= R (+ 1 (* 6 t K)))')
print('PASS',len(passed),'symbolic obligations, each SAT premises / UNSAT counterexample')
