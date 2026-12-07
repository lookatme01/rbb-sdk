const assert = require('node:assert/strict');
const { Configuration, RbbApi, ResponseError } = require('../clients/typescript/dist');
async function run() {
  const basePath = process.env.RBB_FIXTURE_URL;
  const guest = new RbbApi(new Configuration({ basePath }));
  const api = new RbbApi(new Configuration({ basePath, accessToken: 'test-token' }));
  assert.equal((await guest.getApi()).version, '0.7.0');
  assert.equal((await guest.listForums()).forums[0].lastpost, null);
  await assert.rejects(() => guest.getMe(), err => err instanceof ResponseError && err.response.status === 401);
  assert.equal((await api.getMe()).uid, 42);
  const first = await api.listForumThreads({ fid: 9, perPage: 1 });
  assert.equal(first.threads[0].tid, 7);
  assert.equal(first.next, '0.1.7');
  const second = await api.listForumThreads({ fid: 9, perPage: 1, after: first.next });
  assert.deepEqual(second.threads, []);
  assert.equal(second.next, null);
  const reply = await api.createReply({ tid: 7, createReplyRequest: { message: 'Hello from the SDK' } });
  assert.equal(reply.pid, 11);
  await assert.rejects(() => api.searchPosts({q:'two words + café'}), asyncError => asyncError instanceof ResponseError && asyncError.response.status === 429);
  console.log('TypeScript contract passed');
}
run().catch(error => { console.error(error); process.exitCode = 1; });
