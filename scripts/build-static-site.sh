#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
dest="${root}/hybrid-cloud/.firebase-public"
rm -rf "${dest}"
mkdir -p "${dest}/assets" "${dest}/assets/diagrams" "${dest}/articles" "${dest}/projects"
for file in index.html 404.html offline.html app.js case-study.js styles.css projects.json projects.schema.json manifest.json sw.js robots.txt sitemap.xml rss.xml atom.xml icon.svg Resume.pdf; do
  test -f "${root}/${file}" || { echo "missing static asset: ${file}" >&2; exit 1; }
  cp "${root}/${file}" "${dest}/${file}"
done
cp "${root}/assets/platform-operations-hero.webp" "${dest}/assets/"
cp "${root}"/assets/diagrams/*.svg "${dest}/assets/diagrams/"
cp "${root}"/articles/*.html "${dest}/articles/"
cp "${root}"/projects/*.html "${dest}/projects/"

mkdir -p "${dest}/docs/architecture/generated" "${dest}/docs/architecture/sources" "${dest}/docs/runbooks" "${dest}/hybrid-cloud/docs"
cp "${root}"/docs/visualization-index.md "${dest}/docs/"
cp "${root}"/docs/visualization-guidelines.md "${dest}/docs/"
cp "${root}"/docs/architecture/*.md "${dest}/docs/architecture/"
cp "${root}"/docs/architecture/generated/*.svg "${dest}/docs/architecture/generated/"
cp "${root}"/docs/architecture/sources/*.mmd "${dest}/docs/architecture/sources/"
cp "${root}"/docs/runbooks/*.md "${dest}/docs/runbooks/"
for file in architecture.md cost-controls.md disaster-recovery.md operations.md portfolio-case-study.md security.md; do
  cp "${root}/hybrid-cloud/docs/${file}" "${dest}/hybrid-cloud/docs/"
done
node "${root}/scripts/prerender-hosting.mjs" "${dest}"
printf 'staged %s files\n' "$(find "${dest}" -type f | wc -l)"
