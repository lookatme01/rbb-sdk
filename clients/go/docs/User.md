# User

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Uid** | **int32** |  | 
**Username** | **string** |  | 
**Usertitle** | **string** |  | 
**Avatar** | **string** |  | 
**Postnum** | **int32** |  | 
**Threadnum** | **int32** |  | 
**Regdate** | **int64** |  | 
**Reputation** | **int32** |  | 
**Online** | **bool** |  | 
**Group** | **string** |  | 
**Website** | **string** |  | 
**Badges** | [**[]Badge**](Badge.md) |  | 

## Methods

### NewUser

`func NewUser(uid int32, username string, usertitle string, avatar string, postnum int32, threadnum int32, regdate int64, reputation int32, online bool, group string, website string, badges []Badge, ) *User`

NewUser instantiates a new User object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewUserWithDefaults

`func NewUserWithDefaults() *User`

NewUserWithDefaults instantiates a new User object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetUid

`func (o *User) GetUid() int32`

GetUid returns the Uid field if non-nil, zero value otherwise.

### GetUidOk

`func (o *User) GetUidOk() (*int32, bool)`

GetUidOk returns a tuple with the Uid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUid

`func (o *User) SetUid(v int32)`

SetUid sets Uid field to given value.


### GetUsername

`func (o *User) GetUsername() string`

GetUsername returns the Username field if non-nil, zero value otherwise.

### GetUsernameOk

`func (o *User) GetUsernameOk() (*string, bool)`

GetUsernameOk returns a tuple with the Username field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUsername

`func (o *User) SetUsername(v string)`

SetUsername sets Username field to given value.


### GetUsertitle

`func (o *User) GetUsertitle() string`

GetUsertitle returns the Usertitle field if non-nil, zero value otherwise.

### GetUsertitleOk

`func (o *User) GetUsertitleOk() (*string, bool)`

GetUsertitleOk returns a tuple with the Usertitle field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUsertitle

`func (o *User) SetUsertitle(v string)`

SetUsertitle sets Usertitle field to given value.


### GetAvatar

`func (o *User) GetAvatar() string`

GetAvatar returns the Avatar field if non-nil, zero value otherwise.

### GetAvatarOk

`func (o *User) GetAvatarOk() (*string, bool)`

GetAvatarOk returns a tuple with the Avatar field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvatar

`func (o *User) SetAvatar(v string)`

SetAvatar sets Avatar field to given value.


### GetPostnum

`func (o *User) GetPostnum() int32`

GetPostnum returns the Postnum field if non-nil, zero value otherwise.

### GetPostnumOk

`func (o *User) GetPostnumOk() (*int32, bool)`

GetPostnumOk returns a tuple with the Postnum field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPostnum

`func (o *User) SetPostnum(v int32)`

SetPostnum sets Postnum field to given value.


### GetThreadnum

`func (o *User) GetThreadnum() int32`

GetThreadnum returns the Threadnum field if non-nil, zero value otherwise.

### GetThreadnumOk

`func (o *User) GetThreadnumOk() (*int32, bool)`

GetThreadnumOk returns a tuple with the Threadnum field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetThreadnum

`func (o *User) SetThreadnum(v int32)`

SetThreadnum sets Threadnum field to given value.


### GetRegdate

`func (o *User) GetRegdate() int64`

GetRegdate returns the Regdate field if non-nil, zero value otherwise.

### GetRegdateOk

`func (o *User) GetRegdateOk() (*int64, bool)`

GetRegdateOk returns a tuple with the Regdate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRegdate

`func (o *User) SetRegdate(v int64)`

SetRegdate sets Regdate field to given value.


### GetReputation

`func (o *User) GetReputation() int32`

GetReputation returns the Reputation field if non-nil, zero value otherwise.

### GetReputationOk

`func (o *User) GetReputationOk() (*int32, bool)`

GetReputationOk returns a tuple with the Reputation field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReputation

`func (o *User) SetReputation(v int32)`

SetReputation sets Reputation field to given value.


### GetOnline

`func (o *User) GetOnline() bool`

GetOnline returns the Online field if non-nil, zero value otherwise.

### GetOnlineOk

`func (o *User) GetOnlineOk() (*bool, bool)`

GetOnlineOk returns a tuple with the Online field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnline

`func (o *User) SetOnline(v bool)`

SetOnline sets Online field to given value.


### GetGroup

`func (o *User) GetGroup() string`

GetGroup returns the Group field if non-nil, zero value otherwise.

### GetGroupOk

`func (o *User) GetGroupOk() (*string, bool)`

GetGroupOk returns a tuple with the Group field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroup

`func (o *User) SetGroup(v string)`

SetGroup sets Group field to given value.


### GetWebsite

`func (o *User) GetWebsite() string`

GetWebsite returns the Website field if non-nil, zero value otherwise.

### GetWebsiteOk

`func (o *User) GetWebsiteOk() (*string, bool)`

GetWebsiteOk returns a tuple with the Website field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWebsite

`func (o *User) SetWebsite(v string)`

SetWebsite sets Website field to given value.


### GetBadges

`func (o *User) GetBadges() []Badge`

GetBadges returns the Badges field if non-nil, zero value otherwise.

### GetBadgesOk

`func (o *User) GetBadgesOk() (*[]Badge, bool)`

GetBadgesOk returns a tuple with the Badges field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBadges

`func (o *User) SetBadges(v []Badge)`

SetBadges sets Badges field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


