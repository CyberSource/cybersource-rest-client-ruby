# CyberSource::Iccv1credentialsforinstructionTransactionDataPaymentOptions

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**dynamic_data_type** | **String** | (Optional) Type of dynamic data required on the payment credentials.   Possible values:   - &#x60;CARD_APPLICATION_CRYPTOGRAM_SHORT_FORM&#x60; (Default)   - &#x60;DYNAMIC_CARD_SECURITY_CODE&#x60;   - &#x60;NONE&#x60;  | [optional] 
**encryption_override** | **BOOLEAN** | (Optional) When true, return the payment credentials as a signed-but-not-encrypted payload even if a merchant encryption key is configured. Default false. | [optional] [default to false]


