# Alert

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **int64** |  | 
**Kind** | **string** |  | 
**Text** | **string** |  | 
**Url** | **string** |  | 
**Dateline** | **int64** |  | 
**Unread** | **bool** |  | 

## Methods

### NewAlert

`func NewAlert(id int64, kind string, text string, url string, dateline int64, unread bool, ) *Alert`

NewAlert instantiates a new Alert object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAlertWithDefaults

`func NewAlertWithDefaults() *Alert`

NewAlertWithDefaults instantiates a new Alert object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Alert) GetId() int64`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Alert) GetIdOk() (*int64, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Alert) SetId(v int64)`

SetId sets Id field to given value.


### GetKind

`func (o *Alert) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *Alert) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *Alert) SetKind(v string)`

SetKind sets Kind field to given value.


### GetText

`func (o *Alert) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *Alert) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *Alert) SetText(v string)`

SetText sets Text field to given value.


### GetUrl

`func (o *Alert) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *Alert) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *Alert) SetUrl(v string)`

SetUrl sets Url field to given value.


### GetDateline

`func (o *Alert) GetDateline() int64`

GetDateline returns the Dateline field if non-nil, zero value otherwise.

### GetDatelineOk

`func (o *Alert) GetDatelineOk() (*int64, bool)`

GetDatelineOk returns a tuple with the Dateline field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDateline

`func (o *Alert) SetDateline(v int64)`

SetDateline sets Dateline field to given value.


### GetUnread

`func (o *Alert) GetUnread() bool`

GetUnread returns the Unread field if non-nil, zero value otherwise.

### GetUnreadOk

`func (o *Alert) GetUnreadOk() (*bool, bool)`

GetUnreadOk returns a tuple with the Unread field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnread

`func (o *Alert) SetUnread(v bool)`

SetUnread sets Unread field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


