# Post

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Pid** | **int32** |  | 
**Tid** | **int32** |  | 
**Uid** | **int32** |  | 
**Username** | **string** |  | 
**Dateline** | **int64** |  | 
**Subject** | **string** |  | 
**Message** | **string** |  | 
**Html** | **string** |  | 

## Methods

### NewPost

`func NewPost(pid int32, tid int32, uid int32, username string, dateline int64, subject string, message string, html string, ) *Post`

NewPost instantiates a new Post object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewPostWithDefaults

`func NewPostWithDefaults() *Post`

NewPostWithDefaults instantiates a new Post object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPid

`func (o *Post) GetPid() int32`

GetPid returns the Pid field if non-nil, zero value otherwise.

### GetPidOk

`func (o *Post) GetPidOk() (*int32, bool)`

GetPidOk returns a tuple with the Pid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPid

`func (o *Post) SetPid(v int32)`

SetPid sets Pid field to given value.


### GetTid

`func (o *Post) GetTid() int32`

GetTid returns the Tid field if non-nil, zero value otherwise.

### GetTidOk

`func (o *Post) GetTidOk() (*int32, bool)`

GetTidOk returns a tuple with the Tid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTid

`func (o *Post) SetTid(v int32)`

SetTid sets Tid field to given value.


### GetUid

`func (o *Post) GetUid() int32`

GetUid returns the Uid field if non-nil, zero value otherwise.

### GetUidOk

`func (o *Post) GetUidOk() (*int32, bool)`

GetUidOk returns a tuple with the Uid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUid

`func (o *Post) SetUid(v int32)`

SetUid sets Uid field to given value.


### GetUsername

`func (o *Post) GetUsername() string`

GetUsername returns the Username field if non-nil, zero value otherwise.

### GetUsernameOk

`func (o *Post) GetUsernameOk() (*string, bool)`

GetUsernameOk returns a tuple with the Username field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUsername

`func (o *Post) SetUsername(v string)`

SetUsername sets Username field to given value.


### GetDateline

`func (o *Post) GetDateline() int64`

GetDateline returns the Dateline field if non-nil, zero value otherwise.

### GetDatelineOk

`func (o *Post) GetDatelineOk() (*int64, bool)`

GetDatelineOk returns a tuple with the Dateline field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDateline

`func (o *Post) SetDateline(v int64)`

SetDateline sets Dateline field to given value.


### GetSubject

`func (o *Post) GetSubject() string`

GetSubject returns the Subject field if non-nil, zero value otherwise.

### GetSubjectOk

`func (o *Post) GetSubjectOk() (*string, bool)`

GetSubjectOk returns a tuple with the Subject field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSubject

`func (o *Post) SetSubject(v string)`

SetSubject sets Subject field to given value.


### GetMessage

`func (o *Post) GetMessage() string`

GetMessage returns the Message field if non-nil, zero value otherwise.

### GetMessageOk

`func (o *Post) GetMessageOk() (*string, bool)`

GetMessageOk returns a tuple with the Message field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMessage

`func (o *Post) SetMessage(v string)`

SetMessage sets Message field to given value.


### GetHtml

`func (o *Post) GetHtml() string`

GetHtml returns the Html field if non-nil, zero value otherwise.

### GetHtmlOk

`func (o *Post) GetHtmlOk() (*string, bool)`

GetHtmlOk returns a tuple with the Html field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHtml

`func (o *Post) SetHtml(v string)`

SetHtml sets Html field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


