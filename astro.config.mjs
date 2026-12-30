// @ts-check
import { defineConfig } from 'astro/config';
import sitemap from '@astrojs/sitemap';
import remarkMath from 'remark-math';
import rehypeKatex from 'rehype-katex';
import { remarkBlocks } from './src/lib/blocks.mjs';

// Posts written with "# Heading" would render several <h1> next to the page title:
// if a document uses h1, shift all its headings down one level. Legal pages carry
// their title as the body h1, so they are left alone.
const demoteHeadings = () => (tree, file) => {
  if (file.path?.includes('/content/pages/')) return;
  const hs = [];
  (function walk(n) { if (/^h[1-5]$/.test(n.tagName)) hs.push(n); n.children?.forEach(walk); })(tree);
  if (hs.some(h => h.tagName === 'h1')) hs.forEach(h => { h.tagName = 'h' + (+h.tagName[1] + 1); });
};

// https://astro.build/config
export default defineConfig({
  site: 'https://maxstridde.de',
  integrations: [sitemap()],
  image: {
    // responsive images: srcset + sizes for all <Image> and markdown images
    layout: 'constrained',
  },
  markdown: {
    remarkPlugins: [remarkMath, remarkBlocks],
    rehypePlugins: [rehypeKatex, demoteHeadings],
    shikiConfig: {
      themes: { light: 'github-light', dark: 'github-dark' },
      defaultColor: 'light-dark()', // follows color-scheme, like the site tokens
    },
  },
});
