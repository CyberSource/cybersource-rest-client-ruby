# CyberSource::Iccv1tokensConsumerIdentity

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**identity_type** | **String** | (Required) Type of Consumer Identity transmitted or collected.   Possible values:     - &#x60;EMAIL_ADDRESS&#x60;   - &#x60;MOBILE_PHONE_NUMBER&#x60;   - &#x60;USER_NAME&#x60;  | 
**identity_value** | **String** | (Required) Consumer Identity value that corresponds to the Consumer Identity Type. | 
**identity_provider** | **String** | (Optional) Identity provider of the Consumer Identity.   Possible values:     - &#x60;VISA&#x60;   - &#x60;PARTNER&#x60; (Default)  | [optional] 
**identity_provider_url** | **String** | (Optional) Domain Name/URL(iss) of the Identity provider of the Consumer Identity. | [optional] 


