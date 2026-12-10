TARGET := magazine.pdf
SAMPLE ?= 0

ROOTDIR := ./
PAGEDIR := ./pages
SAMPLEDIR := ./samples
SAMPLEPAGEDIR := $(SAMPLEDIR)/pages
SAMPLERESOURCEDIR := $(SAMPLEDIR)/resources
COMPONENTDIR := ./components
RESOURCEDIR := ./resources
BUILDDIR := ./build
THEME := $(ROOTDIR)/theme.typ
UTIL := $(ROOTDIR)/util.typ

# entry point and pages
ifeq ($(SAMPLE),1)
MAIN_PAGE := $(ROOTDIR)/sample_main.typ
TARGET := sample_$(TARGET)
PAGES := $(shell find $(SAMPLEPAGEDIR) -type f -name "*.typ")
RESOURCEDIRS := $(RESOURCEDIR) $(SAMPLERESOURCEDIR)
else
MAIN_PAGE := $(ROOTDIR)/main.typ
PAGES := $(shell find $(PAGEDIR) -type f -name "*.typ")
RESOURCEDIRS := $(RESOURCEDIR)
endif
COMPONENTS := $(shell find $(COMPONENTDIR) -type f -name "*.typ")
RESOURCES := $(shell find $(RESOURCEDIRS) -type f \( -name "*.typ" -o -name "*.bib" -o -name "*.yml" -o -name "*.yaml" -o -name "*.png" \))

.PHONY : all watch clean open

all : $(BUILDDIR)/$(TARGET)

$(BUILDDIR)/$(TARGET) : $(MAIN_PAGE) $(PAGES) $(COMPONENTS) $(RESOURCES) $(THEME) $(UTIL)
	mkdir -p $(BUILDDIR)
	typst compile $< $@ --root $(ROOTDIR)

watch : $(MAIN_PAGE)
	mkdir -p $(BUILDDIR)
	typst watch $< $(BUILDDIR)/$(TARGET) --root $(ROOTDIR)

clean :
	rm -rf $(BUILDDIR)/*

open :
	open $(BUILDDIR)/$(TARGET)
