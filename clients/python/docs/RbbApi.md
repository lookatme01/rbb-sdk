# rbb_sdk.RbbApi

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


# **create_reply**
> CreateReplyResult create_reply(tid, create_reply_request)

Reply to a thread; requires a write-scoped token and forum permission.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.create_reply_request import CreateReplyRequest
from rbb_sdk.models.create_reply_result import CreateReplyResult
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    tid = 56 # int | 
    create_reply_request = rbb_sdk.CreateReplyRequest() # CreateReplyRequest | 

    try:
        api_response = api_instance.create_reply(tid, create_reply_request)
        print("The response of RbbApi->create_reply:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->create_reply: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tid** | **int**|  | 
 **create_reply_request** | [**CreateReplyRequest**](CreateReplyRequest.md)|  | 

### Return type

[**CreateReplyResult**](CreateReplyResult.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **create_thread**
> CreateThreadResult create_thread(fid, create_thread_request)

Create a thread; requires a write-scoped token and forum permission.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.create_thread_request import CreateThreadRequest
from rbb_sdk.models.create_thread_result import CreateThreadResult
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    fid = 56 # int | 
    create_thread_request = rbb_sdk.CreateThreadRequest() # CreateThreadRequest | 

    try:
        api_response = api_instance.create_thread(fid, create_thread_request)
        print("The response of RbbApi->create_thread:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->create_thread: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **int**|  | 
 **create_thread_request** | [**CreateThreadRequest**](CreateThreadRequest.md)|  | 

### Return type

[**CreateThreadResult**](CreateThreadResult.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **create_token**
> TokenResponse create_token(token_request)

Exchange credentials for a scoped bearer token. Prefer using an existing token in automation.

### Example


```python
import rbb_sdk
from rbb_sdk.models.token_request import TokenRequest
from rbb_sdk.models.token_response import TokenResponse
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)


# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    token_request = rbb_sdk.TokenRequest() # TokenRequest | 

    try:
        api_response = api_instance.create_token(token_request)
        print("The response of RbbApi->create_token:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->create_token: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **token_request** | [**TokenRequest**](TokenRequest.md)|  | 

### Return type

[**TokenResponse**](TokenResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_api**
> Discovery get_api()

Discover the API and board version.

### Example


```python
import rbb_sdk
from rbb_sdk.models.discovery import Discovery
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)


# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)

    try:
        api_response = api_instance.get_api()
        print("The response of RbbApi->get_api:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->get_api: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**Discovery**](Discovery.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_me**
> CurrentUser get_me()

Get the authenticated member.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.current_user import CurrentUser
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)

    try:
        api_response = api_instance.get_me()
        print("The response of RbbApi->get_me:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->get_me: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**CurrentUser**](CurrentUser.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_post**
> Post get_post(pid)

Fetch one post.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.post import Post
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    pid = 56 # int | 

    try:
        api_response = api_instance.get_post(pid)
        print("The response of RbbApi->get_post:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->get_post: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **pid** | **int**|  | 

### Return type

[**Post**](Post.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_stats**
> Stats get_stats()

Fetch aggregate board statistics.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.stats import Stats
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)

    try:
        api_response = api_instance.get_stats()
        print("The response of RbbApi->get_stats:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->get_stats: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**Stats**](Stats.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_thread**
> ThreadPage get_thread(tid, page=page, per_page=per_page, after=after)

Fetch thread metadata and a page of posts. Default per_page: 20.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.thread_page import ThreadPage
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    tid = 56 # int | 
    page = 56 # int | Offset page number, ignored for offset calculation if an after cursor is supplied. (optional)
    per_page = 56 # int | Maximum items per page. (optional)
    after = 'after_example' # str | Opaque cursor from the previous response. (optional)

    try:
        api_response = api_instance.get_thread(tid, page=page, per_page=per_page, after=after)
        print("The response of RbbApi->get_thread:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->get_thread: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **tid** | **int**|  | 
 **page** | **int**| Offset page number, ignored for offset calculation if an after cursor is supplied. | [optional] 
 **per_page** | **int**| Maximum items per page. | [optional] 
 **after** | **str**| Opaque cursor from the previous response. | [optional] 

### Return type

[**ThreadPage**](ThreadPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_user**
> User get_user(uid)

Fetch a profile if the board permits it.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.user import User
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    uid = 56 # int | 

    try:
        api_response = api_instance.get_user(uid)
        print("The response of RbbApi->get_user:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->get_user: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **uid** | **int**|  | 

### Return type

[**User**](User.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_alerts**
> Alerts list_alerts()

Fetch up to 50 alerts for the authenticated member.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.alerts import Alerts
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)

    try:
        api_response = api_instance.list_alerts()
        print("The response of RbbApi->list_alerts:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->list_alerts: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**Alerts**](Alerts.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_forum_threads**
> ForumThreadPage list_forum_threads(fid, page=page, per_page=per_page, after=after)

List threads in a forum. Default per_page: 25.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.forum_thread_page import ForumThreadPage
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    fid = 56 # int | 
    page = 56 # int | Offset page number, ignored for offset calculation if an after cursor is supplied. (optional)
    per_page = 56 # int | Maximum items per page. (optional)
    after = 'after_example' # str | Opaque cursor from the previous response. (optional)

    try:
        api_response = api_instance.list_forum_threads(fid, page=page, per_page=per_page, after=after)
        print("The response of RbbApi->list_forum_threads:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->list_forum_threads: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **fid** | **int**|  | 
 **page** | **int**| Offset page number, ignored for offset calculation if an after cursor is supplied. | [optional] 
 **per_page** | **int**| Maximum items per page. | [optional] 
 **after** | **str**| Opaque cursor from the previous response. | [optional] 

### Return type

[**ForumThreadPage**](ForumThreadPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list_forums**
> ForumList list_forums()

List the forums visible to the caller.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.forum_list import ForumList
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)

    try:
        api_response = api_instance.list_forums()
        print("The response of RbbApi->list_forums:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->list_forums: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**ForumList**](ForumList.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **revoke_token**
> RevokeResult revoke_token()

Revoke the bearer token used by this request.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.revoke_result import RevokeResult
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)

    try:
        api_response = api_instance.revoke_token()
        print("The response of RbbApi->revoke_token:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->revoke_token: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**RevokeResult**](RevokeResult.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **search_posts**
> SearchResults search_posts(q, limit=limit)

Search visible posts. The board sets the minimum query length and throttles requests.

### Example

* Bearer Authentication (BearerAuth):

```python
import rbb_sdk
from rbb_sdk.models.search_results import SearchResults
from rbb_sdk.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://127.0.0.1:8080
# See configuration.py for a list of all supported configuration parameters.
configuration = rbb_sdk.Configuration(
    host = "http://127.0.0.1:8080"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Configure Bearer authorization: BearerAuth
configuration = rbb_sdk.Configuration(
    access_token = os.environ["BEARER_TOKEN"]
)

# Enter a context with an instance of the API client
with rbb_sdk.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = rbb_sdk.RbbApi(api_client)
    q = 'q_example' # str | Search phrase.
    limit = 56 # int | Maximum results; defaults to 25. (optional)

    try:
        api_response = api_instance.search_posts(q, limit=limit)
        print("The response of RbbApi->search_posts:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling RbbApi->search_posts: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **str**| Search phrase. | 
 **limit** | **int**| Maximum results; defaults to 25. | [optional] 

### Return type

[**SearchResults**](SearchResults.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Successful response |  -  |
**0** | HTTP error. Preserve the response status and body; not all errors have the same content type. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

