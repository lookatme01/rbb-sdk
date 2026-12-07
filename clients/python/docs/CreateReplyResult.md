# CreateReplyResult


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pid** | **int** |  | 
**visible** | **int** |  | 
**merged** | **bool** |  | 

## Example

```python
from rbb_sdk.models.create_reply_result import CreateReplyResult

# TODO update the JSON string below
json = "{}"
# create an instance of CreateReplyResult from a JSON string
create_reply_result_instance = CreateReplyResult.from_json(json)
# print the JSON string representation of the object
print(CreateReplyResult.to_json())

# convert the object into a dict
create_reply_result_dict = create_reply_result_instance.to_dict()
# create an instance of CreateReplyResult from a dict
create_reply_result_from_dict = CreateReplyResult.from_dict(create_reply_result_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


