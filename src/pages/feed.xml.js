import rss from '@astrojs/rss';
import { getCollection } from 'astro:content';

export async function GET(context) {
  const posts = (await getCollection('blog'))
    .sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf());
  return rss({
    title: 'Max Stridde',
    description: 'Mein 4. Semester im Mathestudium verbringe ich als Erasmusstudent in Mailand, Italien.',
    site: context.site,
    items: posts.map(post => ({
      title: post.data.title,
      pubDate: post.data.date,
      description: post.data.description,
      link: `/blog/${post.data.date.getFullYear()}/${post.id}/`,
    })),
  });
}
