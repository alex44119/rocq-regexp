COQDOCFLAGS ?= --toc --utf8 --lib-subtitles --parse-comments --interpolate \
			   --with-header doc/header.html \
			   --with-footer doc/footer.html \
			   --title "A Play on Regular Expressions"
export COQDOCFLAGS

all: Makefile.rocq
	@+$(MAKE) -f Makefile.rocq all

doc: Makefile.rocq
	@+$(MAKE) -f Makefile.rocq html
	@cp doc/custom.css html/coqdoc.css
	@cp doc/README.html html/index.html
	@sed -i '' 's|theories/Reg\.v|Regex.Reg.html|g' html/index.html
	@sed -i '' 's|theories/RegAccept\.v|Regex.RegAccept.html|g' html/index.html
	@sed -i '' 's|theories/Util\.v|Regex.Util.html|g' html/index.html
	@sed -i '' 's|theories/Extraction\.v|Regex.Extraction.html|g' html/index.html
	@sed -i '' 's|ROCQ compile Regex\.Reg\.html|ROCQ compile theories/Reg.v|g' html/index.html
	@sed -i '' 's|ROCQ compile Regex\.RegAccept\.html|ROCQ compile theories/RegAccept.v|g' html/index.html
	@sed -i '' 's|ROCQ compile Regex\.Util\.html|ROCQ compile theories/Util.v|g' html/index.html
	@sed -i '' 's|ROCQ compile Regex\.Extraction\.html|ROCQ compile theories/Extraction.v|g' html/index.html

clean: Makefile.rocq
	@+$(MAKE) -f Makefile.rocq cleanall
	@rm -f Makefile.rocq Makefile.rocq.conf
	@rm -rf html latex

Makefile.rocq: _RocqProject
	rocq makefile -f _RocqProject -o Makefile.rocq

force _RocqProject Makefile: ;

%: Makefile.rocq force
	@+$(MAKE) -f Makefile.rocq $@

.PHONY: all clean force doc doc-spec