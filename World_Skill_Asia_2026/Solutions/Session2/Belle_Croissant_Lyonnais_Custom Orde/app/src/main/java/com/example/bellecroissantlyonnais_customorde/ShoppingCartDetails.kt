package com.example.bellecroissantlyonnais_customorde

import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Bundle
import android.util.Log
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material3.Card
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.ProgressIndicatorDefaults
import androidx.compose.material3.Text
import androidx.compose.material3.TextField
import androidx.compose.runtime.Composable
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableDoubleStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.lifecycleScope
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody

class ShoppingCartDetails : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        var userId = "B3F7AF7E-6308-D83C-4D76-001D5FA8CDC6"
        var cart = mutableStateOf<List<ShoppingCart>>(emptyList())
        setContent {
            ShoppingCartDetailsUI(cart)
        }
        lifecycleScope.launch {

            try {
                cart.value = withContext(Dispatchers.IO) {

                    val request = Request.Builder()
                        .url("http://10.0.2.2:5227/api/ShoppingCarts/$userId").build()
                    val response = OkHttpClient().newCall(request).execute()
                    if (!response.isSuccessful) throw Throwable(response.message)
                    val json = response.body.string()
                    val type = object : TypeToken<List<ShoppingCart>>() {}.type
                    val a = Gson().fromJson<List<ShoppingCart>>(json, type)
                    Log.i("Datu" , a.toString())
                      a
                }

            } catch (ex: Exception) {
                Toast.makeText(
                    this@ShoppingCartDetails,
                    "Failed to Fetch Product : $ex",
                    Toast.LENGTH_SHORT
                )
                    .show()
            }
        }
    }
}

