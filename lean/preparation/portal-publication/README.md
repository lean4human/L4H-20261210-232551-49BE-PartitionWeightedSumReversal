# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Reversal and the weighted sum of an integer partition

## Original statement

    Let $y=(y_1,\ldots,y_k)$ be an integer partition of $n$, written in weakly decreasing order. Let $W$ denote the one-based weighted sum. Prove that reversing the order of the parts preserves divisibility of the weighted sum by $n$.
    
    $$n\mid W(y_1,\ldots,y_k)\quad\Longleftrightarrow\quad n\mid W(y_k,\ldots,y_1).$$

## Source or original work

    Gus Wiseman (2023), OEIS A362559, COMMENTS, the entry beginning “Conjecture” on reversal.

## Definitions and assumptions

    The parts are positive integers in weakly decreasing order, so $y_1\ge\cdots\ge y_k>0$ for a nonempty list, and $\sum_{i=1}^{k}y_i=n$. The one-based weighted sum of any list of parts is
    
    $$W(y_1,\ldots,y_k)=\sum_{i=1}^{k} i\,y_i.$$
    
    The reversed list is used in its given order to compute its weighted sum. The natural-number formulation includes the empty partition of $0$, with empty sums equal to $0$ and $0\mid 0$ interpreted as divisibility.
