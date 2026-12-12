; 16_description_slack. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const h Real)
(declare-const g Real)
(declare-const K Real)
(declare-const t Real)
(declare-const R Real)
(declare-const w Real)
(declare-const c Real)

(assert (and (>= h 2) (>= t 2) (>= g 1) (>= K 1)
(<= h (* K g)) (>= w g) (>= R 1)
(<= c (+ (* (- (* 2 t) 1) R) (ite (> R K) 1 0)))))

(check-sat)
(assert (not 
(and (<= (+ 1 (* (- (* 2 t) 1) R h) (* (+ 4 (* 90 t)) R w))
        (- (* (+ (* (- (* 2 t) 1) h) (* 512 (+ t 1) w)) R) 2))
     (<= (+ 1 (* (- (* 2 t) 1) h) (* (+ 2 (* 10 (+ t 1))) w))
         (- (+ (* (- (* 2 t) 1) h) (* 512 (+ t 1) w)) 2)))))
(check-sat)
