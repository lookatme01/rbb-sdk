# RevokeResult


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 

## Example

```python
from rbb_sdk.models.revoke_result import RevokeResult

# TODO update the JSON string below
json = "{}"
# create an instance of RevokeResult from a JSON string
revoke_result_instance = RevokeResult.from_json(json)
# print the JSON string representation of the object
print(RevokeResult.to_json())

# convert the object into a dict
revoke_result_dict = revoke_result_instance.to_dict()
# create an instance of RevokeResult from a dict
revoke_result_from_dict = RevokeResult.from_dict(revoke_result_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


