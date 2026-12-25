PAGES := $(patsubst pages/%.html,public/docs/%.html,$(wildcard pages/*.html))
SCRIPTS := scripts
ASSETS := assets

all: $(PAGES) assets-copy

assets-copy:
	mkdir -p public
	cp -r $(ASSETS) public/


public/docs/%.html: pages/%.html layout/before.html layout/after.html $(SCRIPTS)/buildpage.sh
	@mkdir -p public/docs
	$(SCRIPTS)/buildpage.sh $<




clean:
	rm -rf public/*



