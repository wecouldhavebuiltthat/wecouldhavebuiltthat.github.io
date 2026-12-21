// @ts-check
import { defineConfig } from 'astro/config';

// GitHub Pages org site: the repo is named <org>.github.io, so it serves at the root.
// Internal links must start with import.meta.env.BASE_URL.
export default defineConfig({
  site: 'https://wecouldhavebuiltthat.github.io',
  base: '/',
  output: 'static',
});
