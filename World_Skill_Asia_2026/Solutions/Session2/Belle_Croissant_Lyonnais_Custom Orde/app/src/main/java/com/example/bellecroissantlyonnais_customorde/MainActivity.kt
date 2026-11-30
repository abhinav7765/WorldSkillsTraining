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
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Clear
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.Checkbox
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TextField
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.DialogProperties
import androidx.core.content.edit
import androidx.lifecycle.lifecycleScope
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody

class MainActivity : ComponentActivity() {

    var client = OkHttpClient()
    var baseaddress = "http://10.0.2.2:5227/api/"

    var products: MutableState<MutableList<Product>?> = mutableStateOf(null)
    var categories: MutableState<List<String>> = mutableStateOf(emptyList())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        lifecycleScope.launch {

            val p = GetProducts()
            products.value = p
            val c = getCategories()
            categories.value = c
        }
        val pref = getSharedPreferences("user", MODE_PRIVATE)
        pref.edit(commit = true) { putString("id", "B3F7AF7E-6308-D83C-4D76-001D5FA8CDC6") }
        setContent {
            MainUI(products, categories)
        }
    }

    suspend fun GetProducts(): MutableList<Product>? {
        return withContext(Dispatchers.IO) {
            try {


                val request = Request.Builder().get().url(baseaddress + "Products").build()

                val response = client.newCall(request).execute()

                if (!response.isSuccessful) throw Exception(response.message)


                val json = response.body.string()
                val type = object : TypeToken<MutableList<Product>>() {}.type
                Gson().fromJson<MutableList<Product>>(json, type)

            } catch (ex: Exception) {
                Log.e("throw", ex.toString())
                return@withContext null
            }
        }
    }

    suspend fun getCategories(): List<String> {
        return withContext(Dispatchers.IO) {
            var request = Request.Builder().url(baseaddress + "Products/categories").build()
            var response = client.newCall(request).execute()
            if (!response.isSuccessful) throw Exception(response.message)
            val json = response.body.string()
            val type = object : TypeToken<List<String>>() {}.type
            Gson().fromJson(json, type)
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun MainUI(products: MutableState<MutableList<Product>?>, cats: MutableState<List<String>>) {


    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    var i by remember { mutableIntStateOf(0) }
    LaunchedEffect(i) {

    }
    val cat = mutableListOf<String>()
    cat.addAll(cats.value)
    cat.add(0, "All")
    var query by remember { mutableStateOf("") }
    val selectedCats = remember { mutableStateListOf<String>("All") }
    var isOnlyfav by remember { mutableStateOf(false) }
    val list = products.value?.filter {
        (selectedCats.isEmpty() || selectedCats.contains("All") || selectedCats.contains(it.category)) && (it.productName.contains(
            query,
            ignoreCase = true
        )) && (!isOnlyfav || it.isFav)
    } ?: emptyList()
    var showDialog by remember { mutableStateOf(false) }

    fun bitmap(filename: String): Bitmap? {
        return try {
            val inputStream = context.assets.open(filename)
            BitmapFactory.decodeStream(inputStream)
        } catch (e: Exception) {
            null
        }
    }
    Column(
        Modifier
            .fillMaxSize()
            .padding(16.dp)
    ) {
        if (cat.isEmpty()) {
            Text("Loading...")
        } else {
            Row(
                Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Button(onClick = { showDialog = true }) {
                    Text("Choose Categories")
                }
                if (showDialog) {
                    AlertDialog(
                        onDismissRequest = { showDialog = false },
                        modifier = Modifier,
                        properties = DialogProperties(),
                        confirmButton = {
                            TextButton(onClick = {
                                showDialog = false
                            }) { Text("OK") }
                        },
                        title = { Text("Choose Categories") },
                        text = {
                            LazyColumn {
                                items(cat) { item ->
                                    Row(
                                        horizontalArrangement = Arrangement.SpaceBetween,
                                        verticalAlignment = Alignment.CenterVertically
                                    ) {
                                        Checkbox(
                                            checked = selectedCats.contains(item),
                                            onCheckedChange = {
                                                if (selectedCats.contains(item)) selectedCats.remove(
                                                    item
                                                )
                                                else selectedCats.add(item)
                                            })
                                        Text(item)

                                    }
                                }
                            }
                        })
                }
                Spacer(modifier = Modifier.width(8.dp))
                TextField(
                    value = query,
                    onValueChange = { query = it },
                    placeholder = { Text("Search") },
                    modifier = Modifier.weight(1f)
                )
                Icon(Icons.Default.Clear, null, Modifier.clickable(onClick = { query = "" }))

            }
            Row(
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
                modifier = Modifier.fillMaxWidth()
            ) {
                Row(verticalAlignment = Alignment.CenterVertically , modifier = Modifier.weight(1f)) {
                    Checkbox(checked = isOnlyfav, onCheckedChange = {
                        isOnlyfav = it
                    } )
                    Text("Show Favorites only")
                }
                Button(onClick = {
                    var intent = Intent(context, OrderHistory::class.java)
                    context.startActivity(intent)
                }, modifier = Modifier.weight(1f)) { Text("Order History") }
                Button(onClick = {
                    var intent = Intent(context, ShoppingCartDetails::class.java)
                    context.startActivity(intent)
                }, modifier = Modifier.weight(1f)) { Text("View Cart 🛒") }
            }
            LazyColumn {
                items(list) { item ->
                    Card(
                        Modifier
                            .fillMaxWidth()
                            .padding(8.dp)
                    ) {
                        Row(
                            Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            val bmp = remember(item.productName) {
                                bitmap("${item.productName}.png")
                            }
                            bmp?.let {
                                Image(
                                    bitmap = it.asImageBitmap(),
                                    modifier = Modifier
                                        .width(80.dp)
                                        .height(80.dp)
                                        .padding(8.dp),
                                    contentDescription = null
                                )
                            }
                            Column(modifier = Modifier.weight(1f)) {
                                Text(
                                    item.productName, fontSize = 18.sp, fontWeight = FontWeight.Bold
                                )
                                Spacer(Modifier.height(12.dp))
                                Text($"Price : ${item.price}", fontSize = 12.sp)

                            }
                            Row(Modifier.padding(8.dp)) {
                                Text(
                                    "Details",
                                    color = Color.Blue,
                                    textDecoration = TextDecoration.Underline,
                                    modifier = Modifier.clickable(onClick = {
                                        var intent = Intent(context, ProductDetails::class.java)
                                        intent.putExtra("id", item.productId)
                                        context.startActivity(intent)
                                    })
                                )
                                Spacer(modifier = Modifier.width(8.dp))
                                Icon(
                                    if (item.isFav) Icons.Default.Favorite else Icons.Default.FavoriteBorder,
                                    null,
                                    modifier = Modifier.clickable(onClick = {
                                        scope.launch {
                                            withContext(Dispatchers.IO) {

                                                var request =
                                                    Request.Builder().put(RequestBody.EMPTY)
                                                        .url($"http://10.0.2.2:5227/api/Products/fav/${item.productId}")
                                                        .build()
                                                var response =
                                                    OkHttpClient().newCall(request).execute()
                                                if (!response.isSuccessful) {
                                                    Toast.makeText(
                                                        context, "Failed to Fav", Toast.LENGTH_SHORT
                                                    ).show()
                                                    return@withContext
                                                } else {
                                                    item.isFav = !item.isFav
                                                    i++
                                                }
                                            }
                                        }
                                    })
                                )
                            }

                        }
                    }
                }
            }
        }
    }
}