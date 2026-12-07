# CreateThreadResult


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**tid** | **int** |  | 
**pid** | **int** |  | 
**visible** | **int** |  | 

## Example

```python
from rbb_sdk.models.create_thread_result import CreateThreadResult

# TODO update the JSON string below
json = "{}"
# create an instance of CreateThreadResult from a JSON string
create_thread_result_instance = CreateThreadResult.from_json(json)
# print the JSON string representation of the object
print(CreateThreadResult.to_json())

# convert the object into a dict
create_thread_result_dict = create_thread_result_instance.to_dict()
# create an instance of CreateThreadResult from a dict
create_thread_result_from_dict = CreateThreadResult.from_dict(create_thread_result_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


