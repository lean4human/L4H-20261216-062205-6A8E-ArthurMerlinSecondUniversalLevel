# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arthur Merlin languages in the second universal level

## Original statement

    Every $L\in\mathrm{AM}$ belongs to $\Pi_2^P$. There are a deterministic polynomial time predicate $V$ and a polynomial length $m$ such that $$x\in L\iff\forall u\in\{0,1\}^{m(|x|)}\ \exists v\in\{0,1\}^{m(|x|)}\ V(x,u,v)=1.$$

## Source or original work

    The discussion of the Shaltiel and Umans question on Open Problem Garden records this classical inclusion as known.

## Definitions and assumptions

    Use binary languages and uniform deterministic polynomial time predicates. In $\mathrm{AM}$ Arthur sends uniform random bits, then Merlin sends a witness. Acceptance means that some witness works for those coins. The acceptance probability is at least $2/3$ on members and at most $1/3$ on nonmembers. Both strings have polynomial length.
