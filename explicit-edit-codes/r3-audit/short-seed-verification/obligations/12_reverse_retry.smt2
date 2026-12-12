; 12_reverse_retry. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)

(define-sort Bits () (Seq Bool))
(define-fun len ((x Bits)) Int (seq.len x))
(define-fun slice ((x Bits)(i Int)(k Int)) Bits (seq.extract x i k))
(define-fun nil () Bits (as seq.empty Bits))
(declare-const sigma Bits)
(declare-const u Bits)
(declare-const compressed Bits)
(declare-const S Int)

(declare-fun payload (Bits) Bits)
(declare-fun restore (Bits Bits) Bits)
(define-fun step () Bits (seq.++ compressed u))
(define-fun A () Bits (slice step 0 (- S 1)))
(define-fun V () Bits (slice step (- S 1) (+ (- (len step) S) 1)))
(define-fun undo () Bits (seq.++ (restore (payload V) A) V))

(assert (and (>= S 1) (> (len u) 0) (= (len sigma) S)
  (= (len compressed) (- S 1))
  (= (restore (payload u) compressed) sigma)))
; Specializations of 01_slice to the consecutive packet fields.
(assert (= (slice (seq.++ nil compressed u) (len nil) (len compressed)) compressed))
(assert (= (slice (seq.++ compressed u nil) (len compressed) (len u)) u))

(check-sat)
(assert (not 
(and (= (len step) (- (len (seq.++ sigma u)) 1))
     (>= (len step) S) (= V u) (= A compressed) (= undo (seq.++ sigma u)))))
(check-sat)
