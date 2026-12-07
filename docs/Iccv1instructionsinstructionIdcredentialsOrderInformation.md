# CyberSource::Iccv1instructionsinstructionIdcredentialsOrderInformation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**amount_detail** | [**IccAmountDetail**](IccAmountDetail.md) |  | 
**ship_to** | [**Iccv1instructionsinstructionIdcredentialsOrderInformationShipTo**](Iccv1instructionsinstructionIdcredentialsOrderInformationShipTo.md) |  | [optional] 
**line_items** | [**Array&lt;Iccv1instructionsinstructionIdcredentialsTransactionDataOrderInformationLineItems&gt;**](Iccv1instructionsinstructionIdcredentialsTransactionDataOrderInformationLineItems.md) | (Optional) Ignored for purchase intents created with Credentials for instruction. | [optional] 
**delivery_method** | **String** | (Conditional) An indication of the manner in which the purchased goods are to be delivered   Possible values:     - &#x60;NO_DELIVERY&#x60;   - &#x60;ADDRESS_BILLING&#x60;   - &#x60;ADDRESS_ON_FILE&#x60;   - &#x60;ADDRESS_OTHER&#x60;   - &#x60;PICKUP&#x60;   - &#x60;ELECTRONIC&#x60;  | [optional] 


