# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# Host build steps only. The store constructs terms. Only the kernel admits them.
OMC ?= ../omega-mv/seed/out/omc
MAC_OMC ?= $(HOME)/.local/bin/omc
SOURCE ?= specs/native/core.evp
BASE ?=
UNITS := evidentia_store evidentia_kernel_v2
.DELETE_ON_ERROR:
.PHONY: native native-macos prove prove-macos check-native check-native-macos
native: $(addprefix build/,$(UNITS))
native-macos: $(addprefix build/macos/,$(UNITS))

build/%: src/%.om $(OMC)
	mkdir -p build
	"$(OMC)" < $< > $@.tmp
	chmod 755 $@.tmp
	mv $@.tmp $@

# Omit the optional Linux mmap fast path. The shared pread path and the
# complete type checker are identical on both targets.
.PRECIOUS: build/macos/%.om
build/macos/%.om: src/%.om
	mkdir -p build/macos
	printf 'target a64macos\n' > $@
	sed '/^[ ]*note LINUX_MAP_BEGIN$$/,/^[ ]*note LINUX_MAP_END$$/d' $< >> $@

build/macos/%: build/macos/%.om $(MAC_OMC)
	"$(MAC_OMC)" < $< > $@.tmp
	chmod 755 $@.tmp
	codesign -f -s - $@.tmp
	mv $@.tmp $@

prove: native
prove-macos: native-macos
prove prove-macos:
	@dir=$$(mktemp -d build/author.XXXXXXXX) && \
	bin=$(if $(filter prove-macos,$@),build/macos,build) && \
	"$$bin/evidentia_store" author "$(SOURCE)" "$$dir/proof.omev2" $(if $(BASE),"$(BASE)") && \
	"$$bin/evidentia_kernel_v2" --verify-v2 "$$dir/proof.omev2" $(if $(BASE),,--no-axioms) && \
	printf 'Checked %s/proof.omev2\n' "$$dir"

check-native: native
check-native-macos: native-macos
check-native check-native-macos:
	@set -e; dir=$$(mktemp -d build/check.XXXXXXXX); \
	bin=$(if $(filter check-native-macos,$@),build/macos,build); \
	store="$$bin/evidentia_store"; kernel="$$bin/evidentia_kernel_v2"; \
	"$$store" author specs/native/core.evp "$$dir/core"; \
	"$$kernel" --verify-v2 "$$dir/core" --no-axioms; \
	"$$store" author specs/native/induction.evp "$$dir/induction"; \
	"$$store" author specs/native/arithmetic.evp "$$dir/arithmetic" "$$dir/induction"; \
	"$$kernel" --verify-v2 "$$dir/arithmetic" --no-axioms \
	  --require-root f9ff1ecb3b92405fda2d007c30fc7575058b252acd03589dc7110a8549db23b6; \
	"$$store" disassemble "$$dir/arithmetic" > "$$dir/arithmetic.dag"; \
	"$$store" assemble "$$dir/arithmetic.dag" "$$dir/roundtrip"; \
	cmp "$$dir/roundtrip" "$$dir/arithmetic"; \
	"$$store" author specs/native/wrong.evp "$$dir/wrong"; \
	"$$store" author specs/native/shadow.evp "$$dir/shadow"; \
	"$$store" author specs/native/circular.evp "$$dir/circular" "$$dir/induction"; \
	rc=0; "$$kernel" --verify-v2 "$$dir/wrong" || rc=$$?; test "$$rc" = 76; \
	rc=0; "$$kernel" --verify-v2 "$$dir/shadow" || rc=$$?; test "$$rc" = 75; \
	rc=0; "$$kernel" --verify-v2 "$$dir/circular" || rc=$$?; test "$$rc" = 75; \
	printf 'Native proof tests passed in %s\n' "$$dir"
