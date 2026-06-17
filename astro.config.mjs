import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';
import remarkGfm from 'remark-gfm';

// ─── Site URL & base path ─────────────────────────────────────────────────────
// On GitHub Actions, GITHUB_REPOSITORY is "owner/repo" and GITHUB_REPOSITORY_OWNER
// is just "owner". We derive both `site` and `base` from these so a freshly-forked
// template builds correctly with no manual configuration.
//
// You can override either by setting ASTRO_SITE / ASTRO_BASE as repo variables.
//
// Special case: user/org pages (repo named `<owner>.github.io`) are served from
// the domain root and must use base "/".
const repo = process.env.GITHUB_REPOSITORY ?? 'YOUR_ORG/digital-sovereignty-specialization';
const [owner, repoName] = repo.split('/');
const isUserOrOrgPage = repoName?.toLowerCase() === `${owner?.toLowerCase()}.github.io`;

const site =
  process.env.ASTRO_SITE ??
  (isUserOrOrgPage ? `https://${owner}.github.io` : `https://${owner}.github.io/${repoName}`);

const base = process.env.ASTRO_BASE ?? (isUserOrOrgPage ? '/' : `/${repoName}/`);

const githubUrl = process.env.ASTRO_GITHUB_URL ?? `https://github.com/${repo}`;

export default defineConfig({
  site,
  base,
  // GitHub Flavored Markdown tables/strikethrough/autolinks are parsed in BOTH
  // .md and .mdx via remark-gfm. We register it explicitly (rather than relying
  // on the default `gfm: true`) because the @astrojs/mdx pipeline does not
  // reliably inherit the built-in GFM plugin in this Astro + Starlight version
  // combination — without this, Markdown tables render as raw "| ... |" text.
  markdown: {
    remarkPlugins: [remarkGfm],
  },
  integrations: [
    starlight({
      title: 'Digital & Data Sovereignty – Advanced Specialization',
      description:
        'Partner enablement guide for the Microsoft Digital & Data Sovereignty (Microsoft Cloud for Sovereignty) Advanced Specialization audit.',
      social: [
        {
          icon: 'github',
          label: 'GitHub',
          href: githubUrl,
        },
      ],
      sidebar: [
        { label: 'Home', link: '/' },
        { label: 'Overview', link: '/overview/' },
        { label: 'Pre-Qualification Requirements', link: '/requirements/' },
        { label: 'Audit Process', link: '/audit-process/' },
        { label: 'Project Plan', link: '/project-plan/' },
        {
          label: 'Module A – Cloud Foundation (prerequisite)',
          link: '/module-a/prerequisite-checklist/',
        },
        {
          label: 'Module B – Digital Sovereignty',
          items: [{ autogenerate: { directory: 'module-b' } }],
        },
        {
          label: 'Engagement Playbook',
          items: [{ autogenerate: { directory: 'engagement' } }],
        },
        {
          label: 'Innersource',
          items: [{ autogenerate: { directory: 'innersource' } }],
        },
        { label: 'Evidence Tracker', link: '/evidence-tracker/' },
        { label: 'FAQ', link: '/faq/' },
      ],
      editLink: {
        baseUrl: `${githubUrl}/edit/main/`,
      },
    }),
  ],
});
