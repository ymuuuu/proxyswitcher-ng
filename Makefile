export THEOS_PACKAGE_SCHEME = rootless

# The dpkg architecture tag names the jailbreak's package flavour, not the CPU:
#
#   iphoneos-arm64   standard rootless (Dopamine, palera1n), on every device,
#                    A12+ included
#   iphoneos-arm64e  RootHide
#
# dpkg and Sileo only offer a package whose tag matches the jailbreak's
# `dpkg --print-architecture`, so CI builds the same payload twice, once per
# tag, and the Sileo repo carries both. Each jailbreak sees only its own.
# Issue #20: tagging every build arm64e hid the tweak from standard Dopamine.
#
# Pick the tag with PSN_PACKAGE_ARCH on the make command line. The default is
# RootHide, which is what the test devices run.
#
# It must be set here, not only in ./control: theos evaluates
# $(THEOS_PROJECT_DIR)/control before THEOS_PROJECT_DIR is populated, so the
# Architecture field in control is never read. `override` is what survives
# package.mk clearing the variable.
#
# This is packaging metadata only. It does not change what is compiled: the
# daemon stays arm64-only (see proxyswitcherd/Makefile) and the prefs bundle
# stays fat arm64 + arm64e (see prefs/Makefile).
PSN_PACKAGE_ARCH ?= iphoneos-arm64e
override THEOS_PACKAGE_ARCH := $(PSN_PACKAGE_ARCH)

include $(THEOS)/makefiles/common.mk

SUBPROJECTS += proxyswitcherd
SUBPROJECTS += prefs


include $(THEOS)/makefiles/aggregate.mk
