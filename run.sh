#!/bin/bash

set -eu -o pipefail

ROOTDIR="$(dirname $(realpath ${BASH_SOURCE[0]}))"
OUTDIR="${ROOTDIR}/out"

export ROOTDIR
export OUTDIR

rm -rf "${OUTDIR}"
mkdir -p "${OUTDIR}"

run_script() {
	local script="${1}"

	( WORKDIR="$(dirname "${script}")" "${script}" )
}

scripts=(
	"${ROOTDIR}/services/dnszone/generate"
	"${ROOTDIR}/services/postfix/generate"
	"${ROOTDIR}/services/dovecot/generate"
	"${ROOTDIR}/services/opendkim/generate"
)

for script in "${scripts[@]}"; do
	run_script "${script}" || {
		echo "ERR: Failed to run ${script}"
		exit 1
	} >&2
done
