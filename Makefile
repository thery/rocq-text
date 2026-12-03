# rocq-text: three opam packages (see README.md and meta.yml)
#   rocq-prooftext  lexicon/ (Lexicon) and prooftext/ (ProofText)
#   rocq-xtext      xtext/ (XText)            needs rocq-prooftext
#   rocq-cyp        cyp/vernac/ (CypV), cyp   needs rocq-prooftext
#
#   make                 the three parts (from the sources, one repository)
#   make prooftext | xtext | cyp
#   make test            the tests of all parts (switch elpi5, see README.md)
#   make install PART=prooftext|xtext|cyp   (default: all three; BINDIR for cyp)
#   make clean
ROCQ = rocq c
LQ = -Q ../lexicon Lexicon
USERCONTRIB = $(shell rocq -where)/user-contrib
BINDIR ?= $(dir $(shell which rocq))

all: prooftext xtext cyp

prooftext:
	cd prooftext && $(ROCQ) -Q . ProofText Tactics.v
	cd prooftext && $(ROCQ) $(LQ) -Q . ProofText Convert.v
	cd prooftext && $(ROCQ) $(LQ) -Q . ProofText Typst.v

# xtext/Makefile builds ExtractText.vo, then its examples (which are its tests)
xtext: prooftext
	$(MAKE) -C xtext ExtractText.vo

cyp: prooftext
	cd cyp && dune build ./bin/cyp.exe
	cd cyp/vernac && $(ROCQ) -Q . CypV -Q ../../lexicon Lexicon -Q ../../prooftext ProofText Gaps.v
	cd cyp/vernac && $(ROCQ) -Q . CypV -Q ../../lexicon Lexicon -Q ../../prooftext ProofText Cyp.v

test: all
	cd lexicon && $(ROCQ) -Q . Lexicon check.v
	cd prooftext && $(ROCQ) $(LQ) -Q . ProofText check.v
	cd prooftext && $(ROCQ) $(LQ) -Q . ProofText check_maths.v
	cd prooftext && $(ROCQ) $(LQ) -Q . ProofText lia_guard_check.v
	$(MAKE) -C xtext all
	bash cyp/examples_check.sh
	sh cyp/tutorial/check.sh
	cd prooftext && bash convert_check.sh
	sh prooftext/typst/check.sh

# [install DIR FILES]: the files, with their paths below the part's directory
define install_files
	mkdir -p $(1) && for f in $(2); do mkdir -p $(1)/$$(dirname $$f) && cp $$f $(1)/$$f; done
endef

PART ?= all
install: $(if $(filter all,$(PART)),install-prooftext install-xtext install-cyp,install-$(PART))

install-prooftext:
	cd lexicon && $(call install_files,$(USERCONTRIB)/Lexicon,*.elpi)
	cd prooftext && $(call install_files,$(USERCONTRIB)/ProofText,*.elpi Tactics.v Tactics.vo Tactics.glob Convert.v Convert.vo Typst.v Typst.vo)

install-xtext:
	cd xtext && $(call install_files,$(USERCONTRIB)/XText,ExtractText.v ExtractText.vo ExtractText.glob elpi/*.elpi)

install-cyp:
	cd cyp/vernac && $(call install_files,$(USERCONTRIB)/CypV,Gaps.v Gaps.vo Cyp.v Cyp.vo elpi/*.elpi)
	mkdir -p $(BINDIR) && cp cyp/_build/default/bin/cyp.exe $(BINDIR)/cyp

clean:
	$(MAKE) -C xtext clean
	cd cyp && dune clean
	find lexicon prooftext cyp/vernac -name '*.vo*' -o -name '*.glob' | xargs rm -f

.PHONY: all prooftext xtext cyp test install install-prooftext install-xtext install-cyp clean
