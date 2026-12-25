PAGES := $(patsubst pages/%.html,public/%.html,$(wildcard pages/*.html))
SCRIPTS := scripts
ASSETS := assets

all: $(PAGES) assets-copy

assets-copy:
	mkdir -p public
	cp -r $(ASSETS) public/


public/: $(ASSETS)
	mkdir -p public
	cp -r $(ASSETS)/* public/

public/%.html: pages/%.html layout/before.html layout/after.html $(SCRIPTS)/buildpage.sh
	@mkdir -p public
	$(SCRIPTS)/buildpage.sh $<




clean:
	rm -rf public/*



