// FROZEN SCHEMA. Only the lead agent may change this file.
//
// Every factual field carries `sources`: a list of ids from the entry's
// `sources` list. A published entry (draft: false) fails the build if any
// fact has no source id, cites an id that isn't in `sources`, or lacks a
// cost_note, human_impact, what_broke or buyer_mistakes item.
import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

// Tests point this at fixture folders; normal builds use the real entries.
const PROJECTS_DIR = process.env.WCBT_PROJECTS_DIR ?? './src/content/projects';

// YYYY, YYYY-MM or YYYY-MM-DD: never invent a day or month a source doesn't give.
const partialDate = z
  .string()
  .regex(/^\d{4}(-\d{2}(-\d{2})?)?$/, 'Use YYYY, YYYY-MM or YYYY-MM-DD');

const sourceIds = z.array(z.string().min(1));

/** One fact with a value and the source ids that back it. */
const fact = <T extends z.ZodType>(value: T) =>
  z.object({ value, sources: sourceIds });

/** One sentence-level claim and the source ids that back it. */
const claim = z.object({ text: z.string().min(1), sources: sourceIds });

const source = z.object({
  id: z.string().regex(/^[a-z0-9-]+$/, 'Source ids are lowercase-kebab'),
  url: z.url(),
  title: z.string().min(1),
  publisher: z.string().min(1),
  published: partialDate.optional(),
  accessed: partialDate,
});

const project = z
  .object({
    title: z.string().min(1),
    agency: fact(z.string().min(1)),
    vendor: z.array(
      z.object({
        value: z.string().min(1),
        role: z.string().optional(),
        sources: sourceIds,
      }),
    ),
    /**
     * US dollars, as reported. Never a sum of overlapping figures.
     * `estimate: true` when the source calls the figure an estimate
     * ("an estimated $40 million"); the site must then label it as one.
     */
    cost: fact(z.number().nonnegative()).extend({ estimate: z.boolean().default(false) }),
    /** What the cost covers and as of when. */
    cost_note: fact(z.string()),
    start: fact(partialDate),
    end: fact(partialDate).optional(),
    time_wasted: fact(z.string().min(1)),
    status: fact(z.string().min(1)),
    what_broke: z.array(claim),
    human_impact: z.array(claim),
    buyer_mistakes: z.array(claim),
    vendor_response: z.array(claim),
    /** Our proposal, not a factual claim: no sources needed. */
    rebuild_scope: z.object({
      summary: z.string().min(1),
      features: z.array(z.string().min(1)),
      not_included: z.array(z.string().min(1)).default([]),
    }),
    sources: z.array(source),
    last_verified: partialDate,
    draft: z.boolean().default(true),
  })
  .superRefine((d, ctx) => {
    if (d.draft) return;

    const fail = (path: (string | number)[], message: string) =>
      ctx.addIssue({ code: 'custom', path, message });

    if (d.sources.length === 0) fail(['sources'], 'Published entries need at least one source');

    const known = new Set<string>();
    d.sources.forEach((s, i) => {
      if (known.has(s.id)) fail(['sources', i, 'id'], `Duplicate source id "${s.id}"`);
      known.add(s.id);
    });

    const check = (path: (string | number)[], ids: string[]) => {
      if (ids.length === 0) fail([...path, 'sources'], 'Unsourced fact: add at least one source id');
      ids.forEach((id, i) => {
        if (!known.has(id)) fail([...path, 'sources', i], `Unknown source id "${id}"`);
      });
    };

    check(['agency'], d.agency.sources);
    if (d.vendor.length === 0) fail(['vendor'], 'Published entries need a vendor');
    d.vendor.forEach((v, i) => check(['vendor', i], v.sources));
    check(['cost'], d.cost.sources);
    if (d.cost_note.value.trim() === '') fail(['cost_note', 'value'], 'cost_note must say what the cost covers and as of when');
    check(['cost_note'], d.cost_note.sources);
    check(['start'], d.start.sources);
    if (d.end) check(['end'], d.end.sources);
    check(['time_wasted'], d.time_wasted.sources);
    check(['status'], d.status.sources);

    const required = ['what_broke', 'human_impact', 'buyer_mistakes'] as const;
    for (const key of required) {
      if (d[key].length === 0) fail([key], `Published entries need at least one ${key} item`);
    }
    for (const key of [...required, 'vendor_response'] as const) {
      d[key].forEach((c, i) => check([key, i], c.sources));
    }
  });

export const collections = {
  projects: defineCollection({
    loader: glob({ pattern: '**/[^_]*.md', base: PROJECTS_DIR }),
    schema: project,
  }),
};
