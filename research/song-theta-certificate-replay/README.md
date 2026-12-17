# Certificate replay for the 17-vertex theta graph

Xidan Song’s computation excludes the remaining rotation of the theta graph with paths of lengths 2, 8 and 8. Branch zero fixes two of the three branching signs. The other six cases fix all three. The branch-zero certificate and its source formula came from Song’s release. [Paper, Section 6](https://arxiv.org/html/2612.06932v1#S6) · [Artifact guide and file digests](https://doi.org/10.5281/zenodo.24785780)

Lean 4.35.0 checked that a 267-clause subset of the branch-zero formula is unsatisfiable. The extractor checks the exact DIMACS SHA-256 before selecting clauses. The generated proof lists the original DIMACS clause numbers and original variable numbers. The kernel axiom audit lists `propext`, `Classical.choice` and `Quot.sound`.

The independent Python replay of Song’s binary LRAT proof accepted 2,114 additions for branch zero. The calibration proof passed 225,337 steps on its own rotation and was rejected at step 1 on the other rotation.

## Reproduce the Lean check

Extract the light archive as `song-light/` in this directory. From this directory run the following commands with Lean 4.35.0.

```sh
python3 -I extract_unit_core.py song-light/work/theta_2_8_8_rot1_sb_b0.cnf
python3 -I render_core_lean.py
lean --trust=0 -DwarningAsError=true SongBranchZero.lean
```

## Reproduce the binary LRAT replay

Save the original full ZIP as `song-full.zip` and the published checksum list as `song-download-guide.txt`. Verify the ZIP digest against the published value before running the replay. Put the .NET 9.0.321 SDK under `dotnet-sdk/`.

```sh
./dotnet-sdk/dotnet build song-light/work/lratcheck/lratcheck.csproj -c Release
python3 -I replay_full.py
```

The base CNF in the full ZIP has 1,867,610 clauses. The seven inputs contain that exact clause stream followed by the published two or three unit clauses. Lean checks that the seven branches exhaust all eight sign assignments.

```sh
python3 -I verify_branch_forms.py
lean --trust=0 -DwarningAsError=true BranchSplit.lean
```

The replay checks each CNF and LRAT digest before invoking Song’s checker. It writes the original checker output and a receipt for each successful case.

All seven cases verified from the hash-matched full ZIP. The run took 159.580 seconds including extraction.

| Case | Verified steps |
| --- | ---: |
| b0 | 2,114 |
| b1a | 3,772,436 |
| b1b | 3,845,188 |
| b2a | 8,578,065 |
| b2b | 6,853,112 |
| b3a | 8,578,197 |
| b3b | 11,773,182 |

 The general Conway conjecture remains open. Its Lean proof would require exclusions at arbitrary graph sizes and a link from the frozen drawing predicate to the relevant certificates. [Public census discussion](https://github.com/lean4human/L4H-20261217-082230-1774-ConwayEdgeBoundForPlaneThrackles/issues/3)

Codex with GPT-6 generated the subset proof and replay code. These contributions are shared under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
