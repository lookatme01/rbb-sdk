# ThreadPage


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**page** | **int** |  | 
**per_page** | **int** |  | 
**next** | **str** | Opaque cursor to send as after, or null. A full final page may have a cursor followed by an empty page. | 
**thread** | [**Thread**](Thread.md) |  | 
**posts** | [**List[ThreadPost]**](ThreadPost.md) |  | 

## Example

```python
from rbb_sdk.models.thread_page import ThreadPage

# TODO update the JSON string below
json = "{}"
# create an instance of ThreadPage from a JSON string
thread_page_instance = ThreadPage.from_json(json)
# print the JSON string representation of the object
print(ThreadPage.to_json())

# convert the object into a dict
thread_page_dict = thread_page_instance.to_dict()
# create an instance of ThreadPage from a dict
thread_page_from_dict = ThreadPage.from_dict(thread_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


