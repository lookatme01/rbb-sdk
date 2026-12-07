import os
from rbb_sdk import ApiClient, Configuration, CreateReplyRequest, RbbApi
from rbb_sdk.exceptions import ApiException

def expect_status(status, call):
    try:
        call()
    except ApiException as exc:
        assert exc.status == status, exc
        return
    raise AssertionError(f"Expected HTTP {status}")

host=os.environ["RBB_FIXTURE_URL"]
with ApiClient(Configuration(host=host)) as guest_client, ApiClient(Configuration(host=host,access_token="test-token")) as token_client:
    guest = RbbApi(guest_client)
    api = RbbApi(token_client)
    assert guest.get_api().version == "0.7.0"
    assert guest.list_forums().forums[0].lastpost is None
    expect_status(401, guest.get_me)
    assert api.get_me().uid == 42
    first = api.list_forum_threads(9, per_page=1)
    assert first.threads[0].tid == 7 and first.next == "0.1.7"
    second = api.list_forum_threads(9, per_page=1, after=first.next)
    assert second.threads == [] and second.next is None
    reply = api.create_reply(7, CreateReplyRequest(message="Hello from the SDK"))
    assert reply.pid == 11
    expect_status(429, lambda: api.search_posts("two words + café"))
print("Python contract passed")
