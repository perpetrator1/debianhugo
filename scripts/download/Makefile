SCRIPTSBASE=..
CUR_DIR=download

include $(SCRIPTSBASE)/Makefile.scripts

install:: $(SHORTCODEDIR)/download/cdimage_mirrors_dropdown.html

$(SHORTCODEDIR)/download/cdimage_mirrors_dropdown.html: \
  $(SCRIPTSBASE)/mirror/mirror_list.pl $(SCRIPTSBASE)/mirror/Mirrors.masterlist
	$< -m $(word 2,$^) -t cdimages-dropdown > $@

