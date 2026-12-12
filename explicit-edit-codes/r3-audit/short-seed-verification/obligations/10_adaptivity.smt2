; 10_adaptivity. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)

(define-sort Bits () (Seq Bool))
(define-fun len ((x Bits)) Int (seq.len x))
(define-fun slice ((x Bits)(i Int)(k Int)) Bits (seq.extract x i k))
(define-fun nil () Bits (as seq.empty Bits))
(declare-const x Bits)
(declare-const seed1 Bits)
(declare-const seed2 Bits)
(declare-const packet1 Bits)
(declare-const packet2 Bits)
(declare-fun decode (Bits Bits) Bits)
(assert 
(and (= packet1 packet2) (= (decode x packet1) seed1)
     (= (decode x packet2) seed2)))

(check-sat)
(assert (not (= seed1 seed2)))
(check-sat)
