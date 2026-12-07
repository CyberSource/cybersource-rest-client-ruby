# CyberSource::Iccv1instructionsinstructionIdconfirmationsOrderInformation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**order_id** | **String** | (Optional) Unique identifier for the order. Ignored for purchase intents created with Credentials for instruction. | [optional] 
**order_status** | **String** | (Optional) Status of the order. Ignored for purchase intents created with Credentials for instruction. | [optional] 
**order_date** | **String** | (Optional) Order date (UTC time in Epoch format). Ignored for purchase intents created with Credentials for instruction. | [optional] 
**expected_delivery_date** | **String** | (Optional) Expected delivery date for the order (UTC time in Epoch format). Ignored for purchase intents created with Credentials for instruction. | [optional] 
**amount_detail** | [**IccAmountDetail**](IccAmountDetail.md) |  | 
**ship_to** | [**Iccv1instructionsinstructionIdcredentialsOrderInformationShipTo**](Iccv1instructionsinstructionIdcredentialsOrderInformationShipTo.md) |  | [optional] 
**shipping_details** | [**IccShippingDetails**](IccShippingDetails.md) |  | [optional] 
**tracking_id** | **String** | (Optional) Tracking ID for the shipment. Ignored for purchase intents created with Credentials for instruction. | [optional] 
**carrier** | **String** | (Optional) Shipping carrier or provider. Ignored for purchase intents created with Credentials for instruction. | [optional] 
**line_items** | [**Array&lt;Iccv1instructionsinstructionIdcredentialsOrderInformationLineItems&gt;**](Iccv1instructionsinstructionIdcredentialsOrderInformationLineItems.md) | (Optional) Ignored for purchase intents created with Credentials for instruction. | [optional] 


