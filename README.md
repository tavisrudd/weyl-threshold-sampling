# Recovering a Classical Weyl Law from One Bit per Sample

[![DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.25770433-blue.svg)](https://doi.org/10.5281/zenodo.25770433) · Originally published 2026-12-29 ([10.5281/zenodo.25770434](https://doi.org/10.5281/zenodo.25770434))

Tavis Rudd · December 2026

[Manuscript (PDF)](https://tavisrudd.github.io/weyl-threshold-sampling/main.pdf) · [TeX source](main.tex)

## Overview

A new collection of angles is drawn for every question. Choose an arc
radius and a threshold. Are there at least that many angles in the arc?
We record both settings. The answer is one bit.

For independent classical Weyl blocks of known total size $n$, recovering
the folded law at error probability $1/4$ takes order $n^6$ draws in the
worst case. A uniform radius and a threshold chosen after seeing it suffice.
Even full counts at adaptively chosen radii give the same order. Independent
uniform thresholds raise the cost to order $n^{13/2}$.

Theorem 1.2 gives the transition and the dependence on error probability.
The lower bound holds even for procedures that stop early.

## Building the paper

With Nix flakes enabled, run `make check` to compare a fresh build with
the supplied PDF byte for byte. Run `make update` after editing the sources.

## AI assistance

This project was developed with extensive assistance from OpenAI Codex and
Anthropic Claude. Under the author's direction, the systems assisted with
proof exploration, literature research, exact computation, verification,
and manuscript drafting and revision. The author checked the resulting
arguments, computations, code, and cited sources, reviewed and edited all
AI-assisted material, and assumes responsibility for all content.

## Citation

Tavis Rudd, *Recovering a Classical Weyl Law from One Bit per Sample*, December 2026, DOI [10.5281/zenodo.25770433](https://doi.org/10.5281/zenodo.25770433).

## License

Creative Commons Attribution 4.0 International. [License text](LICENSE)
