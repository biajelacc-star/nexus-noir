import { readFileSync } from 'node:fs';
import vm from 'node:vm';
import assert from 'node:assert/strict';

const html = readFileSync(new URL('../index.html', import.meta.url), 'utf8');
const ids = [...html.matchAll(/\\bid="([^"]+)"/g)].map((match) => match[1]);
const duplicates = ids.filter((id, index) => ids.indexOf(id) !== index);
assert.deepEqual([...new Set(duplicates)], [], 'HTML must not contain duplicate IDs');

const staticRefs = [...html.matchAll(/\\$\\('([^']+)'\\)/g)].map((match) => match[1]);
const missingRefs = [...new Set(staticRefs)].filter((id) => !ids.includes(id));
assert.deepEqual(missingRefs, [], 'Static DOM references must point to existing IDs');

assert.match(html, /id="research-ai"/, 'AI research view must exist');
assert.match(html, /data-v="research-ai"/, 'AI research navigation item must exist');
assert.match(html, /functions\\.invoke\\('analyze-profile'/, 'Frontend must invoke the protected Edge Function');
assert.match(html, /const KEY='nexus-noir-v2'/, 'Existing local data key must remain unchanged');
assert.match(html, /@supabase\\/supabase-js@2\\.119\\.2/, 'Supabase JS dependency must be pinned');
assert.doesNotMatch(html, /GEMINI_API_KEY|OPENAI_API_KEY|service_role|sb_secret_/, 'No server secrets may appear in the public frontend');

const scripts = [...html.matchAll(/<script(?![^>]*\\bsrc=)[^>]*>([\\s\\S]*?)<\\/script>/gi)];
assert.ok(scripts.length > 0, 'Expected inline application scripts');
scripts.forEach((script, index) => {
  new vm.Script(script[1], { filename: `index-inline-${index + 1}.js` });
});

console.log(`Validated ${ids.length} HTML IDs and ${scripts.length} inline scripts.`);
