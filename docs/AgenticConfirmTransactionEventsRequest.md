# CyberSource::AgenticConfirmTransactionEventsRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**client_correlation_id** | **String** | (Required) Client Correlation Id used during the tokenization or during FIDO assertion. You may reuse a value, but if you do, use the same value consistently across all associated ICC calls. | 
**payment_information** | [**Iccv1tokensPaymentInformation**](Iccv1tokensPaymentInformation.md) |  | 
**confirmation_data** | [**Array&lt;Iccv1instructionsinstructionIdconfirmationsConfirmationData&gt;**](Iccv1instructionsinstructionIdconfirmationsConfirmationData.md) | (Required) Contains Transaction, Order and Payment Confirmation Events. | 
**agent** | [**Iccv1credentialsforinstructionAgent**](Iccv1credentialsforinstructionAgent.md) |  | [optional] 
**instruction_completed** | **BOOLEAN** | (Optional) For purchase intents created with Credentials for instruction only. Set to true to mark the purchase intent COMPLETED and prevent further credential retrievals. Ignored for other purchase intents. Optional even for the VIC V2 bundle API, where the instruction was created by /icc/v1/credentials-for-instruction; when omitted or false, the purchase intent stays ACTIVE. Send true only when no further credential retrievals are needed; it also overrides the mandateReferenceData status values. | [optional] 
**mandates_completed** | **BOOLEAN** | (Optional) For other purchase intents only; ignored for purchase intents created with Credentials for instruction. Set to true to mark all mandates linked to this purchase intent as completed, with your agent treated as the authoritative source for reconciliation. | [optional] 


