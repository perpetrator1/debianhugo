DIRS := scripts

DIRS-install := $(addsuffix -install,$(DIRS))
DIRS-clean := $(addsuffix -clean,$(DIRS))
DIRS-cleandest := $(addsuffix -cleandest,$(DIRS))

DEST ?= ./public

.SUFFIXES: 
.PHONY: install all clean $(DIRS) $(DIRS-install) $(DIRS-clean) $(DIRS-cleandest) list-dirs

all: $(DIRS)

install: $(DIRS-install) package-install hugo-build
clean: $(DIRS-clean)
cleandest: $(DIRS-cleandest)

$(DIRS-install):
	$(MAKE) -C $(subst -install,,$@) install

$(DIRS-clean):
	$(MAKE) -C $(subst -clean,,$@) clean

$(DIRS-cleandest):
	$(MAKE) -C $(subst -cleandest,,$@) cleandest

$(DIRS):
	$(MAKE) -C $@

package-install:
	npm install

hugo-build:
	hugo --destination=$(DEST)

list-dirs:
	@echo $(DIRS)
