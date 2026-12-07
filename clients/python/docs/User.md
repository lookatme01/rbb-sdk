# User


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**uid** | **int** |  | 
**username** | **str** |  | 
**usertitle** | **str** |  | 
**avatar** | **str** |  | 
**postnum** | **int** |  | 
**threadnum** | **int** |  | 
**regdate** | **int** |  | 
**reputation** | **int** |  | 
**online** | **bool** |  | 
**group** | **str** |  | 
**website** | **str** |  | 
**badges** | [**List[Badge]**](Badge.md) |  | 

## Example

```python
from rbb_sdk.models.user import User

# TODO update the JSON string below
json = "{}"
# create an instance of User from a JSON string
user_instance = User.from_json(json)
# print the JSON string representation of the object
print(User.to_json())

# convert the object into a dict
user_dict = user_instance.to_dict()
# create an instance of User from a dict
user_from_dict = User.from_dict(user_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


