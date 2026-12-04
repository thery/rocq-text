# rocq-text: three opam packages (see README.md and meta.yml)
#   rocq-textformat  lexicon/ (Lexicon) and textformat/ (TextFormat)
#   rocq-prooftext      prooftext/ (ProofText)            needs rocq-textformat
#   rocq-cyp        cyp/vernac/ (CypV), cyp   needs rocq-textformat
#
#   make                 the three parts (from the sources, one repository)
#   make textformat | prooftext | cyp
#   make test-fast       the tests that need no Typst nor coq_tmp (run by the CI)
#   make test            the tests of all parts (current opam switch or OPAM_SWITCH, see README.md)
#   make install PART=textformat|prooftext|cyp   (default: all three; BINDIR for cyp)
#   make lint            ad hoc code signatures (tools/lint), part of test-fast
#   make clean
ROCQ = rocq c
LQ = -Q ../lexicon Lexicon
USERCONTRIB = $(shell rocq -where)/user-contrib
BINDIR ?= $(dir $(shell which rocq))

all: textformat prooftext cyp

textformat:
	cd textformat && $(ROCQ) -Q . TextFormat Tactics.v
	cd textformat && $(ROCQ) $(LQ) -Q . TextFormat Convert.v
	cd textformat && $(ROCQ) $(LQ) -Q . TextFormat Typst.v

# prooftext/Makefile builds ExtractText.vo, then its examples (which are its tests)
prooftext: textformat
	$(MAKE) -C prooftext ExtractText.vo ArithReals.vo

cyp: textformat
	cd cyp && dune build ./bin/cyp.exe
	cd cyp/vernac && $(ROCQ) -Q . CypV -Q ../../lexicon Lexicon -Q ../../textformat TextFormat Gaps.v
	cd cyp/vernac && $(ROCQ) -Q . CypV -Q ../../lexicon Lexicon -Q ../../textformat TextFormat Cyp.v

test-fast: all lint
	cd lexicon && $(ROCQ) -Q . Lexicon check.v
	cd textformat && $(ROCQ) $(LQ) -Q . TextFormat check.v
	cd textformat && $(ROCQ) $(LQ) -Q . TextFormat check_maths.v
	cd textformat && $(ROCQ) $(LQ) -Q . TextFormat lia_guard_check.v
	# prooftext's examples written in a copy and compared with the committed ones
	sh prooftext/examples_check.sh
	sh prooftext/tutorial/check.sh
	# the demos of cyp/vernac (Cyp Lemma, Cyp File, Proof blocks): each compiles
	cd cyp/vernac && for v in vc_demo vc_file bare_demo square_pos named_v wrong errors_v errors_file goal_file match_v; do \
	  $(ROCQ) -Q . CypV -Q ../../lexicon Lexicon -Q ../../textformat TextFormat $$v.v > /dev/null || exit 1; done
	bash cyp/examples_check.sh
	bash cyp/extract_check.sh
	sh cyp/tutorial/check.sh

# test-fast, then the converter (on the proposal's texts too, ../coq_tmp) and
# Typst (typst, qpdf); prooftext's example files compiled in place for them
test: test-fast
	# the texts with other switches (examples-NAME/) written afresh and compared
	sh prooftext/variants_check.sh
	$(MAKE) -C prooftext all
	cd textformat && bash convert_check.sh
	sh textformat/typst/check.sh

# [install DIR FILES]: the files, with their paths below the part's directory
define install_files
	mkdir -p $(1) && for f in $(2); do mkdir -p $(1)/$$(dirname $$f) && cp $$f $(1)/$$f; done
endef

PART ?= all
install: $(if $(filter all,$(PART)),install-textformat install-prooftext install-cyp,install-$(PART))

install-textformat:
	cd lexicon && $(call install_files,$(USERCONTRIB)/Lexicon,*.elpi)
	cd textformat && $(call install_files,$(USERCONTRIB)/TextFormat,*.elpi Tactics.v Tactics.vo Tactics.glob Convert.v Convert.vo Typst.v Typst.vo)

install-prooftext:
	cd prooftext && $(call install_files,$(USERCONTRIB)/ProofText,ExtractText.v ExtractText.vo ExtractText.glob ArithReals.v ArithReals.vo ArithReals.glob elpi/*.elpi)

install-cyp:
	cd cyp/vernac && $(call install_files,$(USERCONTRIB)/CypV,Gaps.v Gaps.vo Cyp.v Cyp.vo elpi/*.elpi)
	mkdir -p $(BINDIR) && cp cyp/_build/default/bin/cyp.exe $(BINDIR)/cyp

clean:
	$(MAKE) -C prooftext clean
	cd cyp && dune clean
	find lexicon textformat cyp/vernac -name '*.vo*' -o -name '*.glob' | xargs rm -f

.PHONY: site all textformat prooftext cyp test test-fast install install-textformat install-prooftext install-cyp clean

# the web site in _site/ (site.sh)
site:
	sh site.sh

# signatures of ad hoc code (tools/lint/README.md, KNOWN.md); part of test-fast
lint:
	cd tools/lint && dune build ./lint.exe
	tools/lint/_build/default/lint.exe .

.PHONY: lint
