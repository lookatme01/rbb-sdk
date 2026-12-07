# \RbbApi

All URIs are relative to *http://127.0.0.1:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create_reply**](RbbApi.md#create_reply) | **POST** /api/v1/threads/{tid}/posts | 
[**create_thread**](RbbApi.md#create_thread) | **POST** /api/v1/forums/{fid}/threads | 
[**create_token**](RbbApi.md#create_token) | **POST** /api/v1/auth/token | 
[**get_api**](RbbApi.md#get_api) | **GET** /api/v1 | 
[**get_me**](RbbApi.md#get_me) | **GET** /api/v1/me | 
[**get_post**](RbbApi.md#get_post) | **GET** /api/v1/posts/{pid} | 
[**get_stats**](RbbApi.md#get_stats) | **GET** /api/v1/stats | 
[**get_thread**](RbbApi.md#get_thread) | **GET** /api/v1/threads/{tid} | 
[**get_user**](RbbApi.md#get_user) | **GET** /api/v1/users/{uid} | 
[**list_alerts**](RbbApi.md#list_alerts) | **GET** /api/v1/alerts | 
[**list_forum_threads**](RbbApi.md#list_forum_threads) | **GET** /api/v1/forums/{fid}/threads | 
[**list_forums**](RbbApi.md#list_forums) | **GET** /api/v1/forums | 
[**revoke_token**](RbbApi.md#revoke_token) | **DELETE** /api/v1/auth/token | 
[**search_posts**](RbbApi.md#search_posts) | **GET** /api/v1/search | 



## create_reply

> models::CreateReplyResult create_reply(tid, create_reply_request)


Reply to a thread; requires a write-scoped token and forum permission.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**tid** | **i32** |  | [required] |
**create_reply_request** | [**CreateReplyRequest**](CreateReplyRequest.md) |  | [required] |

### Return type

[**models::CreateReplyResult**](CreateReplyResult.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## create_thread

> models::CreateThreadResult create_thread(fid, create_thread_request)


Create a thread; requires a write-scoped token and forum permission.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**fid** | **i32** |  | [required] |
**create_thread_request** | [**CreateThreadRequest**](CreateThreadRequest.md) |  | [required] |

### Return type

[**models::CreateThreadResult**](CreateThreadResult.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## create_token

> models::TokenResponse create_token(token_request)


Exchange credentials for a scoped bearer token. Prefer using an existing token in automation.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**token_request** | [**TokenRequest**](TokenRequest.md) |  | [required] |

### Return type

[**models::TokenResponse**](TokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_api

> models::Discovery get_api()


Discover the API and board version.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::Discovery**](Discovery.md)

### Authorization

No authorization required

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_me

> models::CurrentUser get_me()


Get the authenticated member.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::CurrentUser**](CurrentUser.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_post

> models::Post get_post(pid)


Fetch one post.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**pid** | **i32** |  | [required] |

### Return type

[**models::Post**](Post.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_stats

> models::Stats get_stats()


Fetch aggregate board statistics.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::Stats**](Stats.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_thread

> models::ThreadPage get_thread(tid, page, per_page, after)


Fetch thread metadata and a page of posts. Default per_page: 20.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**tid** | **i32** |  | [required] |
**page** | Option<**i64**> | Offset page number, ignored for offset calculation if an after cursor is supplied. |  |
**per_page** | Option<**i64**> | Maximum items per page. |  |
**after** | Option<**String**> | Opaque cursor from the previous response. |  |

### Return type

[**models::ThreadPage**](ThreadPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## get_user

> models::User get_user(uid)


Fetch a profile if the board permits it.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**uid** | **i32** |  | [required] |

### Return type

[**models::User**](User.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_alerts

> models::Alerts list_alerts()


Fetch up to 50 alerts for the authenticated member.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::Alerts**](Alerts.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_forum_threads

> models::ForumThreadPage list_forum_threads(fid, page, per_page, after)


List threads in a forum. Default per_page: 25.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**fid** | **i32** |  | [required] |
**page** | Option<**i64**> | Offset page number, ignored for offset calculation if an after cursor is supplied. |  |
**per_page** | Option<**i64**> | Maximum items per page. |  |
**after** | Option<**String**> | Opaque cursor from the previous response. |  |

### Return type

[**models::ForumThreadPage**](ForumThreadPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list_forums

> models::ForumList list_forums()


List the forums visible to the caller.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::ForumList**](ForumList.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## revoke_token

> models::RevokeResult revoke_token()


Revoke the bearer token used by this request.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::RevokeResult**](RevokeResult.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## search_posts

> models::SearchResults search_posts(q, limit)


Search visible posts. The board sets the minimum query length and throttles requests.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**q** | **String** | Search phrase. | [required] |
**limit** | Option<**i64**> | Maximum results; defaults to 25. |  |

### Return type

[**models::SearchResults**](SearchResults.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

