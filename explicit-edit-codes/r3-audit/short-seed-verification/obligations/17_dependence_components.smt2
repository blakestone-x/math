; 17_dependence_components. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const t Real)
(declare-const i Real)
(declare-const R Real)
(declare-const c Real)

(assert (and (>= t 2) (>= i 2) (>= R i) (<= (* 2 c) (* 2 t (+ i 1)))))

(check-sat)
(assert (not (<= (+ c (* (- (* 2 t) 1) (- R i))) (* (- (* 2 t) 1) R))))
(check-sat)
