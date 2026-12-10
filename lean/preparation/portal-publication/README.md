# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jiang–Liu–Wang §7(ii): Multiple state transfer on more than four vertices of an oriented nonabelian Cayley graph

## Original statement

    Let $G$ be a finite nonabelian group, and let $C\subseteq G$ be a connection set with $C\cap C^{-1}=\varnothing$, where $C^{-1}=\{h^{-1}:h\in C\}$. The oriented Cayley graph $\Gamma=\operatorname{Cay}(G,C)$ has vertex set $G$ and an arc $x\to xh$ for every $x\in G$ and $h\in C$. Define its real skew-adjacency matrix $A$ by
    $$
    A_{x,y}=\begin{cases}
    1,&x^{-1}y\in C,\\
    -1,&y^{-1}x\in C,\\
    0,&\text{otherwise}.
    \end{cases}
    $$
    Equivalently, $A_{x,y}=\sum_{h\in C}(\mathbf{1}_{xh=y}-\mathbf{1}_{xh^{-1}=y})$. The continuous-time evolution is $U(t)=\exp(tA)$. Write $e_u$ for the coordinate unit column at $u$.
    
    Does there exist such a group $G$, connection set $C$, and subset $W\subseteq G$ with $|W|>4$ such that for every ordered pair of distinct vertices $u,v\in W$, there exists a real time $t>0$ satisfying
    $$
    U(t)e_u=\pm e_v?
    $$
    This is multiple state transfer (MST) on a transfer set of size greater than four.

## Source or original work

    Ming Jiang, Xiaogang Liu and Jing Wang, Perfect state transfer in oriented abelian Cayley graphs, arXiv:2612.14991v1 (9 December 2026). §7(ii), “Transfer subsets of larger size,” paragraph S7.I1.ix2.p1.1. PST and MST are defined in §1, (1.2)–(1.3), and the skew-adjacency convention is given in §2, (2.1)–(2.2).

## Definitions and assumptions

    The graph is finite, simple, unweighted and oriented, with the row-source convention and real column-state evolution of (1.2)–(1.3). The group is nonabelian, meaning $ab\ne ba$ for some $a,b\in G$. The inverse-disjoint condition excludes the identity from $C$. The MST requirement forces $C$ to be nonempty. Transfer times and signs may depend on the ordered pair. No normality, connectedness, or prescribed group order is added to the question.
