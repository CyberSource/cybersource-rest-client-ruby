# CyberSource::Iccv1tokensEnrollDeviceInformation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**user_agent** | **String** | (Conditional) Base64 Encoded userAgent string of the connecting client application, with no padding.   User agent string of the connecting client application.   Maximum length: 2048 characters.   Conditionality:   - Required for browsers - Optional for non-browsers  | [optional] 
**application_name** | **String** | (Required) Name of the calling client or integration application — not necessarily the merchant name. | 
**fingerprint_session_id** | **String** | (Optional) Device Fingerprinting Session identifier. | [optional] 
**country** | **String** | (Optional) ISO 3166-1 alpha-2 country code. The country where the Consumer is accessing the service from. | [optional] 
**device_data** | [**Iccv1tokensDeviceInformationDeviceData**](Iccv1tokensDeviceInformationDeviceData.md) |  | 
**ip_address** | **String** | (Required) IP address of the consumer&#39;s device. Both IPv4 (for example, 192.168.0.100) and IPv6 (for example, 2001:db8::1) addresses are supported. | 
**client_device_id** | **String** | (Optional) Unique identifier of the consumer&#39;s device. | [optional] 


