The permission-card resource's shared data model and inspection operations.

The `permission-card` capability itself is defined as a bare resource in
`golem:core/types` so that it can travel inside a `schema-value-tree` as an
opaque, unforgeable handle. This interface exposes only safe inspection
operations over that handle plus the records and variants the other
permissions interfaces reference. Components that only need to *hold and
pass* cards — most tools and middleware — import only this interface.