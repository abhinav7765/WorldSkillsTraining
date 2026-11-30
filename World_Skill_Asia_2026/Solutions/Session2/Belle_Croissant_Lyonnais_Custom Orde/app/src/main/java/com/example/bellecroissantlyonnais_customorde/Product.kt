package com.example.bellecroissantlyonnais_customorde

data class Product(
    var  productId : String ,
var  productName : String ,
var  category : String ,
var  price : Double ,
var  cost : Double ,
var  description : String ,
var  seasonal : Boolean ,
var  active : Boolean ,
var  introducedDate : String ,
var  ingredients : String ,
var  isFav : Boolean
)
