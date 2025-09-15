#!/bin/bash

set -o errexit
set -o nounset
set -o pipefail

# Add the new json type that we use to store the limit per node field in the OCI spec to the type
# definitions for the json parser. 
# readonly json_defs_file="libocispec/runtime-spec/schema/defs.json"
# jq --indent 4 -s '.[0] * .[1]' $json_defs_file \
#     defs-json-limit-per-node-patch.json > tmp.json
# mv tmp.json $json_defs_file

# Add the memory limit per node field to the OCI spec.
readonly linux_config_schema_file="libocispec/runtime-spec/schema/config-linux.json"
jq --indent 4 -s '.[0] * .[1]' $linux_config_schema_file \
    oci-linux-resources-limit-per-node-patch.json > tmp.json
mv tmp.json $linux_config_schema_file
