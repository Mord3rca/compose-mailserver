#!/bin/bash

set -eu -o pipefail

ROOTDIR="$(dirname $(realpath ${BASH_SOURCE[0]}))"
OUTDIR="${ROOTDIR}/out"
ARTIFACTSDIR="${ROOTDIR}/artifacts"

export ROOTDIR
export OUTDIR
export ARTIFACTSDIR

rm -rf "${OUTDIR}"
mkdir -p "${OUTDIR}" "${ARTIFACTSDIR}"

source "tools/configreader"
source "tools/utils"

run_script() {
	local script="${1}"

	(
		export WORKDIR="$(dirname "${script}")"
		source "${script}"
	)
}


mapfile -t scripts < <(find "${ROOTDIR}/services" -name 'generate')
for script in "${scripts[@]}"; do
	run_script "${script}" || {
		echo "ERR: Failed to run ${script}"
		exit 1
	} >&2
done

cp .config out/

mapfile -t packaging < <(find "${ROOTDIR}/packaging" -name 'generate')
for script in "${packaging[@]}"; do
	run_script "${script}" || {
		echo "ERR: Failed to run packaging script (${script})"
		exit 1
	} >&2
done
