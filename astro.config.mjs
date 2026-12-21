// @ts-check
import { defineConfig } from 'astro/config';

// GitHub Pages project site: https://<owner>.github.io/<repo>/
// Internal links must start with import.meta.env.BASE_URL.
export default defineConfig({
  site: 'https://gudetimes1234.github.io',
  base: '/we-couldve-built-that',
  output: 'static',
});
