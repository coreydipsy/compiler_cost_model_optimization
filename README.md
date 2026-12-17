# Agentic Compiler Cost-Model Optimization

This repository preserves a hardware-aware GCC auto-vectorization study for a Rocket scalar core paired with the Saturn vector unit. The project asks whether a compiler cost model grounded in the target's execution and memory behavior can choose vector code that runs faster on real hardware.

The research was conducted in [CHIA](https://github.com/ucb-bar/chia), an agentic hardware/software co-design framework. The archive includes the CHIA infrastructure, proposal and feedback formats, source patches, hardware and compiler evidence, benchmark contracts, failed experiments, and the frozen final evaluation. This repository is intended to stand alone; the original canonical repository is not required to navigate or reproduce the local checks.

## Research contributions

- An integrated GCC 15.1.0 RISC-V cost-model patch and frozen i009 profile, with exact source and profile identities.
- A traceable CHIA optimization workflow that combines structural cost-model proposals with numerical profile search and hardware feedback.
- RTL-informed analysis of vector DIV/REM, VLEN/DLEN, floating-point service, contiguous and strided memory, indexed operations, segmented accesses, loop control, and startup terms.
- A fixed suite of 22 ordinary-C auto-vectorization configurations, including TSVC kernels; explicit-assembly probes remain architectural evidence, not compiler performance results.
- A consolidated comparison against external stock GCC on the same Rocket + Saturn FireSim target.

## Rocket + Saturn target

Rocket executes scalar code and provides its scalar integer divider. Saturn provides the RVV vector unit. The evaluated configuration has VLEN=256 bits, DLEN=128 bits, and a 128-bit memory beat. The design's vector integer divide is iterative across elements, unlike Rocket's scalar early-out divide. That difference is central to the model's vector DIV/REM cost.

```mermaid
flowchart LR
    C[Ordinary C loop] --> G[GCC loop vectorizer]
    G -->|scalar path| R[Rocket scalar core\nscalar DIV/REM]
    G -->|vector path| S[Saturn vector unit\nVLEN 256 / DLEN 128]
    S --> D[128-bit memory interface]
```

## Agentic optimization method

```mermaid
flowchart TD
    A[Hardware RTL and baseline GCC evidence] --> B[CHIA proposal with prior results]
    B --> C[Schema, novelty and source validation]
    C --> D[Compile candidate and inspect reports / assembly]
    D --> E[Correctness and code-identity gates]
    E --> F[Admitted FireSim measurement]
    F --> G[Feedback: improve, neutral, regress, invalid]
    G --> B
    F --> H[Freeze one integrated profile]
    H --> I[Matched stock-versus-candidate suite]
```

CHIA produced proposals and sequenced preparation tasks. Researchers reviewed RTL, selected evidence, inspected compiler decisions, and interpreted outcomes. Compiler builds, duplicate checks, correctness gates, hardware admission, watchdogs, result parsing, and feedback records are represented by committed scripts and receipts. The [methodology guide](examples/rocket_cost_model/SATURN_AGENTIC_METHODOLOGY.md) and [optimization history](examples/rocket_cost_model/SATURN_OPTIMIZATION_HISTORY.md) distinguish automated and assisted steps.

The campaign used two forms of optimization:

- **Structural optimization** changed which hardware costs GCC represents and where those terms enter its vectorizer profitability model.
- **Numerical optimization** searched coefficients in the resulting profile. Candidates were retained only when compiler decisions, correctness, and hardware results supported them. Identical executable code was not counted as a performance improvement.

## Key model ideas

The complete source conditions, original GCC accounting, formulas, parameter choices, evidence, and limits are in [architectural findings](examples/rocket_cost_model/SATURN_ARCHITECTURAL_FINDINGS.md). Selected i009 terms include:

| Cost component | i009 model summary |
|---|---|
| Vector integer DIV/REM | `issue + estimated_elements × element_service`; issue=1, element service=4 |
| Contiguous memory | 128-bit beat model with separate load/store service coefficients; load=1, store=4 |
| Direct-strided memory | Separate request costs; load=2, store=0; one-time entry cost=16; issue and optional loop-control corrections disabled |
| Indexed setup | Explicit setup term in addition to inherited gather/scatter request accounting |
| FP and integer instruction classes | Operation-specific issue/service hooks; neutral values preserve the parent cost where not selected |
| Segmented accesses | Scoped NF2 residual accounting; unsupported shapes retain parent costs |

These coefficients are GCC profitability units, not cycle conversions. The hardware findings explain which mechanisms the formulas approximate and which conclusions are demonstrated in performance results.

## Final evaluation

Frozen iteration 009 was compared with unmodified stock GCC across 21 valid matched workload configurations; TSVC s122 is excluded because stock GCC failed the fixed correctness oracle. Each valid workload has one paired target observation, so the aggregate is descriptive and not a repeated-sample confidence estimate.

- Family-balanced geometric mean: **1.331625×**.
- Case-weighted geometric mean: **1.454361×**.
- 10 improved, 10 unchanged within the report's threshold, 1 regressed, 1 excluded.
- Improvements are concentrated in integer DIV/REM, strided memory, and some portable TSVC cases. FP and reduction categories were effectively neutral.
- SPEC application work is preserved as preparation and research history; no SPEC execution cycles are claimed.

![Per-workload speedup over stock GCC, normalized to 1.0×](integrated-rocket-saturn-campaign-20261208/final-i009-speedups.png)

The [final report](integrated-rocket-saturn-campaign-20261208/final-i009-evaluation-status.md), [CSV](integrated-rocket-saturn-campaign-20261208/performance-results.csv), and underlying sanitized campaign evidence are authoritative for per-workload cycles, correctness, validity, sample counts, and code changes.

## Quick start

```sh
git clone --branch main https://github.com/coreydipsy/compiler_cost_model_optimization.git
cd compiler_cost_model_optimization
python3 integrated-rocket-saturn-campaign-20261208/scripts/finalize_i009_evaluation.py
```

This regenerates the final CSV, chart, and summary from archived evidence; it does not compile benchmarks or access FireSim. For compiler/profile reconstruction, dependencies, QEMU correctness screening, CHIA setup, authorized manager configuration, and measurement safeguards, start with the [reproduction guide](examples/rocket_cost_model/SATURN_REPRODUCTION_GUIDE.md).

## Documentation map

- [Project overview](examples/rocket_cost_model/SATURN_RESEARCH_OVERVIEW.md)
- [Setup and reproduction](examples/rocket_cost_model/SATURN_REPRODUCTION_GUIDE.md)
- [Agentic optimization methodology](examples/rocket_cost_model/SATURN_AGENTIC_METHODOLOGY.md)
- [Architectural findings and formulas](examples/rocket_cost_model/SATURN_ARCHITECTURAL_FINDINGS.md)
- [Compiler patch and frozen profile](examples/rocket_cost_model/candidates/saturn-comprehensive-v2/README.md)
- [Fixed benchmark suite and commands](integrated-rocket-saturn-campaign-20261208/README.md)
- [Optimization history](examples/rocket_cost_model/SATURN_OPTIMIZATION_HISTORY.md)
- [Final results](integrated-rocket-saturn-campaign-20261208/final-i009-evaluation-status.md)
- [Known limitations and future work](examples/rocket_cost_model/SATURN_KNOWN_LIMITATIONS.md)
- [Preservation manifest and recovery notes](examples/rocket_cost_model/SATURN_PRESERVATION_MANIFEST.md)
- [Public-copy security and redactions](examples/rocket_cost_model/SATURN_PUBLICATION_REDACTIONS.md)
- [Archive validation record](examples/rocket_cost_model/SATURN_ARCHIVE_VALIDATION.md)
- [CHIA infrastructure overview from the source repository](docs/CHIA_INFRASTRUCTURE_README.md)
- [Portable TSVC_2 source, license, and provenance](examples/rocket_cost_model/third_party/TSVC_2/README.md)

## Limitations and future work

The benchmark comparison uses a single valid paired observation per case. The cycle-counter validation and per-case validity scope are documented in the archive; results should not be read as repeated-trial confidence estimates. s122 remains excluded. Some detailed FP, indexed, segmented, and contiguous-beat terms improve model expressiveness without a demonstrated family-level speedup. FireSim access, credentials, generated toolchains and platform artifacts require authorized restoration; complete historical package locks were not available. See [known limitations](examples/rocket_cost_model/SATURN_KNOWN_LIMITATIONS.md) before extending the study.

Future work should first recover a reproducible locked toolchain and authorized platform environment, then repeat balanced evaluation on held-out workloads and validate the cycle counter independently. Any extension should preserve the current result as frozen i009 rather than silently replacing its identity.

## Acknowledgments, attribution, and license

The CHIA framework is maintained by UC Berkeley Architecture Research and is distributed under the repository's [BSD 3-Clause license](LICENSE). The portable TSVC_2 source retains its upstream license and provenance. Compiler source provenance and commit identity are documented with the GCC patch. Research commit authorship and the source branch's relevant history are preserved in this repository's Git history; the original CHIA README is retained at [docs/CHIA_INFRASTRUCTURE_README.md](docs/CHIA_INFRASTRUCTURE_README.md).

The Rocket + Saturn research archive was assembled by Corey Yu and collaborators recorded in the commit history and experiment artifacts. No independent license grant for third-party GCC, Chipyard, FireSim, or SPEC materials is implied; obtain those sources and licensed benchmark inputs from their authorized upstreams.
