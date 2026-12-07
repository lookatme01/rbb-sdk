# ForumList


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**forums** | [**List[Forum]**](Forum.md) |  | 

## Example

```python
from rbb_sdk.models.forum_list import ForumList

# TODO update the JSON string below
json = "{}"
# create an instance of ForumList from a JSON string
forum_list_instance = ForumList.from_json(json)
# print the JSON string representation of the object
print(ForumList.to_json())

# convert the object into a dict
forum_list_dict = forum_list_instance.to_dict()
# create an instance of ForumList from a dict
forum_list_from_dict = ForumList.from_dict(forum_list_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


