package com.example.postsapp

data class Posts(
    var posts:List<Post>
)
data class Post(
    var title : String,
    var body : String ,
   var  id : Int,
var    tags : List<String>,
val reactions : Reactions,
var views : Int,
var userId : Int
)
data class  Reactions(
    var likes: Int,
    var dislikes:Int,

)
data class User(
    val  id:Int,
    val  firstName:String,
val  lastName:String,
val  maidenName:String,
val  gender:String,
val  email:String,
val  username:String,
val  image:String,
)