#!/usr/bin/env bash

set -euo pipefail

tool_name="glooctl"
repo="solo-io/gloo"
gloo_releases="https://api.github.com/repos/${repo}/releases"
glooctl_download_path="https://github.com/${repo}/releases/download"
curl_cmd="curl"
curl_with_args="${curl_cmd} -sL"
tmp_dir="${TMPDIR:-$(mktemp -d)}"
cache_file="${tmp_dir}/glooctl.releases"

tool_test="${tool_name} version"

trap 'test -d "${tmp_dir}"' EXIT

fail() {
	echo -e "asdf-${tool_name}: $*"
	exit 1
}

sort_versions() {
	sed 'h; s/[+-]/./g; s/.p\([[:digit:]]\)/.z\1/; s/$/.z/; G; s/\n/ /' |
		LC_ALL=C sort -t. -k 1,1 -k 2,2n -k 3,3n -k 4,4n -k 5,5n | awk '{print $2}'
}

# list_github_tags() {
# 	git ls-remote --tags --refs "$GH_REPO" |
# 		grep -o 'refs/tags/.*' | cut -d/ -f3- |
# 		sed 's/^v//' # NOTE: You might want to adapt this sed to remove non-version strings from tags
# }

get_all_versions() {
    if [ -n "$GITHUB_API_TOKEN" ]; then
        curl_with_args="$curl_with_args --header 'Authorization: token $GITHUB_API_TOKEN'"
    fi
    $curl_with_args $gloo_releases | grep -oE "tag_name\":\s?\".*\"," | sed 's/tag_name\": *\"//;s/\",//' | sed 's/^[v]//' | sort_versions | xargs >"${cache_file}"
}

list_all_versions() {
	get_all_releases
    tr '\n' ' ' <"${cache_file}"
}

process_glooctl_version {
    local version=$1
	local glooctl_version

    # cache_glooctl_versions
    if [ -z "$version" ] || [ "$version" == "latest" ]; then
        # GLOOCTL_VERSION="$(sort --version-sort <"${CACHE_FILE}" | tail -n1)"
        get_all_releases
        glooctl_version="$(cat $cache_file | tail -n1)"
        glooctl_version="${glooctl_version##*/}"
    else
        glooctl_version="${version}"
    fi
    echo "${glooctl_version}"
}

get_platform() {
    [ "Linux" = "$(uname)" ] && echo "linux" || echo "osx"
}

get_arch() {
    local arch=$(uname -m)
    case $arch in
    amd64 | x86_64)
        echo "-amd64"
        ;;
    arm64 | aarch64)
        echo "-arm64"
        ;;
    *)
        echo ""
        ;;
    esac
}

get_download_url() {
    local install_type=$1
    local version=$2

    local platform=$(get_platform)
    local arch=$(get_arch)

    if [[ "$version" =~ ^[0-9] ]]; then
        version="v${version}"
    fi

    echo "${glooctl_download_path}/${version}/${tool_name}-${platform}-${arch}"
}

download_release() {
	local version="$1"
	local filename="$2"

	local gloo_version="v$(process_glooctl_version $version)"
	local download_url="$(get_download_url $install_type $version)"

	if curl -f -o "${filename}" -C - "${download_url}" >/dev/null 2>&1; then
        echo "Attempting to download ${tool_name} version ${gloo_version}"
	else
		fail "Could not download ${download_url}"
    fi
}

# download_release() {
# 	local version filename url
# 	version="$1"
# 	filename="$2"

# 	# TODO: Adapt the release URL convention for glooctl
# 	url="$GH_REPO/archive/v${version}.tar.gz"

# 	echo "* Downloading $TOOL_NAME release $version..."
# 	curl "${curl_opts[@]}" -o "$filename" -C - "$url" || fail "Could not download $url"
# }

install_version() {
	local install_type="$1"
	local version="$2"
	local install_path="${3%/bin}/bin"

	if [ "$install_type" != "version" ]; then
		fail "asdf-$TOOL_NAME supports release installs only"
	fi

	(
		mkdir -p "$install_path"
		cp -r "$ASDF_DOWNLOAD_PATH"/* "$install_path"

		# TODO: Assert glooctl executable exists.
		local tool_cmd
		tool_cmd="$(echo "$TOOL_TEST" | cut -d' ' -f1)"
		test -x "$install_path/$tool_cmd" || fail "Expected $install_path/$tool_cmd to be executable."

		echo "$TOOL_NAME $version installation was successful!"
	) || (
		rm -rf "$install_path"
		fail "An error occurred while installing $TOOL_NAME $version."
	)
}
