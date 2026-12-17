# Public-copy security and redaction record

The personal repository is a sanitized publication copy of canonical source
revision `1da4f2a1d4d96274c814ca56539999c58f27f327` on
`codex/saturn-cost-model-implementation`. The canonical repository and its
history were not modified.

## History preservation and transformations

The 800 reachable commits from the source branch were retained in order with
their author/committer names, email attribution, timestamps, and messages. The
commit IDs changed because file content was sanitized before publication. The
original source revision above is the provenance anchor; the personal copy's
history is independently traversable from its `main` branch.

The history rewrite replaced the two host-specific EC2 worker IDs used by the
Rocket + Saturn lane, the two routable addresses recorded in manager/worker
research evidence, and the private home and scratch roots and canonical worktree path with explicit
placeholders. It also sanitized `research/ROCKET_RUNBOOK.md`, which contained
an active worker identifier and operational host details. The research files
remain available for their procedural and experimental content; placeholder
values must be restored only from an authorized private configuration source.

The Saturn generic-C FireSim adapter no longer embeds the two accepted worker
instance IDs in source. It now reads a comma-separated
`SATURN_ALLOWED_WORKER_IDS` allowlist from private operator configuration and
fails closed if the value is unset or malformed. A placeholder is shown in
`reproduction-templates/saturn.env.example`; do not commit a populated value.

## Evidence integrity

Performance cycle values, compiler/profile hashes, correctness outcomes,
benchmark identities, and the accepted public AGFI remain unchanged. Worker
identifiers in the performance CSV and receipts are redacted; this does not
change the measured cycles or the six family aggregates. The raw CHIA archive
and patch-series manifests are regenerated against the sanitized bytes. Hashes
inside historical receipts that identify external protected artifacts remain
as provenance fields; those private artifacts were not copied into this public
repository.

Both archived I010 FireSim evidence tarballs were retained. Their receipt,
UART and manager-log contents were sanitized for worker IDs, IP literals and
private paths, and their receipt hashes were updated to bind the sanitized
archives. No measurement values were changed.

The public copy contains no private SSH keys, AWS credentials, account IDs,
manager endpoints, live worker IPs, or licensed SPEC inputs. Two AWS-key-shaped
values in the source history are intentionally fake CHIA test-fixture values;
they are not credentials. The upstream CHIA README is retained under `docs/`.

## Reproduce or restore private target configuration

The reproduction guide clones this personal repository and uses relative paths
for the GCC patch and benchmark scripts. It does not require the source GitHub
repository or the original scratch worktree. Use the public compiler/profile
and benchmark instructions in `SATURN_REPRODUCTION_GUIDE.md`. For hardware access, an authorized platform
owner must restore the current worker allowlist, SSH alias/key, manager/worker
settings, accepted driver/rootfs/FPGA artifacts, and credentials from the
organization's protected configuration store. Verify hashes and admission
receipts before use. Do not treat placeholders in the runbook or templates as
valid host configuration.
