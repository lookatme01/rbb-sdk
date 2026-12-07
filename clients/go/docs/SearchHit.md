# SearchHit

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Pid** | **int32** |  | 
**Tid** | **int32** |  | 
**Subject** | **string** |  | 
**Username** | **string** |  | 
**Dateline** | **int64** |  | 
**Rank** | **float32** |  | 

## Methods

### NewSearchHit

`func NewSearchHit(pid int32, tid int32, subject string, username string, dateline int64, rank float32, ) *SearchHit`

NewSearchHit instantiates a new SearchHit object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSearchHitWithDefaults

`func NewSearchHitWithDefaults() *SearchHit`

NewSearchHitWithDefaults instantiates a new SearchHit object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPid

`func (o *SearchHit) GetPid() int32`

GetPid returns the Pid field if non-nil, zero value otherwise.

### GetPidOk

`func (o *SearchHit) GetPidOk() (*int32, bool)`

GetPidOk returns a tuple with the Pid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPid

`func (o *SearchHit) SetPid(v int32)`

SetPid sets Pid field to given value.


### GetTid

`func (o *SearchHit) GetTid() int32`

GetTid returns the Tid field if non-nil, zero value otherwise.

### GetTidOk

`func (o *SearchHit) GetTidOk() (*int32, bool)`

GetTidOk returns a tuple with the Tid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTid

`func (o *SearchHit) SetTid(v int32)`

SetTid sets Tid field to given value.


### GetSubject

`func (o *SearchHit) GetSubject() string`

GetSubject returns the Subject field if non-nil, zero value otherwise.

### GetSubjectOk

`func (o *SearchHit) GetSubjectOk() (*string, bool)`

GetSubjectOk returns a tuple with the Subject field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSubject

`func (o *SearchHit) SetSubject(v string)`

SetSubject sets Subject field to given value.


### GetUsername

`func (o *SearchHit) GetUsername() string`

GetUsername returns the Username field if non-nil, zero value otherwise.

### GetUsernameOk

`func (o *SearchHit) GetUsernameOk() (*string, bool)`

GetUsernameOk returns a tuple with the Username field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUsername

`func (o *SearchHit) SetUsername(v string)`

SetUsername sets Username field to given value.


### GetDateline

`func (o *SearchHit) GetDateline() int64`

GetDateline returns the Dateline field if non-nil, zero value otherwise.

### GetDatelineOk

`func (o *SearchHit) GetDatelineOk() (*int64, bool)`

GetDatelineOk returns a tuple with the Dateline field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDateline

`func (o *SearchHit) SetDateline(v int64)`

SetDateline sets Dateline field to given value.


### GetRank

`func (o *SearchHit) GetRank() float32`

GetRank returns the Rank field if non-nil, zero value otherwise.

### GetRankOk

`func (o *SearchHit) GetRankOk() (*float32, bool)`

GetRankOk returns a tuple with the Rank field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRank

`func (o *SearchHit) SetRank(v float32)`

SetRank sets Rank field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


