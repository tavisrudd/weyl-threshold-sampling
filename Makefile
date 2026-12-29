export SOURCE_DATE_EPOCH = 1767225600
export FORCE_SOURCE_DATE = 1
SHELL := /bin/bash
.PHONY: all check update
all: check
check update:
	nix develop .\#manuscript-pdf --command bash build.sh $@
