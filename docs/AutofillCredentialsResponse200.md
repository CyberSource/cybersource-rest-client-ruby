# CyberSource::AutofillCredentialsResponse200

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**client_correlation_id** | **String** | Client Correlation Id used during the tokenization or during FIDO assertion. | 
**instruction_id** | **String** | Transaction identifier. | [optional] 
**status** | **String** | Status of the request. Always &#x60;COMPLETED&#x60; for the Autofill endpoint. Possible values:   - &#x60;COMPLETED&#x60;  | [optional] 
**signed_payload** | **String** | Signed payload containing the payment credentials. | [optional] 


