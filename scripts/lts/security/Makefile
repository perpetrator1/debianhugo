SCRIPTSBASE=../..
CUR_DIR=lts/security

include $(SCRIPTSBASE)/Makefile.scripts

DLADATA := $(SCRIPTSBASE)/$(CUR_DIR)/data/dla.data $(SCRIPTSBASE)/$(CUR_DIR)/data/dla.fixes
DLARDF := dla.rdf
DLALONGRDF := dla-long.rdf
DESTDLARDF := $(STATICDIR)/$(DLARDF)
DESTDLALONGRDF := $(STATICDIR)/$(DLALONGRDF)

$(DLARDF): $(DLADATA)
	../../security/mk-dsa-dla-list -f DLA 30
	mv index.rdf $@

$(DLALONGRDF): $(DLADATA)
	../../security/mk-dsa-dla-list -F DLA 30
	mv index.rdf $@

install:: $(DESTDLARDF) $(DESTDLALONGRDF)

$(DESTDLARDF): $(STATICDIR)/%: %
	@test -d $(STATICDIR) || mkdir -m g+w -p $(STATICDIR)
	install -m 664 -p $< $(STATICDIR)
$(DESTDLALONGRDF): $(STATICDIR)/%: %
	@test -d $(STATICDIR) || mkdir -m g+w -p $(STATICDIR)
	install -m 664 -p $< $(STATICDIR)

$(SCRIPTSBASE)/$(CUR_DIR)/data/dla.data: force
	cd $(SCRIPTSBASE)/$(CUR_DIR) && make -C data dla.data

$(SHORTCODEDIR)/dla.html: $(SCRIPTSBASE)/$(CUR_DIR)/data/dla.data
	cd  $(SCRIPTSBASE)/$(CUR_DIR) && ../../security/mk-dsa-dla-list DLA 350 > "$@"

clean::
	rm -f $(DLARDF) $(DLALONGRDF)
	rm -f $(SHORTCODEDIR)/dla.html
	rm -f $(SCRIPTSBASE)/$(CUR_DIR)/data/description.yaml
	rm -f $(SCRIPTSBASE)/$(CUR_DIR)/.rebuild-DLA
	cd $(SCRIPTSBASE)/$(CUR_DIR)/data && make clean

all:: $(DLARDF) $(DLALONGRDF)

map := $(STATICDIR)/map-dla.txt

$(map): $(SHORTCODEDIR)/dla.html
	../../security/mk-dsa-dla-list -s DLA 90000 | perl -pane '/(DLA-)(\d+)-1/p && print "$$2 $${^POSTMATCH}";s/^DLA-//;' > $(map)

install:: $(map)

cleandest::
	rm -f $(DESTDLARDF)
	rm -f $(DESTDLALONGRDF)
	rm -f $(map)

force:

