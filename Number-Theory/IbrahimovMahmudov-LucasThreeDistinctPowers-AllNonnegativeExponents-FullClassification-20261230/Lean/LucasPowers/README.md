# Lean formalization of the Lucas exponent-zero and exponent-one arithmetic exclusions

68 declarations on actual integer Lucas numbers, Binet and trace polynomials, divisibility, congruences and magnitude inequalities. The exponent-one theorem excludes the actual equation for every m≥2 and arbitrary r when 1≤k≤61 and 1≤ℓ≤58. The exponent-zero theorem classifies the corresponding bounded arithmetic range for every m≥2 and arbitrary r; it uses Binet to independently reduce m to at most 7 and exact kernel checks. The analytic Matveev/Laurent and continued-fraction steps establishing these caps are in the separate proof and Python certificate. The earlier n≥2 theorem is outside this formalization.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` using Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.
