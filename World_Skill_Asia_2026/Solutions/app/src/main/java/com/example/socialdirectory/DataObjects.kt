package com.example.socialdirectory

data class UserData(
    var id	: Int,
  var   firstName: String,
 var lastName : String,
var maidenName : String ,

var email	: String,
    var image : String
)
data class UsersData(
  var  users : List<UserData>
)
data class  UserDetailsData(
    var id	: Int,
    var   firstName: String,
    var lastName : String,
    var maidenName : String ,
    var age : Int,
    var birthDate : String,
    var address: Address,
    var bank : CardDetails

)
data class Address(
    val address  : String,
val city  : String,
val state  : String,
val stateCode  : String,
val postalCode  : String,
    val country  : String,
)
data class CardDetails(
    val cardExpire  : String,
val cardNumber  : String,
val cardType  : String,
val currency  : String,
val iban  : String,
)

data class PostsData(
    var posts : List<Post>,
    var total : Int
)
data class Post(
    var title : String,
    var body : String
)