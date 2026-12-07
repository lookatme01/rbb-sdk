# ForumThreadPage


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**page** | **int** |  | 
**per_page** | **int** |  | 
**next** | **str** | Opaque cursor to send as after, or null. A full final page may have a cursor followed by an empty page. | 
**threads** | [**List[Thread]**](Thread.md) |  | 

## Example

```python
from rbb_sdk.models.forum_thread_page import ForumThreadPage

# TODO update the JSON string below
json = "{}"
# create an instance of ForumThreadPage from a JSON string
forum_thread_page_instance = ForumThreadPage.from_json(json)
# print the JSON string representation of the object
print(ForumThreadPage.to_json())

# convert the object into a dict
forum_thread_page_dict = forum_thread_page_instance.to_dict()
# create an instance of ForumThreadPage from a dict
forum_thread_page_from_dict = ForumThreadPage.from_dict(forum_thread_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


