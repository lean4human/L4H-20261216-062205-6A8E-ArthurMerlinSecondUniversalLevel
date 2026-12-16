# Arthur Merlin languages in the second universal level

## Original statement

Every $L\in\mathrm{AM}$ belongs to $\Pi_2^P$. There are a deterministic polynomial time predicate $V$ and a polynomial length $m$ such that $$x\in L\iff\forall u\in\{0,1\}^{m(|x|)}\ \exists v\in\{0,1\}^{m(|x|)}\ V(x,u,v)=1.$$

## Source or original work

The discussion of the Shaltiel and Umans question on Open Problem Garden records this classical inclusion as known.

## Definitions and assumptions

Use binary languages and uniform deterministic polynomial time predicates. In $\mathrm{AM}$ Arthur sends uniform random bits, then Merlin sends a witness. Acceptance means that some witness works for those coins. The acceptance probability is at least $2/3$ on members and at most $1/3$ on nonmembers. Both strings have polynomial length.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Unconditional derandomization of Arthur-Merlin games

https://web.archive.org/web/20250218182013id_/http://www.openproblemgarden.org/op/unconditional_derandomization_of_mathcal_am

File SHA-256: 8c32a2bcadc7387317419a362c3f10e3f7a05d9753430d7f0b330eb808839d2c

Open Problem Garden, node 454, Discussion, universal containment

It is trivial to show that $ \mathcal{AM} \subseteq \Pi_2 $.
