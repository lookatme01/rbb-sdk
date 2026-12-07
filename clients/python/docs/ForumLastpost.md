# ForumLastpost


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**dateline** | **int** |  | 
**username** | **str** |  | 
**uid** | **int** |  | 
**tid** | **int** |  | 
**subject** | **str** |  | 

## Example

```python
from rbb_sdk.models.forum_lastpost import ForumLastpost

# TODO update the JSON string below
json = "{}"
# create an instance of ForumLastpost from a JSON string
forum_lastpost_instance = ForumLastpost.from_json(json)
# print the JSON string representation of the object
print(ForumLastpost.to_json())

# convert the object into a dict
forum_lastpost_dict = forum_lastpost_instance.to_dict()
# create an instance of ForumLastpost from a dict
forum_lastpost_from_dict = ForumLastpost.from_dict(forum_lastpost_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


