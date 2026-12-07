# Forum

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Fid** | **int32** |  | 
**Pid** | **int32** |  | 
**Name** | **string** |  | 
**Description** | **string** |  | 
**Type** | **string** |  | 
**Linkto** | **string** |  | 
**Threads** | **int32** |  | 
**Posts** | **int32** |  | 
**Open** | **bool** |  | 
**Password** | **bool** |  | 
**Lastpost** | [**NullableForumLastpost**](ForumLastpost.md) |  | 

## Methods

### NewForum

`func NewForum(fid int32, pid int32, name string, description string, type_ string, linkto string, threads int32, posts int32, open bool, password bool, lastpost NullableForumLastpost, ) *Forum`

NewForum instantiates a new Forum object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewForumWithDefaults

`func NewForumWithDefaults() *Forum`

NewForumWithDefaults instantiates a new Forum object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetFid

`func (o *Forum) GetFid() int32`

GetFid returns the Fid field if non-nil, zero value otherwise.

### GetFidOk

`func (o *Forum) GetFidOk() (*int32, bool)`

GetFidOk returns a tuple with the Fid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFid

`func (o *Forum) SetFid(v int32)`

SetFid sets Fid field to given value.


### GetPid

`func (o *Forum) GetPid() int32`

GetPid returns the Pid field if non-nil, zero value otherwise.

### GetPidOk

`func (o *Forum) GetPidOk() (*int32, bool)`

GetPidOk returns a tuple with the Pid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPid

`func (o *Forum) SetPid(v int32)`

SetPid sets Pid field to given value.


### GetName

`func (o *Forum) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *Forum) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *Forum) SetName(v string)`

SetName sets Name field to given value.


### GetDescription

`func (o *Forum) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *Forum) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *Forum) SetDescription(v string)`

SetDescription sets Description field to given value.


### GetType

`func (o *Forum) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *Forum) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *Forum) SetType(v string)`

SetType sets Type field to given value.


### GetLinkto

`func (o *Forum) GetLinkto() string`

GetLinkto returns the Linkto field if non-nil, zero value otherwise.

### GetLinktoOk

`func (o *Forum) GetLinktoOk() (*string, bool)`

GetLinktoOk returns a tuple with the Linkto field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLinkto

`func (o *Forum) SetLinkto(v string)`

SetLinkto sets Linkto field to given value.


### GetThreads

`func (o *Forum) GetThreads() int32`

GetThreads returns the Threads field if non-nil, zero value otherwise.

### GetThreadsOk

`func (o *Forum) GetThreadsOk() (*int32, bool)`

GetThreadsOk returns a tuple with the Threads field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetThreads

`func (o *Forum) SetThreads(v int32)`

SetThreads sets Threads field to given value.


### GetPosts

`func (o *Forum) GetPosts() int32`

GetPosts returns the Posts field if non-nil, zero value otherwise.

### GetPostsOk

`func (o *Forum) GetPostsOk() (*int32, bool)`

GetPostsOk returns a tuple with the Posts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPosts

`func (o *Forum) SetPosts(v int32)`

SetPosts sets Posts field to given value.


### GetOpen

`func (o *Forum) GetOpen() bool`

GetOpen returns the Open field if non-nil, zero value otherwise.

### GetOpenOk

`func (o *Forum) GetOpenOk() (*bool, bool)`

GetOpenOk returns a tuple with the Open field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOpen

`func (o *Forum) SetOpen(v bool)`

SetOpen sets Open field to given value.


### GetPassword

`func (o *Forum) GetPassword() bool`

GetPassword returns the Password field if non-nil, zero value otherwise.

### GetPasswordOk

`func (o *Forum) GetPasswordOk() (*bool, bool)`

GetPasswordOk returns a tuple with the Password field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPassword

`func (o *Forum) SetPassword(v bool)`

SetPassword sets Password field to given value.


### GetLastpost

`func (o *Forum) GetLastpost() ForumLastpost`

GetLastpost returns the Lastpost field if non-nil, zero value otherwise.

### GetLastpostOk

`func (o *Forum) GetLastpostOk() (*ForumLastpost, bool)`

GetLastpostOk returns a tuple with the Lastpost field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastpost

`func (o *Forum) SetLastpost(v ForumLastpost)`

SetLastpost sets Lastpost field to given value.


### SetLastpostNil

`func (o *Forum) SetLastpostNil(b bool)`

 SetLastpostNil sets the value for Lastpost to be an explicit nil

### UnsetLastpost
`func (o *Forum) UnsetLastpost()`

UnsetLastpost ensures that no value is present for Lastpost, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


