# ForumThreadPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Page** | **int64** |  | 
**PerPage** | **int64** |  | 
**Next** | **NullableString** | Opaque cursor to send as after, or null. A full final page may have a cursor followed by an empty page. | 
**Threads** | [**[]Thread**](Thread.md) |  | 

## Methods

### NewForumThreadPage

`func NewForumThreadPage(page int64, perPage int64, next NullableString, threads []Thread, ) *ForumThreadPage`

NewForumThreadPage instantiates a new ForumThreadPage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewForumThreadPageWithDefaults

`func NewForumThreadPageWithDefaults() *ForumThreadPage`

NewForumThreadPageWithDefaults instantiates a new ForumThreadPage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPage

`func (o *ForumThreadPage) GetPage() int64`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *ForumThreadPage) GetPageOk() (*int64, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *ForumThreadPage) SetPage(v int64)`

SetPage sets Page field to given value.


### GetPerPage

`func (o *ForumThreadPage) GetPerPage() int64`

GetPerPage returns the PerPage field if non-nil, zero value otherwise.

### GetPerPageOk

`func (o *ForumThreadPage) GetPerPageOk() (*int64, bool)`

GetPerPageOk returns a tuple with the PerPage field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPerPage

`func (o *ForumThreadPage) SetPerPage(v int64)`

SetPerPage sets PerPage field to given value.


### GetNext

`func (o *ForumThreadPage) GetNext() string`

GetNext returns the Next field if non-nil, zero value otherwise.

### GetNextOk

`func (o *ForumThreadPage) GetNextOk() (*string, bool)`

GetNextOk returns a tuple with the Next field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNext

`func (o *ForumThreadPage) SetNext(v string)`

SetNext sets Next field to given value.


### SetNextNil

`func (o *ForumThreadPage) SetNextNil(b bool)`

 SetNextNil sets the value for Next to be an explicit nil

### UnsetNext
`func (o *ForumThreadPage) UnsetNext()`

UnsetNext ensures that no value is present for Next, not even an explicit nil
### GetThreads

`func (o *ForumThreadPage) GetThreads() []Thread`

GetThreads returns the Threads field if non-nil, zero value otherwise.

### GetThreadsOk

`func (o *ForumThreadPage) GetThreadsOk() (*[]Thread, bool)`

GetThreadsOk returns a tuple with the Threads field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetThreads

`func (o *ForumThreadPage) SetThreads(v []Thread)`

SetThreads sets Threads field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


