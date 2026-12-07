# ThreadPost


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pid** | **int** |  | 
**uid** | **int** |  | 
**username** | **str** |  | 
**dateline** | **int** |  | 
**subject** | **str** |  | 
**message** | **str** |  | 
**html** | **str** |  | 
**edittime** | **int** |  | 
**visible** | **int** |  | 

## Example

```python
from rbb_sdk.models.thread_post import ThreadPost

# TODO update the JSON string below
json = "{}"
# create an instance of ThreadPost from a JSON string
thread_post_instance = ThreadPost.from_json(json)
# print the JSON string representation of the object
print(ThreadPost.to_json())

# convert the object into a dict
thread_post_dict = thread_post_instance.to_dict()
# create an instance of ThreadPost from a dict
thread_post_from_dict = ThreadPost.from_dict(thread_post_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


