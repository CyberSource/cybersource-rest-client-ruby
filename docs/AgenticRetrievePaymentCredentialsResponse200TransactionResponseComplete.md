# CyberSource::AgenticRetrievePaymentCredentialsResponse200TransactionResponseComplete

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**client_correlation_id** | **String** | Client Correlation Id used during the tokenization or during FIDO assertion. | 
**instruction_id** | **String** | Instruction identifier. | 
**status** | **String** | Status of the Retrieve Payment Credentials request.   Possible values:   - &#x60;COMPLETED&#x60; - the signed payload is present and ready for use by the merchant&#39;s payment processor.  | [optional] 
**signed_payload** | **String** | Signed payload containing the payment credentials. | [optional] 
**network** | **String** | Card network of the credential. Returned for purchase intents created with Credentials for instruction. | [optional] 
**pan_last_four** | **String** | Last four digits of the card number. Returned for purchase intents created with Credentials for instruction. | [optional] 
**pan_expiration_month** | **String** | Card expiration month, 2 digits. Returned for purchase intents created with Credentials for instruction. | [optional] 
**pan_expiration_year** | **String** | Card expiration year, 4 digits. Returned for purchase intents created with Credentials for instruction. | [optional] 
**payment_account_reference** | **String** | Payment Account Reference, returned when available, for purchase intents created with Credentials for instruction. | [optional] 


