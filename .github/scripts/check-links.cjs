#!/usr/bin/env node
/**
 * In-content relative link checker for the built Starlight site.
 *
 * The site builds as directory-format URLs with a trailing slash
 * (e.g. `/module-b/1-assess/1-1-foo/`), so every in-content relative link
 * resolves from the page's own slug directory. This script walks `dist/`,
 * resolves each relative `href` inside the page `<article>` against the page
 * directory, and reports any that do not point at a real built page.
 *
 * Usage:  npm run build  &&  node .github/scripts/check-links.cjs
 * Exit code 1 if any broken link is found (so it can gate CI).
 */
const fs = require("fs"), path = require("path");
const dist = path.resolve(process.cwd(), "dist");

if (!fs.existsSync(dist)) {
  console.error("dist/ not found — run `npm run build` first.");
  process.exit(2);
}

function walk(d) {
  let r = [];
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, e.name);
    if (e.isDirectory()) r = r.concat(walk(p));
    else if (e.name.endsWith(".html")) r.push(p);
  }
  return r;
}

const broken = [];
for (const f of walk(dist)) {
  const html = fs.readFileSync(f, "utf8");
  const m = html.match(/<article[\s\S]*?<\/article>/i);
  const scope = m ? m[0] : html;
  const re = /href="(\.[^"#][^"]*)"/g;
  const dir = path.dirname(f);
  let x;
  while ((x = re.exec(scope))) {
    const href = x[1].split("#")[0];
    if (!href) continue;
    const target = path.resolve(dir, href);
    let ok = false;
    if (fs.existsSync(target) && fs.statSync(target).isDirectory()) ok = fs.existsSync(path.join(target, "index.html"));
    else if (fs.existsSync(target)) ok = true;
    if (!ok) broken.push(path.relative(dist, f) + "  ->  " + x[1]);
  }
}

if (broken.length === 0) {
  console.log("OK: no broken in-content relative links.");
  process.exit(0);
}
console.error("BROKEN in-content relative links (" + broken.length + "):");
console.error(broken.join("\n"));
process.exit(1);
