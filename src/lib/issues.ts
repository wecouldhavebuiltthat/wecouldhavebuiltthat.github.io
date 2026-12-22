import { REPO_URL } from '../site.config';
import { url } from './format';

/** Full public URL of a page, from the configured site and base. */
function pageUrl(path: string): string {
  return new URL(url(path), import.meta.env.SITE).href;
}

function issue(title: string, body: string): string {
  return `${REPO_URL}/issues/new?title=${encodeURIComponent(title)}&body=${encodeURIComponent(body)}`;
}

export function rebuildIssue(id: string, title: string): string {
  return issue(
    `Rebuild: ${title}`,
    [
      `I'd like to help rebuild: ${title}`,
      `Project page: ${pageUrl(`projects/${id}/`)}`,
      '',
      '## My skills',
      '',
      '## Time I can give per week',
      '',
      '## Which rebuild feature interests me',
      '',
    ].join('\n'),
  );
}

export function submitIssue(): string {
  return issue(
    'Submit a failure: <project name>',
    [
      'Every claim needs a public source (news story, audit, court filing, official report). Please give a URL for each one.',
      '',
      '## Project',
      '## Agency',
      '## Vendor(s) and their role',
      '## Cost, and what it covers (as of when)',
      '## Dates (start, end)',
      '## What broke',
      '## Who got hurt',
      '## Buyer mistakes',
      '## Source URLs',
      '',
    ].join('\n'),
  );
}

export function correctionIssue(title?: string, id?: string): string {
  return issue(
    title ? `Correction: ${title}` : 'Correction: <entry name>',
    [
      id ? `Project page: ${pageUrl(`projects/${id}/`)}` : 'Project page:',
      '',
      '## Which claim is wrong',
      '',
      '## What is wrong',
      '',
      '## A public source that shows it (URL)',
      '',
    ].join('\n'),
  );
}
