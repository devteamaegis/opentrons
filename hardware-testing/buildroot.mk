################################################################################
#
# python-opentrons-hardware-testing
#
################################################################################
OT_PYTHON := python3
include $(BR2_EXTERNAL_OPENTRONS_MONOREPO_PATH)/scripts/python.mk

OT_PYTHON := python3

define OTHARDWARE_TESTING_CALL_PBU
	$(shell python3 $(BR2_EXTERNAL_OPENTRONS_MONOREPO_PATH)/scripts/python_build_utils.py hardware-testing $(or $(OPENTRONS_PROJECT),robot-stack) $(1))
endef

PYTHON_OPENTRONS_HARDWARE_TESTING_VERSION = $(call OTHARDWARE_TESTING_CALL_PBU,get_version)
PYTHON_OPENTRONS_HARDWARE_TESTING_LICENSE = Apache-2
PYTHON_OPENTRONS_HARDWARE_TESTING_LICENSE_FILES = $(BR2_EXTERNAL_OPENTRONS_MONOREPO_PATH)/LICENSE
PYTHON_OPENTRONS_HARDWARE_TESTING_SETUP_TYPE = hatch
PYTHON_OPENTRONS_HARDWARE_TESTING_SITE_METHOD = local
PYTHON_OPENTRONS_HARDWARE_TESTING_SITE = $(BR2_EXTERNAL_OPENTRONS_MONOREPO_PATH)
PYTHON_OPENTRONS_HARDWARE_TESTING_SUBDIR = hardware-testing
PYTHON_OPENTRONS_HARDWARE_TESTING_POST_INSTALL_TARGET_HOOKS = PYTHON_OPENTRONS_HARDWARE_TESTING_INSTALL_VERSION
PYTHON_OPENTRONS_HARDWARE_TESTING_DEPENDENCIES = host-python-hatch-vcs-tunable host-python-hatch-dependency-coversion
PYTHON_OPENTRONS_HARDWARE_TESTING_ENV = \
  HATCH_VCS_TUNABLE_TAG_PATTERN="$(call git_tag_regex_for_project,$(PROJECT))" \
  HATCH_VCS_TUNABLE_RAW_OPTIONS="$(call hatch_raw_options_for_project,$(PROJECT));root=$(shell realpath --relative-to=$(PYTHON_OPENTRONS_HARDWARE_TESTING_BUILDDIR) $(BR2_EXTERNAL_OPENTRONS_MONOREPO_PATH))"

define PYTHON_OPENTRONS_HARDWARE_TESTING_INSTALL_VERSION
	echo '$(call OTHARDWARE_TESTING_CALL_PBU,dump_br_version)' > $(BINARIES_DIR)/opentrons-hardware-testing-version.json
endef

ot_hardware_testing_name := python-opentrons-hardware-testing

export OPENTRONS_GIT_DIR=$(BR2_EXTERNAL_OPENTRONS_MONOREPO_PATH)

# Calling inner-python-package directly instead of using python-package macro
# because our directory layout doesn’t conform to buildroot’s expectation of
# having the directory name be the package name
$(eval $(call inner-python-package,$(ot_hardware_testing_name),$(call UPPERCASE,$(ot_hardware_testing_name)),$(call UPPERCASE,$(ot_hardware_testing_name)),target))
