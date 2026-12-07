# CyberSource::CredentialsForInstructionResponse200

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**client_correlation_id** | **String** | Client Correlation Id used during the tokenization or during FIDO assertion. | 
**instruction_id** | **String** | Unique instruction identifier. | 
**status** | **String** | Status of the request. Always COMPLETED for this endpoint.   Possible values:   - &#x60;COMPLETED&#x60;  | [optional] 
**signed_payload** | **String** | Signed payload containing the payment credentials. A JWS-signed payload, or an encrypted-and-signed JWE when the merchant has an encryption key configured and encryptionOverride was not set to true. | [optional] 
**network** | **String** | Card network of the credential. | [optional] 
**pan_last_four** | **String** | Last four digits of the card number. | [optional] 
**pan_expiration_month** | **String** | Card expiration month, 2 digits. | [optional] 
**pan_expiration_year** | **String** | Card expiration year, 4 digits. | [optional] 
**payment_account_reference** | **String** | Payment Account Reference, returned when available. | [optional] 


