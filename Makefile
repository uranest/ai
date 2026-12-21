# ai
# Native C libraries for this ura package: llama.cpp.

DEPS ?= $(HOME)/.ura/deps
.PHONY: all native check clean help

all: native

help:
	@echo "make         install llama C libraries if they are missing"
	@echo "make check   report os, arch, and whether the libraries are present"
	@echo "make clean   drop native copies in the llama wrapper"

native:
	@$(MAKE) -C "$(DEPS)/llama@0.0.1" native

check:
	@$(MAKE) -C "$(DEPS)/llama@0.0.1" check

clean:
	@$(MAKE) -C "$(DEPS)/llama@0.0.1" clean
