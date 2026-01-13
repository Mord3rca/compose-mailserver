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

while read -r src; do
	# shellcheck source=/dev/null
	source "${src}"
done < <(find tools/lib -maxdepth 1 -type f | sort)

run_script() {
	local script="${1}"

	(
		export WORKDIR="$(dirname "${script}")"
		#shellcheck source=/dev/null
		source "${script}"
	)
}

run_scripts() {
	local directory="${1}"
	local ccallback="${2:-true}"
	local name scripts

	mapfile -t scripts < <(find "${directory}" -name 'generate' | sort)
	for script in "${scripts[@]}"; do
		IFS=/ read -r name _ <<<"${script##${directory}/}"
		"${ccallback}" "${name}" || continue
		run_script "${script}" || {
			echo "ERR: Failed to run ${script}"
			exit 1
		} >&2
	done
}

run_scripts "${ROOTDIR}/milters" config_is_milter_enable
run_scripts "${ROOTDIR}/services" config_is_service_enable

cp .config out/

package_manager_finalize

run_scripts "${ROOTDIR}/packaging" config_is_packaging_enable
