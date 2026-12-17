# Sourced by bin/serve, bin/build and bin/check (not run on its own).
# Uses Ruby 3.3, Bundler, Node 20 and ImageMagick from PATH, or from a conda environment named in
# bin/env.local.sh (git-ignored), for example:
#   WEBSITE_ENV=/path/to/miniconda3/envs/website
#   CONDA_SH=/path/to/miniconda3/etc/profile.d/conda.sh
#   export TMPDIR=/path/to/scratch        # optional

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1

# shellcheck disable=SC1091
if [ -f bin/env.local.sh ]; then source bin/env.local.sh; fi

if [ -n "${WEBSITE_ENV:-}" ] && [ -f "${CONDA_SH:-}" ]; then
  # shellcheck disable=SC1090
  source "$CONDA_SH"
  conda activate "$WEBSITE_ENV"
fi

if [ -n "${TMPDIR:-}" ]; then mkdir -p "$TMPDIR"; fi
export EXECJS_RUNTIME=Node
export LANG="${LANG:-en_GB.UTF-8}" LC_ALL="${LC_ALL:-C.UTF-8}"
