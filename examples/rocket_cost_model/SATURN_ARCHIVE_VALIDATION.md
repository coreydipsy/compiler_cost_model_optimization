# Archive validation record

Validation performed in the available Python 3.12 environment on 2026-12-17.
No FireSim, GCC build, SPEC run or cost-model optimization was performed for
archive validation.

Final archive-completeness pass: the raw CHIA trace index now contains 120
records, including 22 root-level request/output/event/stderr records recovered
from scratch. All 120 archived files matched manifest byte counts and SHA-256.
The portable setup templates were parsed with PyYAML; the three edited
reproduction/architecture/methodology documents had no broken relative links.
The comprehensive V2 profile tests passed again (19 tests), and the i009
finalizer again reported the committed result totals. It was not run against a
hardware target.

## Passed

- Applied `i009-cumulative.patch` to a clean GCC checkout at
  `1b306039ac49f8ad91ca71d3de3150a3c9fa792a`; `git apply --check` passed and all
  13 source postimage hashes matched the manifest. `git apply` prints inherited
  whitespace warnings; the frozen source was not reformatted.
- Reconstructed the archived scratch branch from the sanitized common base
  `4f32f0146f2f759e2c654d7adb7d2fc4e53e453a`, replayed the five preserved
  commits and uncommitted patch, and verified 17 changed tracked files
  byte-for-byte against the scratch worktree.
- Comprehensive V2 profile tests: 19 passed.
- `profile.py` rendered the frozen i009 profile successfully.
- Final result generator reproduced the committed CSV and PNG byte-for-byte:
  21/22 valid, 10 improved, 10 neutral, 1 regressed, one s122 exclusion;
  family-balanced GM 1.331625x and case-weighted GM 1.454361x.
- Local Markdown targets in the 17 archive/campaign entry documents resolved.
- Newly written Markdown files pass `git diff --check`. A full staged whitespace
  scan also reports inherited formatting in the exact GCC patch, preserved
  scratch patch series and upstream TSVC_2 files; those artifacts remain
  byte-preserved for patch/source integrity.
- Secret-pattern scan of new documentation, patches, and preserved raw records
  found no AWS key, private key, embedded manager SSH endpoint or PEM path.
- Raw CHIA and scratch-script archive file hashes are listed in their manifests.
- Portable CHIA/SSH/environment templates contain placeholders only; no
  private endpoint, account, identity file content, or credentials were added.

## Existing suite status

`python3 -m unittest discover -s examples/rocket_cost_model/tests -q` attempted
258 tests and ended with 5 failures and 20 errors. Nine test modules could not
import because `pytest` is not installed in this environment. The remaining
errors/failures are in existing paired-campaign/search fixtures that do not
provide the current validated cycle-wrapper protocol identity or assert the
older receipt/state behavior. They do not touch the frozen compiler profile or
final result artifacts. The complete failure details should be reproduced in a
Python environment with the project's pytest dependency before attempting to
repair those independent tests.

## Limits of this validation

The clean patch test verifies source application and postimage integrity, not a
fresh GCC rebuild or bit-identical output binaries. Figure regeneration needs
Matplotlib; it was installed in this environment. Full FireSim reproduction
needs authorized private manager/worker/platform configuration that is not
stored in Git. See the [reproduction guide](SATURN_REPRODUCTION_GUIDE.md) and
[preservation manifest](SATURN_PRESERVATION_MANIFEST.md).

The personal-repository copy additionally rewrites reachable history to replace
host-specific instance IDs, public IP literals, and private machine paths.
Commit attribution and message sequence remain; commit hashes necessarily
differ. The final result generator and raw CHIA hash manifest are revalidated
after sanitization. Both archived I010 evidence bundles were retained with host IDs, paths, and IP literals redacted; their receipt hashes were updated and verified. Adapter tests passed (146), and no sensitive-pattern hits remained in either tarball. See [SATURN_PUBLICATION_REDACTIONS.md](SATURN_PUBLICATION_REDACTIONS.md).

## Personal-repository publication validation

The sanitized public tree was checked on 2026-12-17 before publication. The
updated history retains 800 source commits in order and author/committer
attribution; source commit IDs change because private worker IDs, IP literals,
and personal filesystem roots were redacted. Public AGFI/AFI identities were
checked to remain intact. The scratch patch archive now points at the sanitized
common-base commit recorded in its manifest.

- 146 generic-C FireSim adapter tests and 19 comprehensive V2 profile tests
  passed.
- The finalizer regenerated the committed CSV, chart, and summary: 21/22 valid,
  10 improved, 10 neutral, one regression, one s122 exclusion; family-balanced
  GM 1.331625x and case-weighted GM 1.454361x.
- The i009 patch applied to a fresh GCC checkout at the pinned parent; all 13
  postimage hashes and the patch SHA-256 matched. The frozen profile SHA-256
  matched its published identity.
- All 120 raw CHIA records, 27 local scripts, and seven scratch patch-series
  files matched their regenerated manifests. Both retained I010 tarballs had
  zero worker-ID, IP, private-path, or credential-pattern hits; receipt hashes
  matched the sanitized archive bytes.
- 452 relative Markdown links across the root entry point and linked technical
  documents resolved.

The history scan found AWS-key-shaped and GitHub-token-shaped literals only in
established bogus-authentication test fixtures; they are not credentials. No private key,
manager endpoint, live worker address, or licensed SPEC input was included.
