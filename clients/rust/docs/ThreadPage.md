# ThreadPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**page** | **i64** |  | 
**per_page** | **i64** |  | 
**next** | Option<**String**> | Opaque cursor to send as after, or null. A full final page may have a cursor followed by an empty page. | 
**thread** | [**models::Thread**](Thread.md) |  | 
**posts** | [**Vec<models::ThreadPost>**](ThreadPost.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


