use rbb_sdk::apis::{configuration::Configuration, rbb_api::*, Error};
use rbb_sdk::models::CreateReplyRequest;

#[tokio::test]
async fn shared_contract() {
    let Ok(base_path) = std::env::var("RBB_FIXTURE_URL") else {
        eprintln!("Run scripts/test.sh to start the shared fixture");
        return;
    };
    let guest = Configuration { base_path, ..Default::default() };
    let api = Configuration { bearer_access_token: Some("test-token".into()), ..guest.clone() };
    assert_eq!(get_api(&guest).await.unwrap().version, "0.7.0");
    assert!(list_forums(&guest).await.unwrap().forums[0].lastpost.is_none());
    assert!(matches!(get_me(&guest).await, Err(Error::ResponseError(r)) if r.status.as_u16() == 401));
    assert_eq!(get_me(&api).await.unwrap().uid, 42);
    let first = list_forum_threads(&api, 9, None, Some(1), None).await.unwrap();
    assert_eq!(first.threads[0].tid, 7);
    assert_eq!(first.next.as_deref(), Some("0.1.7"));
    let second = list_forum_threads(&api, 9, None, Some(1), first.next.as_deref()).await.unwrap();
    assert!(second.next.is_none() && second.threads.is_empty());
    let reply = create_reply(&api, 7, CreateReplyRequest::new("Hello from the SDK".into())).await.unwrap();
    assert_eq!(reply.pid, 11);
    assert!(matches!(search_posts(&api, "two words + café", None).await,
        Err(Error::ResponseError(r)) if r.status.as_u16() == 429));
}
