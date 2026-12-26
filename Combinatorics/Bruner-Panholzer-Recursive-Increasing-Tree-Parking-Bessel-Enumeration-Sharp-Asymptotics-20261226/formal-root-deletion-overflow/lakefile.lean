import Lake
open Lake DSL

package «recursive-tree-parking-certificate» where
  leanOptions := #[⟨`autoImplicit, false⟩]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "a090f46da78e9af11fee348cd7ee47bf8dd219d2"
