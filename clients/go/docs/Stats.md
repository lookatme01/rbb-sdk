# Stats

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Threads** | **int64** |  | 
**Posts** | **int64** |  | 
**Users** | **int32** |  | 
**Lastuid** | **int32** |  | 
**Lastusername** | **string** |  | 
**Mostonline** | **int32** |  | 
**Mostonlinetime** | **int64** |  | 

## Methods

### NewStats

`func NewStats(threads int64, posts int64, users int32, lastuid int32, lastusername string, mostonline int32, mostonlinetime int64, ) *Stats`

NewStats instantiates a new Stats object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewStatsWithDefaults

`func NewStatsWithDefaults() *Stats`

NewStatsWithDefaults instantiates a new Stats object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetThreads

`func (o *Stats) GetThreads() int64`

GetThreads returns the Threads field if non-nil, zero value otherwise.

### GetThreadsOk

`func (o *Stats) GetThreadsOk() (*int64, bool)`

GetThreadsOk returns a tuple with the Threads field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetThreads

`func (o *Stats) SetThreads(v int64)`

SetThreads sets Threads field to given value.


### GetPosts

`func (o *Stats) GetPosts() int64`

GetPosts returns the Posts field if non-nil, zero value otherwise.

### GetPostsOk

`func (o *Stats) GetPostsOk() (*int64, bool)`

GetPostsOk returns a tuple with the Posts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPosts

`func (o *Stats) SetPosts(v int64)`

SetPosts sets Posts field to given value.


### GetUsers

`func (o *Stats) GetUsers() int32`

GetUsers returns the Users field if non-nil, zero value otherwise.

### GetUsersOk

`func (o *Stats) GetUsersOk() (*int32, bool)`

GetUsersOk returns a tuple with the Users field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUsers

`func (o *Stats) SetUsers(v int32)`

SetUsers sets Users field to given value.


### GetLastuid

`func (o *Stats) GetLastuid() int32`

GetLastuid returns the Lastuid field if non-nil, zero value otherwise.

### GetLastuidOk

`func (o *Stats) GetLastuidOk() (*int32, bool)`

GetLastuidOk returns a tuple with the Lastuid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastuid

`func (o *Stats) SetLastuid(v int32)`

SetLastuid sets Lastuid field to given value.


### GetLastusername

`func (o *Stats) GetLastusername() string`

GetLastusername returns the Lastusername field if non-nil, zero value otherwise.

### GetLastusernameOk

`func (o *Stats) GetLastusernameOk() (*string, bool)`

GetLastusernameOk returns a tuple with the Lastusername field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastusername

`func (o *Stats) SetLastusername(v string)`

SetLastusername sets Lastusername field to given value.


### GetMostonline

`func (o *Stats) GetMostonline() int32`

GetMostonline returns the Mostonline field if non-nil, zero value otherwise.

### GetMostonlineOk

`func (o *Stats) GetMostonlineOk() (*int32, bool)`

GetMostonlineOk returns a tuple with the Mostonline field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMostonline

`func (o *Stats) SetMostonline(v int32)`

SetMostonline sets Mostonline field to given value.


### GetMostonlinetime

`func (o *Stats) GetMostonlinetime() int64`

GetMostonlinetime returns the Mostonlinetime field if non-nil, zero value otherwise.

### GetMostonlinetimeOk

`func (o *Stats) GetMostonlinetimeOk() (*int64, bool)`

GetMostonlinetimeOk returns a tuple with the Mostonlinetime field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMostonlinetime

`func (o *Stats) SetMostonlinetime(v int64)`

SetMostonlinetime sets Mostonlinetime field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


