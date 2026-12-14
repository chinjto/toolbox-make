MAKE_ROOT := $(HOME)/.make

# include $(MAKE_ROOT)/common.mk

$(foreach module,$(MODULES),\
  $(eval include $(MAKE_ROOT)/$(module).mk))
