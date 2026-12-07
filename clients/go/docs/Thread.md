# Thread

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Tid** | **int32** |  | 
**Fid** | **int32** |  | 
**Subject** | **string** |  | 
**Prefix** | **int32** |  | 
**Uid** | **int32** |  | 
**Username** | **string** |  | 
**Dateline** | **int64** |  | 
**Lastpost** | **int64** |  | 
**Lastposter** | **string** |  | 
**Lastposteruid** | **int32** |  | 
**Replies** | **int32** |  | 
**Views** | **int32** |  | 
**Sticky** | **bool** |  | 
**Closed** | **bool** |  | 
**Poll** | **bool** |  | 
**Visible** | **int32** |  | 

## Methods

### NewThread

`func NewThread(tid int32, fid int32, subject string, prefix int32, uid int32, username string, dateline int64, lastpost int64, lastposter string, lastposteruid int32, replies int32, views int32, sticky bool, closed bool, poll bool, visible int32, ) *Thread`

NewThread instantiates a new Thread object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewThreadWithDefaults

`func NewThreadWithDefaults() *Thread`

NewThreadWithDefaults instantiates a new Thread object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTid

`func (o *Thread) GetTid() int32`

GetTid returns the Tid field if non-nil, zero value otherwise.

### GetTidOk

`func (o *Thread) GetTidOk() (*int32, bool)`

GetTidOk returns a tuple with the Tid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTid

`func (o *Thread) SetTid(v int32)`

SetTid sets Tid field to given value.


### GetFid

`func (o *Thread) GetFid() int32`

GetFid returns the Fid field if non-nil, zero value otherwise.

### GetFidOk

`func (o *Thread) GetFidOk() (*int32, bool)`

GetFidOk returns a tuple with the Fid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFid

`func (o *Thread) SetFid(v int32)`

SetFid sets Fid field to given value.


### GetSubject

`func (o *Thread) GetSubject() string`

GetSubject returns the Subject field if non-nil, zero value otherwise.

### GetSubjectOk

`func (o *Thread) GetSubjectOk() (*string, bool)`

GetSubjectOk returns a tuple with the Subject field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSubject

`func (o *Thread) SetSubject(v string)`

SetSubject sets Subject field to given value.


### GetPrefix

`func (o *Thread) GetPrefix() int32`

GetPrefix returns the Prefix field if non-nil, zero value otherwise.

### GetPrefixOk

`func (o *Thread) GetPrefixOk() (*int32, bool)`

GetPrefixOk returns a tuple with the Prefix field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPrefix

`func (o *Thread) SetPrefix(v int32)`

SetPrefix sets Prefix field to given value.


### GetUid

`func (o *Thread) GetUid() int32`

GetUid returns the Uid field if non-nil, zero value otherwise.

### GetUidOk

`func (o *Thread) GetUidOk() (*int32, bool)`

GetUidOk returns a tuple with the Uid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUid

`func (o *Thread) SetUid(v int32)`

SetUid sets Uid field to given value.


### GetUsername

`func (o *Thread) GetUsername() string`

GetUsername returns the Username field if non-nil, zero value otherwise.

### GetUsernameOk

`func (o *Thread) GetUsernameOk() (*string, bool)`

GetUsernameOk returns a tuple with the Username field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUsername

`func (o *Thread) SetUsername(v string)`

SetUsername sets Username field to given value.


### GetDateline

`func (o *Thread) GetDateline() int64`

GetDateline returns the Dateline field if non-nil, zero value otherwise.

### GetDatelineOk

`func (o *Thread) GetDatelineOk() (*int64, bool)`

GetDatelineOk returns a tuple with the Dateline field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDateline

`func (o *Thread) SetDateline(v int64)`

SetDateline sets Dateline field to given value.


### GetLastpost

`func (o *Thread) GetLastpost() int64`

GetLastpost returns the Lastpost field if non-nil, zero value otherwise.

### GetLastpostOk

`func (o *Thread) GetLastpostOk() (*int64, bool)`

GetLastpostOk returns a tuple with the Lastpost field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastpost

`func (o *Thread) SetLastpost(v int64)`

SetLastpost sets Lastpost field to given value.


### GetLastposter

`func (o *Thread) GetLastposter() string`

GetLastposter returns the Lastposter field if non-nil, zero value otherwise.

### GetLastposterOk

`func (o *Thread) GetLastposterOk() (*string, bool)`

GetLastposterOk returns a tuple with the Lastposter field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastposter

`func (o *Thread) SetLastposter(v string)`

SetLastposter sets Lastposter field to given value.


### GetLastposteruid

`func (o *Thread) GetLastposteruid() int32`

GetLastposteruid returns the Lastposteruid field if non-nil, zero value otherwise.

### GetLastposteruidOk

`func (o *Thread) GetLastposteruidOk() (*int32, bool)`

GetLastposteruidOk returns a tuple with the Lastposteruid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLastposteruid

`func (o *Thread) SetLastposteruid(v int32)`

SetLastposteruid sets Lastposteruid field to given value.


### GetReplies

`func (o *Thread) GetReplies() int32`

GetReplies returns the Replies field if non-nil, zero value otherwise.

### GetRepliesOk

`func (o *Thread) GetRepliesOk() (*int32, bool)`

GetRepliesOk returns a tuple with the Replies field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReplies

`func (o *Thread) SetReplies(v int32)`

SetReplies sets Replies field to given value.


### GetViews

`func (o *Thread) GetViews() int32`

GetViews returns the Views field if non-nil, zero value otherwise.

### GetViewsOk

`func (o *Thread) GetViewsOk() (*int32, bool)`

GetViewsOk returns a tuple with the Views field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetViews

`func (o *Thread) SetViews(v int32)`

SetViews sets Views field to given value.


### GetSticky

`func (o *Thread) GetSticky() bool`

GetSticky returns the Sticky field if non-nil, zero value otherwise.

### GetStickyOk

`func (o *Thread) GetStickyOk() (*bool, bool)`

GetStickyOk returns a tuple with the Sticky field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSticky

`func (o *Thread) SetSticky(v bool)`

SetSticky sets Sticky field to given value.


### GetClosed

`func (o *Thread) GetClosed() bool`

GetClosed returns the Closed field if non-nil, zero value otherwise.

### GetClosedOk

`func (o *Thread) GetClosedOk() (*bool, bool)`

GetClosedOk returns a tuple with the Closed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetClosed

`func (o *Thread) SetClosed(v bool)`

SetClosed sets Closed field to given value.


### GetPoll

`func (o *Thread) GetPoll() bool`

GetPoll returns the Poll field if non-nil, zero value otherwise.

### GetPollOk

`func (o *Thread) GetPollOk() (*bool, bool)`

GetPollOk returns a tuple with the Poll field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPoll

`func (o *Thread) SetPoll(v bool)`

SetPoll sets Poll field to given value.


### GetVisible

`func (o *Thread) GetVisible() int32`

GetVisible returns the Visible field if non-nil, zero value otherwise.

### GetVisibleOk

`func (o *Thread) GetVisibleOk() (*int32, bool)`

GetVisibleOk returns a tuple with the Visible field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVisible

`func (o *Thread) SetVisible(v int32)`

SetVisible sets Visible field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


