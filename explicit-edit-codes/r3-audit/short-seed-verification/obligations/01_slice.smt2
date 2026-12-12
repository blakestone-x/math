; 01_slice. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)

(define-sort Bits () (Seq Bool))
(define-fun len ((x Bits)) Int (seq.len x))
(define-fun slice ((x Bits)(i Int)(k Int)) Bits (seq.extract x i k))
(define-fun nil () Bits (as seq.empty Bits))
(declare-const x Bits)
(declare-const y Bits)
(declare-const z Bits)

(assert true)

(check-sat)
(assert (not (= (slice (seq.++ x y z) (len x) (len y)) y)))
(check-sat)
