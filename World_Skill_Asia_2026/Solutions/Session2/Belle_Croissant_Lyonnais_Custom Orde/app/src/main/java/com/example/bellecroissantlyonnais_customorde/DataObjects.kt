package com.example.bellecroissantlyonnais_customorde

data class OrderCustomisation (
    var  orderCustomisationId : Int,
    var  customizationType : String,
    var  customizationOption : String,
    var  additionalCost : Double,
    var  prerequisiteOption : String,
    var  maxQuantity : Int,
    var  applicableCategories : String
)
data class CartCustomisation(
    var id :Int?,
    var cartId : Int?,
var customisationId : Int?,
var quantity : Int,
    var price : Double,
var  customisation :OrderCustomisation?
)

data class ProductDetailsData(
    var product : Product ,
    var cartCustomisations :  List<CartCustomisation>?,
    var inCart : Boolean
)
data class ShoppingCart(
    var id: Int?,
    var userId: String,
    var productId: String,
    var quantity: Int,
    var price: Double,
    var cartCustomisations: List<CartCustomisation>?,
    var product: Product?
)
data class  AddCartReq(
    var cart : ShoppingCart,
    var customisations : List<CartCustomisation>

)

data class OrderHistoryData(
    var orderId: String,
    var orderNumber: String,
    var status: Int,
    var itemCount: Int,
    var paymentMethod: String,
    var orderDate: String,
    var totalAmount: Double
){
    fun getStatusText(status: Int): String {
        return when (status) {
            1 -> "Pending"
            2 -> "Processing"
            3 -> "Completed"
            4 -> "Cancelled"
            else -> "Unknown"
        }
    }
}
data class  OrderDetailsData(
var orderId: String,
var orderNumber: String,
var status: Int,
var itemCount: Int,
var paymentMethod: String,
var orderDate: String,
var totalAmount: Double,
var products : List<OrderDetailProducts>
){
    fun getStatusText(status: Int): String {
        return when (status) {
            1 -> "Pending"
            2 -> "Processing"
            3 -> "Completed"
            4 -> "Cancelled"
            else -> "Unknown"
        }
    }
}

data class  OrderDetailProducts(
    var product : Product ,
     var price: Double,
 var    quantity: Int
)