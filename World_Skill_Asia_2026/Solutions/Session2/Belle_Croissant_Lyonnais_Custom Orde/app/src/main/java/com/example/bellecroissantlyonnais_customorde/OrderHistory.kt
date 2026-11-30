package com.example.bellecroissantlyonnais_customorde

import android.content.Intent
import android.os.Bundle
import android.util.Log
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Card
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.mutableStateOf
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.lifecycleScope
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request

class OrderHistory: ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        var userId = "B3F7AF7E-6308-D83C-4D76-001D5FA8CDC6"
        var orderHistory = mutableStateOf<List<OrderHistoryData>>(emptyList())
        setContent {
            OrderHistoryUI(orderHistory)
        }
        lifecycleScope.launch {

            try {
                orderHistory.value = withContext(Dispatchers.IO) {

                    val request = Request.Builder()
                        .url("http://10.0.2.2:5227/api/ShoppingCarts/orderHistory/$userId").build()
                    val response = OkHttpClient().newCall(request).execute()
                    if (!response.isSuccessful) throw Throwable(response.message)
                    val json = response.body.string()
                    val type = object : TypeToken<List<OrderHistoryData>>() {}.type
                    val a = Gson().fromJson<List<OrderHistoryData>>(json, type)
                    Log.i("Datu" , a.toString())
                    a
                }

            } catch (ex: Exception) {
                Toast.makeText(
                    this@OrderHistory,
                    "Failed to Fetch Product : $ex",
                    Toast.LENGTH_SHORT
                )
                    .show()
            }
        }
    }
}
@Composable
fun OrderHistoryUI(orderHistory: MutableState<List<OrderHistoryData>>){
    var context = LocalContext.current
    Column(modifier = Modifier.fillMaxSize().padding(8.dp)) {
    Spacer(Modifier.height(15.dp))
    Text("Order History", fontSize = 28.sp , fontWeight = FontWeight.ExtraBold)
    Spacer(Modifier.height(15.dp))

    LazyColumn(modifier = Modifier.padding(5.dp) ) {
        items(items = orderHistory.value) { item ->
            Card(modifier = Modifier.padding(4.dp).fillMaxWidth().clickable(onClick = {
                var intent = Intent(context , OrderDetails::class.java)
                intent.putExtra("orderId", item.orderId)
                context.startActivity(intent)
            })) {
                Column(modifier = Modifier.padding(8.dp).fillMaxWidth()) {
                    Spacer(Modifier.height(4.dp))
                Row(horizontalArrangement = Arrangement.SpaceBetween , modifier = Modifier.fillMaxWidth()) {
                    Text(item.orderNumber)
                    Text(item.getStatusText(item.status))
                }
                    Spacer(Modifier.height(4.dp))
                Text("Item Count : ${item.itemCount}")
                    Spacer(Modifier.height(4.dp))
                Text("Payment Method : ${item.paymentMethod}")
                    Spacer(Modifier.height(4.dp))
                Row(horizontalArrangement = Arrangement.SpaceBetween , modifier = Modifier.fillMaxWidth()) {
                    Text("Date : ${item.orderDate}", fontSize = 16.sp,
                        fontWeight = FontWeight.Bold)
                    Text(
                        "Total Amount : ${item.totalAmount}",
                        fontSize = 16.sp,
                        fontWeight = FontWeight.Bold
                    )
                }
                    Spacer(Modifier.height(4.dp))
            }
            }
        }
    }
    }
}