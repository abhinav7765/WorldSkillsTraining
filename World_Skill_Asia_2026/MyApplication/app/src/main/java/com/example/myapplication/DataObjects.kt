package com.example.myapplication

data class UsersData(
    var users : List<UserData>
)
data class UserData(

    var id	:Int,
    val firstName : String,
val lastName : String,
val maidenName : String,
var age : Int,
val email : String,
val birthDate : String,
val image : String ,
    var address: Address?,
    var bank: CardDetails?
)
data class Address(
    var address: String,
var city: String,
var state: String,
var country: String

)
data class CardDetails(
    val cardExpire: String,
val cardNumber: String,
)
data class  Posts(
var posts : List<Post>,
    var total : Int
)
data class  Post(
    var title : String,
    var body : String
)