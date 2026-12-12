# Fathom proof batch 38: rank-18 seed order 20, girth at least six

The [scoped theorem](../Line-graph-signature/rank-eighteen-ordinary-twenty-girth-six.md) proves the needed eight-edge acyclic matching for each of the 32 simple connected cubic seeds on 20 vertices of girth at least six, and all 65,145,600 seven-edge marking choices. The independently replayed [exact checker](../Line-graph-signature/verify_rank18_o20_girth6.cpp) clears the full domain using 51,133 audited matching cubes and no fallback.

This does **not** settle ordinary order 20: lower-girth seed cases still remain there, as does ordinary order 22, so the unrestricted rank-18 upper bound is not proved here.
