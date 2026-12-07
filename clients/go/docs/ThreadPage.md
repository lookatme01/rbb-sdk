# ThreadPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Page** | **int64** |  | 
**PerPage** | **int64** |  | 
**Next** | **NullableString** | Opaque cursor to send as after, or null. A full final page may have a cursor followed by an empty page. | 
**Thread** | [**Thread**](Thread.md) |  | 
**Posts** | [**[]ThreadPost**](ThreadPost.md) |  | 

## Methods

### NewThreadPage

`func NewThreadPage(page int64, perPage int64, next NullableString, thread Thread, posts []ThreadPost, ) *ThreadPage`

NewThreadPage instantiates a new ThreadPage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewThreadPageWithDefaults

`func NewThreadPageWithDefaults() *ThreadPage`

NewThreadPageWithDefaults instantiates a new ThreadPage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPage

`func (o *ThreadPage) GetPage() int64`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *ThreadPage) GetPageOk() (*int64, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *ThreadPage) SetPage(v int64)`

SetPage sets Page field to given value.


### GetPerPage

`func (o *ThreadPage) GetPerPage() int64`

GetPerPage returns the PerPage field if non-nil, zero value otherwise.

### GetPerPageOk

`func (o *ThreadPage) GetPerPageOk() (*int64, bool)`

GetPerPageOk returns a tuple with the PerPage field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPerPage

`func (o *ThreadPage) SetPerPage(v int64)`

SetPerPage sets PerPage field to given value.


### GetNext

`func (o *ThreadPage) GetNext() string`

GetNext returns the Next field if non-nil, zero value otherwise.

### GetNextOk

`func (o *ThreadPage) GetNextOk() (*string, bool)`

GetNextOk returns a tuple with the Next field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNext

`func (o *ThreadPage) SetNext(v string)`

SetNext sets Next field to given value.


### SetNextNil

`func (o *ThreadPage) SetNextNil(b bool)`

 SetNextNil sets the value for Next to be an explicit nil

### UnsetNext
`func (o *ThreadPage) UnsetNext()`

UnsetNext ensures that no value is present for Next, not even an explicit nil
### GetThread

`func (o *ThreadPage) GetThread() Thread`

GetThread returns the Thread field if non-nil, zero value otherwise.

### GetThreadOk

`func (o *ThreadPage) GetThreadOk() (*Thread, bool)`

GetThreadOk returns a tuple with the Thread field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetThread

`func (o *ThreadPage) SetThread(v Thread)`

SetThread sets Thread field to given value.


### GetPosts

`func (o *ThreadPage) GetPosts() []ThreadPost`

GetPosts returns the Posts field if non-nil, zero value otherwise.

### GetPostsOk

`func (o *ThreadPage) GetPostsOk() (*[]ThreadPost, bool)`

GetPostsOk returns a tuple with the Posts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPosts

`func (o *ThreadPage) SetPosts(v []ThreadPost)`

SetPosts sets Posts field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


