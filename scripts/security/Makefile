SCRIPTSBASE=..
CUR_DIR=security

include $(SCRIPTSBASE)/Makefile.scripts

DSADATA := $(SCRIPTSBASE)/$(CUR_DIR)/data/dsa.data $(SCRIPTSBASE)/$(CUR_DIR)/data/dsa.fixes
DSARDF := dsa.rdf
DSALONGRDF := dsa-long.rdf
DESTDSARDF := $(STATICDIR)/$(DSARDF)
DESTDSALONGRDF := $(STATICDIR)/$(DSALONGRDF)

$(DSARDF): $(DSADATA)
	./mk-dsa-dla-list -f DSA 3O
	mv index.rdf $@

$(DSALONGRDF): $(DSADATA)
	./mk-dsa-dla-list -F DSA 30
	mv index.rdf $@

install:: $(DESTDSARDF) $(DESTDSALONGRDF)

$(DESTDSARDF): $(STATICDIR)/%: %
	@test -d $(STATICDIR) || mkdir -m g+w -p $(STATICDIR)
	install -m 664 -p $< $(STATICDIR)
$(DESTDSALONGRDF): $(STATICDIR)/%: %
	@test -d $(STATICDIR) || mkdir -m g+w -p $(STATICDIR)
	install -m 664 -p $< $(STATICDIR)

$(SCRIPTSBASE)/$(CUR_DIR)/data/dsa.data: force
	cd $(SCRIPTSBASE)/$(CUR_DIR) && make -C data dsa.data

$(SHORTCODEDIR)/dsa.html: $(SCRIPTSBASE)/$(CUR_DIR)/data/dsa.data
	cd  $(SCRIPTSBASE)/$(CUR_DIR) && ./mk-dsa-dla-list DSA 350 > "$@"

clean::
	rm -f $(DSARDF) $(DSALONGRDF)
	rm -f $(SHORTCODEDIR)/dsa.html
	rm -f $(SCRIPTSBASE)/$(CUR_DIR)/data/description.yaml
	rm -f $(SCRIPTSBASE)/$(CUR_DIR)/.rebuild-DSA
	cd $(SCRIPTSBASE)/$(CUR_DIR)/data && make clean

all:: $(DSARDF) $(DSALONGRDF)

map := $(STATICDIR)/map-dsa.txt

$(map): $(SHORTCODEDIR)/dsa.html
	./mk-dsa-dla-list -s DSA 90000 | perl -pane '/(DSA-)(\d+)-1/p && print "$$2 $${^POSTMATCH}";s/^DSA-//;' > $(map)

install:: $(map)

cleandest::
	rm -f $(DESTDSARDF)
	rm -f $(DESTDSALONGRDF)
	rm -f $(map)

force:

