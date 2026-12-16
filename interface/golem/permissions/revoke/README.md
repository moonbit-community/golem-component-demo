Revocation of a permission card and its derivation DAG subtree.

`revoke-card` consumes the owned handle (the receiving component's
resource-table entry is deleted); the stored card is walked via the card
store's DAG descendant index. Returns the cut-subtree size.