SCRIPTSBASE=..
CUR_DIR=download
MIRRORURL=https://mirror-master.debian.org/status/Mirrors.masterlist

include $(SCRIPTSBASE)/Makefile.scripts

install:: fetch-url $(SHORTCODEDIR)/download/cdimage_mirrors_dropdown.html

fetch-url:
	wget --timeout=60 -q -N -P $(SCRIPTSBASE)/mirror $(MIRRORURL)

$(SHORTCODEDIR)/download/cdimage_mirrors_dropdown.html: \
  $(SCRIPTSBASE)/mirror/mirror_list.pl $(SCRIPTSBASE)/mirror/Mirrors.masterlist
	$< -m $(word 2,$^) -t cdimages-dropdown > $@

clean::
	rm -f $(SCRIPTSBASE)/mirror/Mirrors.masterlist
