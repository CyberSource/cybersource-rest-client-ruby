# CyberSource::PtsV2PaymentsRefundPost201ResponseProcessingInformation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**enhanced_data_enabled** | **BOOLEAN** | The possible values for the reply field are: - &#x60;true&#x60; : the airline data was included in the request to the processor. - &#x60;false&#x60; : the airline data was not included in the request to the processor.  Returned by authorization, capture, or credit services.  | [optional] 
**fast_refund** | **BOOLEAN** | Indicates whether the refund was processed through the fast refund flow or the standard settlement flow.  Applicable to follow-on refunds for merchants in India that use VPC processors.  Possible values: - &#x60;true&#x60;: The refund was processed as a fast refund. - &#x60;false&#x60;: The refund was processed as a standard batch file refund.  | [optional] 


