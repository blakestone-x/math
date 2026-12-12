; 07_budget. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const a Int)
(declare-const s Int)
(declare-const D Int)
(declare-const c Int)
(declare-const ell Int)
(declare-const d Int)
(declare-const B Int)

(assert 
(and (>= ell 0) (>= d 0) (>= c 1) (< c D) (<= D B)
     (<= (+ B ell d) a) (>= s 0) (< s D)))

(check-sat)
(assert (not 
(and (>= (- D c 1) 0) (>= (- a D) 0) (>= (- a s) 0)
     (>= (- a D ell d) 0)
     (= (+ (- D c 1) 1 a (- a D)) (- (* 2 a) c))
     (= (+ (- D c 1) 1 ell s d (- a s) (- a D ell d))
        (- (* 2 a) c)))))
(check-sat)
