// FROZEN with the schema. Only the lead agent may change this file.
import { getCollection, type CollectionEntry } from 'astro:content';

export type Project = CollectionEntry<'projects'>;
export type Source = Project['data']['sources'][number];

const byCostDesc = (a: Project, b: Project) => b.data.cost.value - a.data.cost.value;

/**
 * Published entries only. Use this for the home page total and anything
 * that counts entries. Drafts never appear here, in dev or production.
 * A published entry with Markdown body text fails the build: every claim
 * must live in sourced frontmatter.
 */
export async function getPublished(): Promise<Project[]> {
  const published = await getCollection('projects', ({ data }) => !data.draft);
  for (const p of published) {
    if (p.body && p.body.trim() !== '') {
      throw new Error(
        `${p.id}: published entries must have an empty Markdown body; put every claim in sourced frontmatter`,
      );
    }
  }
  return published.sort(byCostDesc);
}

/**
 * Entries to list and build pages for: published ones, plus drafts in
 * `astro dev` only. Production builds never include drafts.
 */
export async function getVisible(): Promise<Project[]> {
  const published = await getPublished();
  if (!import.meta.env.DEV) return published;
  const drafts = await getCollection('projects', ({ data }) => data.draft);
  return [...published, ...drafts.sort(byCostDesc)];
}

/** Look up a source by id. Throws so a bad id can't render silently. */
export function sourceById(project: Project, id: string): Source {
  const found = project.data.sources.find((s) => s.id === id);
  if (!found) throw new Error(`${project.id}: unknown source id "${id}"`);
  return found;
}