@Composable
fun ShoppingCartDetailsUI(cart : MutableState<List<ShoppingCart>>) {
    var context = LocalContext.current
    var scope = rememberCoroutineScope()
    var finalPrice by remember { mutableDoubleStateOf(0.0) }
    fun bitmap(filename: String): Bitmap? {
        return try {
            val inputstream = context.assets.open(filename)
            BitmapFactory.decodeStream(inputstream)
        } catch (ex: Exception) {
            null
        }
    }
    Text("Cart Management" , fontSize = 32.sp, fontWeight = FontWeight.ExtraBold)
    if (cart.value.isEmpty()) {
        Column(
            modifier = Modifier.fillMaxSize(),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            CircularProgressIndicator(color = ProgressIndicatorDefaults.circularColor)
            Text("No Items in cart found.")
        }
    } else {
       finalPrice =  cart.value.sumOf { it.price }
        Column(modifier = Modifier
            .fillMaxSize()
            .padding(16.dp) , verticalArrangement = Arrangement.SpaceBetween) {
            Column() {

Spacer(Modifier.height(16.dp))
            LazyColumn() {
                itemsIndexed(items = cart.value) { index , item ->
                    Card(modifier = Modifier
                        .fillMaxWidth()
                        .padding(5.dp)) {

                        Row(modifier = Modifier.padding(5.dp) , horizontalArrangement = Arrangement.SpaceBetween , verticalAlignment = Alignment.CenterVertically ) {
                            val bmp = bitmap("${item.product!!.productName}.png")
                            bmp?.let {
                                Image(bitmap = bmp.asImageBitmap(), null , contentScale = ContentScale.FillWidth , modifier = Modifier.width(80.dp).clickable(onClick = {
                                    var intent = Intent(context , ProductDetails::class.java)
                                    intent.putExtra("id", item.productId)
                                    context.startActivity(intent)
                                }))
                            }
                            Spacer(Modifier.width(5.dp))
                            Column(modifier = Modifier.weight(1f)) {
                                Text(item.product!!.productName , fontSize = 20.sp, fontWeight = FontWeight.ExtraBold ,
                                    modifier = Modifier.clickable(onClick = {
                                    var intent = Intent(context , ProductDetails::class.java)
                                    intent.putExtra("id", item.productId)
                                    context.startActivity(intent)
                                }))
                               Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween , verticalAlignment = Alignment.CenterVertically) {
                                Text("Price : ${item.product!!.price}")
                                   Text("Quantity :")
                                   TextField(modifier = Modifier.width(60.dp) , value = item.quantity.toString() , onValueChange = {
                                           input ->

                                       input.toIntOrNull()?.let { quantity ->

                                           cart.value = cart.value.toMutableList().apply {
                                               this[index] = this[index].copy(

                                                           quantity = quantity,
                                                   price = this[index].product!!.price * quantity
                                               )

                                           }

                                       }
                                   } , keyboardOptions = KeyboardOptions(
                                       keyboardType =  KeyboardType.Number))
                               }
                                Text("Customizations: ")
                                if (item.cartCustomisations?.isEmpty() == true) Text("No Customisations Applied.")
                                else {
                                    item.cartCustomisations?.forEach {
                                        Text(
                                            "${it.customisation?.customizationType} : ${it.customisation?.customizationOption}"
                                        )
                                    }
                                }
                            }


                            Spacer(Modifier.width(5.dp))
                            Column(
                                modifier = Modifier.fillMaxHeight(),
                                verticalArrangement = Arrangement.SpaceBetween
                            ) {
                                Icon(Icons.Default.Delete, null , modifier = Modifier.clickable(
                                    onClick = {
                                        try {


                                            scope.launch {
                                                val response = withContext(Dispatchers.IO) {
                                                    val req = Request.Builder()
                                                        .delete(null)
                                                        .url("http://10.0.2.2:5227/api/shoppingcarts/${item.id}")
                                                        .build()
                                                    OkHttpClient().newCall(req).execute()
                                                }
                                                if (response.isSuccessful) {
                                                    Toast.makeText(
                                                        context,
                                                        "Item deleted Successfully",
                                                        Toast.LENGTH_SHORT
                                                    )
                                                        .show()
                                                    cart.value -= item
                                                }
                                            }
                                        }catch (ex : Exception){
                                            Toast.makeText(context, "Failed to Delete", Toast.LENGTH_SHORT).show()
                                        }

                                }))
                                Spacer(Modifier.height(10.dp))

                                Text(item.price.toString() , fontSize = 16.sp , fontWeight = FontWeight.Bold)
                            }
                        }
                    }
                }
            }
        }
            Row(horizontalArrangement = Arrangement.SpaceBetween , modifier = Modifier.fillMaxWidth()) {
                Text("Final Price : $finalPrice")
                Text(" Checkout  🛒" , modifier = Modifier.clickable(onClick = {
                    var checkoutData = mutableListOf<CheckOutDTO>()
                    cart.value.forEach {
                        checkoutData.add(CheckOutDTO(it.id, it.quantity))
                    }
                        if (checkoutData.isEmpty()) {
                            Toast.makeText(context, "No Items on Cart to Checkout", Toast.LENGTH_SHORT).show()
                            return@clickable 
                        }
                    scope.launch {
                        var json = Gson().toJson(checkoutData)
                        var body = json.toRequestBody("application/json".toMediaType())
                        var req = Request.Builder().put(body).url("http://10.0.2.2:5227/api/ShoppingCarts/Checkout").build()
                        var response  = withContext(Dispatchers.IO){
                            OkHttpClient().newCall(req).execute()
                        }
                        if(!response.isSuccessful){
                            Toast.makeText(context, "There are some error", Toast.LENGTH_SHORT).show()
                            return@launch
                        }else{
                            Toast.makeText(context, "Cart Updated", Toast.LENGTH_SHORT).show()
                            var intent = Intent(context , OrderHistory::class.java)
                            context.startActivity(intent)
                        }
                    }
                }))
            }
        }
    }
}

data class CheckOutDTO(
    var id: Int?,
    var quantity: Int
)