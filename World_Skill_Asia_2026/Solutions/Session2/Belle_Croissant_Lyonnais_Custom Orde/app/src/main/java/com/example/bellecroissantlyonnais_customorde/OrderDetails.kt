package com.example.bellecroissantlyonnais_customorde

import android.annotation.SuppressLint
import android.app.Activity
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Build
import android.os.Bundle
import android.text.format.DateFormat
import android.util.Log
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.annotation.RequiresApi
import androidx.compose.foundation.Image
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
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
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.Checkbox
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.lifecycleScope
import com.google.gson.Gson
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request
import java.time.Clock.offset
import java.time.OffsetDateTime
import java.time.ZoneId
import java.time.ZonedDateTime
import java.time.format.DateTimeFormatter
import java.util.Date
import kotlin.text.format

class OrderDetails : ComponentActivity() {
    @RequiresApi(Build.VERSION_CODES.O)
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        var orderId = intent.getStringExtra("orderId")
        var orderDetails = mutableStateOf<OrderDetailsData?>(null)
        setContent {
            OrderDetailsUI(orderDetails)
        }
        lifecycleScope.launch {

            try {
                var result = withContext(Dispatchers.IO) {

                    val request = Request.Builder()
                        .url("http://10.0.2.2:5227/api/ShoppingCarts/orderDetails/$orderId").build()
                    Log.i("requestu", request.toString())
                    val response = OkHttpClient().newCall(request).execute()
                    if (!response.isSuccessful) throw Throwable(response.message)
                    val json = response.body.string()
                    Log.i("jsonu", json)
                    Gson().fromJson(json, OrderDetailsData::class.java)
                }
                orderDetails.value = result
                Log.i("datu", result.toString())

            } catch (ex: Exception) {
                Log.i("CatchError", ex.toString())
                Toast.makeText(
                    this@OrderDetails,
                    "Failed to Fetch Product : $ex",
                    Toast.LENGTH_SHORT
                )
                    .show()
            }
        }
    }
}

@RequiresApi(Build.VERSION_CODES.O)
@SuppressLint("DefaultLocale")
@Composable
fun OrderDetailsUI(orderDetails: MutableState<OrderDetailsData?>) {
    var context = LocalContext.current
    var isEnabled  by remember { mutableStateOf(false) }

    var isLocalDate by remember { mutableStateOf(false) }
    fun bitmap(filename: String): Bitmap? {
        return try {
            var input = context.assets.open(filename)
            BitmapFactory.decodeStream(input)
        } catch (ex: Exception) {
            null
        }
    }
    Column(modifier = Modifier.fillMaxSize()) {
        Text("Order Detail", fontSize = 28.sp, fontWeight = FontWeight.ExtraBold)
        if (orderDetails.value == null) {
            Column(
                modifier = Modifier.fillMaxSize(),
                verticalArrangement = Arrangement.Center,
                horizontalAlignment = Alignment.CenterHorizontally
            ) {
                CircularProgressIndicator()
            }
        } else {
            isEnabled= orderDetails.value!!.status == 1

            val formatter = DateTimeFormatter.ofPattern("dd MMM yyyy hh:mm a XXX")

            val d = remember(orderDetails.value?.orderDate) {
                OffsetDateTime.parse(orderDetails.value?.orderDate)
            }

            val date =
                if (isLocalDate)
                    d.atZoneSameInstant(ZoneId.systemDefault()).format(formatter)
                else
                    d.format(formatter)
            Column(modifier = Modifier
                .fillMaxSize()
                .padding(16.dp)) {
                Column(modifier = Modifier.weight(1f)) {
                    if (orderDetails.value!!.products.isEmpty()) {
                        Column(
                            modifier = Modifier.fillMaxSize(),
                            verticalArrangement = Arrangement.Center,
                            horizontalAlignment = Alignment.CenterHorizontally
                        ) {
                            Text("No Products available.")
                        }
                    }

                    LazyColumn() {

                        items(items = orderDetails.value!!.products) { item ->
                            Card(modifier = Modifier.fillMaxWidth().padding(6.dp)) {
                                Row(modifier = Modifier.fillMaxWidth().padding(4.dp)) {
                                    var bmp = bitmap("${item.product.productName}.png")
                                    bmp?.let {
                                        Image(bitmap = bmp.asImageBitmap(), null, modifier = Modifier.width(80.dp) , contentScale = ContentScale.Fit)
                                    }
                                    Spacer(Modifier.height(8.dp))
                                    Column(modifier = Modifier.weight(1f)) {

                                        Text(
                                            item.product.productName,
                                            fontSize = 18.sp,
                                            fontWeight = FontWeight.Bold
                                        )
                                        Spacer(Modifier.height(8.dp))
                                        Text(String.format( "Price : %.2f" , item.price))
                                        Spacer(Modifier.height(8.dp))
                                        Text("Quantity : ${item.quantity}")
                                        Spacer(Modifier.height(8.dp))}
                                    Column(
                                        modifier = Modifier.fillMaxHeight(),
                                        verticalArrangement = Arrangement.Bottom
                                    ) {
                                        Text(
                                            String.format( "Price : %.2f" ,  (item.price * item.quantity))
                                           ,
                                            fontSize = 18.sp,
                                            fontWeight = FontWeight.Bold
                                        )

                                    }
                                }
                            }
                        }
                    }
                }
                Column() {
                    Box(modifier = Modifier.border(2.dp, Color.Black)) {
                        Column(modifier = Modifier.padding(8.dp)) {
                            Spacer(Modifier.height(8.dp))
                            Text("Order Number : ${orderDetails.value?.orderNumber}")
                            Spacer(Modifier.height(8.dp))
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween
                            ) {

                                Text("Date : $date")
                                Row(verticalAlignment = Alignment.CenterVertically) {
                                    Checkbox(
                                        checked = isLocalDate,
                                        onCheckedChange = {
                                            isLocalDate = it
                                        }
                                    )
                                    Text("Show Local Time")
                                }
                            }
                            Spacer(Modifier.height(8.dp))
                            Text("Payment Method : ${orderDetails.value?.paymentMethod}")
                            Spacer(Modifier.height(8.dp))
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween
                                , verticalAlignment = Alignment.CenterVertically
                            ) {

                                Text("Status : ${orderDetails.value!!.getStatusText(orderDetails.value!!.status)}")
                                    Button(onClick = {
                                    orderDetails.value!!.status = 2
                                        isEnabled=false
                                } , enabled = isEnabled ) { Text("Emulate Finishing Payment") }
                            }
                        }

                    }
                    Text("< Back", modifier = Modifier.clickable(onClick = {
                        (context as Activity).finish()
                    }))
                }
            }
        }
    }
}