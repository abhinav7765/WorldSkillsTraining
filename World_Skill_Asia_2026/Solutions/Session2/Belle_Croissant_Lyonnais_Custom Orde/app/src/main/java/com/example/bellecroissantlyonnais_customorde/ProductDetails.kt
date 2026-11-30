package com.example.bellecroissantlyonnais_customorde

import android.app.Activity
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Bundle
import android.util.Log
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.ShoppingCart
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.ExposedDropdownMenuBox
import androidx.compose.material3.ExposedDropdownMenuDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.ProgressIndicatorDefaults
import androidx.compose.material3.RadioButton
import androidx.compose.material3.Text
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
import androidx.compose.ui.graphics.RectangleShape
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

class ProductDetails : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val id = intent.getStringExtra("id")
        val productDetails = mutableStateOf<ProductDetailsData?>(null)
        val product: MutableState<Product?> = mutableStateOf(null)
        val customisation = mutableStateOf<List<OrderCustomisation>>(emptyList())
        var userId = "B3F7AF7E-6308-D83C-4D76-001D5FA8CDC6"
        var itemCountOnCart: MutableState<Int> = mutableIntStateOf(0)
        lifecycleScope.launch {
            try {
            productDetails.value = withContext(Dispatchers.IO) {

                    val request = Request.Builder()
                        .url("http://10.0.2.2:5227/api/products/$id/$userId").build()
                    val response = OkHttpClient().newCall(request).execute()
                    if (!response.isSuccessful) throw Throwable(response.message)
                    var json = response.body.string()
                    Gson().fromJson(json, ProductDetailsData::class.java)

                }
                customisation.value = withContext(Dispatchers.IO) {
                    val request = Request.Builder()
                        .url("http://10.0.2.2:5227/api/OrderCustomisations").build()
                    val response = OkHttpClient().newCall(request).execute()
                    if (!response.isSuccessful) throw Throwable(response.message)
                    var json = response.body.string()
                    var type = object : TypeToken<List<OrderCustomisation>>() {}.type
                    Gson().fromJson(json, type)
                }
                itemCountOnCart.value = withContext(Dispatchers.IO) {
                    val request = Request.Builder()
                        .url("http://10.0.2.2:5227/count/$userId").build()
                    val response = OkHttpClient().newCall(request).execute()
                    if (!response.isSuccessful) throw Throwable(response.message)
                    response.body.string().toInt()

                }
            } catch (ex: Exception) {
                Toast.makeText(
                    this@ProductDetails,
                    "Failed to Fetch Product : $ex",
                    Toast.LENGTH_SHORT
                )
                    .show()
            }
        }
        setContent {
            ProductDetailsUI(productDetails , customisation, itemCountOnCart )
        }
    }
}

@OptIn(ExperimentalLayoutApi::class, ExperimentalMaterial3Api::class)
@Composable
fun ProductDetailsUI(
    productDetails: MutableState<ProductDetailsData?>,
    customisation: MutableState<List<OrderCustomisation>>,
    itemCountOnCart: MutableState<Int>,
) {
    if(productDetails.value == null){

            Column(
                modifier = Modifier.fillMaxSize(),
                verticalArrangement = Arrangement.Center,
                horizontalAlignment = Alignment.CenterHorizontally
            ) {
                CircularProgressIndicator(color = ProgressIndicatorDefaults.circularColor)
            }

} else {
        var selectedCustomisations = remember { mutableStateListOf<OrderCustomisation>() }
        val p: Product = productDetails.value!!.product
        var selectedCustomisation by remember { mutableStateOf<OrderCustomisation?>(null) }

        var productCustomisation = remember { mutableStateListOf<CartCustomisation>() }
        LaunchedEffect(Unit) {
            if (productDetails.value!!.cartCustomisations?.isNotEmpty() ?: false) {
                productDetails.value!!.cartCustomisations?.forEach {
                    productCustomisation += it
                    customisation.value.find { i -> i.orderCustomisationId == it.customisationId }
                        ?.let { element ->
                            selectedCustomisations += element

                        }
                }

            }
        }
    val context = LocalContext.current
      var selectedType by remember { mutableStateOf("") }
    var quantity by remember { mutableIntStateOf(1) }
    var expandDropdown by remember { mutableStateOf(false) }

    val scope = rememberCoroutineScope()
    fun bitmap(filename: String): Bitmap? {
        return try {
            val inStream = context.assets.open(filename)
            BitmapFactory.decodeStream(inStream)
        } catch (ex: Exception) {
            Log.e("err", ex.toString())
            null

        }
    }


        val c: List<OrderCustomisation> =
            customisation.value.filter { it.applicableCategories.contains(p.category) }

        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(8.dp),
        ) {

            Spacer(Modifier.height(16.dp))
            Box(
                modifier = Modifier
                    .border(
                        width = 3.dp,
                        shape = RectangleShape,
                        color = Color.Black
                    )
                    .fillMaxWidth()
                    .padding(4.dp)
            ) {
                Column {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(16.dp)
                    ) {
                        val bmp = bitmap("${p.productName}.png")
                        bmp?.let {
                            Image(
                                bitmap = it.asImageBitmap(),
                                null,
                                contentScale = ContentScale.FillWidth,
                                modifier = Modifier.weight(1f)
                            )
                        }
                        Spacer(Modifier.width(8.dp))
                        Column(modifier = Modifier.weight(2f)) {
                            Text(p.productName, fontSize = 24.sp, fontWeight = FontWeight.ExtraBold)
                            Text("Price : ${p.price}")

                        }
                    }
                    Text("Description : ${p.description.ifEmpty { "No Description Available." }}")
                    Text("Category : ${p.category}")
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(16.dp)
                    ) {
                        Text("Ingredients: ")
                        var ingredients = p.ingredients.split(",")
                        Column() {
                            ingredients.forEach { Text("🛞 $it") }
                        }
                    }
                }
            }
            Column(
                verticalArrangement = Arrangement.SpaceBetween,
                modifier = Modifier.fillMaxSize()
            ) {
                val types = c.map { it.customizationType }.distinct()
                Column {
                    Spacer(Modifier.height(12.dp))
                    Text(" Customisation Type :")

                    types.chunked(3).forEach { rowItems ->
                        Row() {
                            rowItems.forEach { type ->
                                Row(
                                    horizontalArrangement = Arrangement.SpaceBetween,
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    RadioButton(selected = selectedType == type, onClick = {
                                        selectedType = type
                                        selectedCustomisations.clear()
                                        selectedCustomisation = null
                                        val x = c.filter { it.customizationType == selectedType }
                                        selectedCustomisations.addAll(x)

                                    })
                                    Text(type)
                                }
                            }
                        }
                    }
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.SpaceBetween
                    ) {
                        Text("Customisation : ", modifier = Modifier.weight(2f))
                        ExposedDropdownMenuBox(
                            modifier = Modifier.weight(2f),
                            expanded = expandDropdown,
                            onExpandedChange = { expandDropdown = !expandDropdown }) {
                            OutlinedTextField(
                                readOnly = true,
                                value = selectedCustomisation?.customizationOption ?: "Select Type",
                                trailingIcon = { ExposedDropdownMenuDefaults.TrailingIcon(expanded = expandDropdown) },
                                onValueChange = { },
                                modifier = Modifier.menuAnchor()
                            )
                            ExposedDropdownMenu(
                                expanded = expandDropdown,
                                onDismissRequest = { expandDropdown = false }) {
                                selectedCustomisations.forEach {
                                    DropdownMenuItem(
                                        text = { Text(it.customizationOption) }, onClick = {
                                            expandDropdown = false
                                            selectedCustomisation = it

                                        }
                                    )
                                }
                            }
                        }
                        if (selectedCustomisation != null && selectedCustomisation!!.maxQuantity != 0) {
                            TextField(
                                value = quantity.toString(),
                                onValueChange = { e: String ->
                                    try {

                                        quantity = e.toInt()
                                    } catch (ex: Exception) {
                                        quantity = 1
                                    }
                                },
                                keyboardOptions = KeyboardOptions(
                                    keyboardType = KeyboardType.Number
                                ),
                                modifier = Modifier.weight(1f)
                            )
                        }
                        Icon(
                            Icons.Default.Add, null, modifier = Modifier
                                .weight(1f)
                                .clickable(
                                    onClick = {
                                        if (selectedCustomisation != null) {
                                            if (productCustomisation.find { it.customisationId == selectedCustomisation!!.orderCustomisationId } != null) {
                                                Toast.makeText(
                                                    context,
                                                    "Already Added this item",
                                                    Toast.LENGTH_SHORT
                                                ).show()
                                                return@clickable
                                            }
                                            if (selectedCustomisation?.prerequisiteOption?.isNotEmpty()
                                                    ?: false
                                            ) {
                                                var x = selectedCustomisations.find {
                                                    it.customizationType.contains(
                                                        selectedCustomisation!!.customizationType
                                                    )
                                                }
                                                if (x == null) {
                                                    Toast.makeText(
                                                        context,
                                                        "Need to add ${selectedCustomisation!!.prerequisiteOption} first",
                                                        Toast.LENGTH_SHORT
                                                    ).show()
                                                    return@clickable
                                                }
                                            }
                                            if (selectedCustomisation!!.maxQuantity != 0 && quantity > selectedCustomisation!!.maxQuantity) {
                                                Toast.makeText(
                                                    context,
                                                    "Count Greater than Maximum Allowed",
                                                    Toast.LENGTH_SHORT
                                                ).show()
                                                return@clickable

                                            }

                                            var e = CartCustomisation(
                                                 null,
                                                null,
                                                selectedCustomisation!!.orderCustomisationId,
                                                price = selectedCustomisation!!.additionalCost * quantity,
                                                customisation = null,
                                                quantity = 1
                                            )

                                            productCustomisation.add(e)
                                            quantity = 1;
                                            selectedCustomisation = null
                                        }
                                    }
                                ))
                    }


                    Row(
                        horizontalArrangement = Arrangement.SpaceBetween, modifier = Modifier
                            .fillMaxWidth()
                            .border(1.dp, Color.Black)
                            .padding(3.dp)
                    ) {
                        Text("Type")
                        Text("Item")
                        Text("Count")
                        Text("Price")

                    }
                    LazyColumn() {
                        items(items = productCustomisation) { item ->
                            Row(
                                horizontalArrangement = Arrangement.SpaceBetween,
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .border(1.dp, Color.Black)
                                    .padding(3.dp)
                            ) {
                                var a =
                                    customisation.value.find { it.orderCustomisationId == item.customisationId }
                                if (a != null) {
                                    Text(a.customizationType)
                                    Text(a.customizationOption)
                                    Text(item.quantity.toString())
                                    Text(item.price.toString())
                                }
                            }
                        }

                    }
                }

                Column() {
                    var fprice : Double = p.price.plus(productCustomisation.sumOf { it.price })
                    Row(
                        horizontalArrangement = Arrangement.SpaceBetween,
                        modifier = Modifier.fillMaxWidth()
                    ) {

                        Text("Final Price : $fprice")
                        Row() {
                            Icon(Icons.Default.ShoppingCart, null)
                            Text(
                                "Add to Cart",
                                fontSize = 16.sp,
                                modifier = Modifier.clickable(onClick = {
                                    scope
                                    scope.launch {
                                        try {
                                            val productId = p.productId
                                            val response = withContext(Dispatchers.IO) {
                                                val shoppingCart = ShoppingCart(
                                                    null, "B3F7AF7E-6308-D83C-4D76-001D5FA8CDC6",
                                                    productId,
                                                    1, fprice,
                                                    cartCustomisations = null,
                                                    product = null
                                                )

                                                val cart = AddCartReq(shoppingCart, productCustomisation)
                                                val json = Gson().toJson(cart)

                                                Log.i("AddToCart", json)

                                                val requestBody = json.toRequestBody("application/json".toMediaType())

                                                val request = Request.Builder()
                                                    .url("http://10.0.2.2:5227/api/ShoppingCarts/addToCart")
                                                    .post(requestBody)
                                                    .build()

                                                OkHttpClient().newCall(request).execute()

                                            }

                                            if (!response.isSuccessful) throw Exception(response.message)

                                            Toast.makeText(context, "Item Added to cart", Toast.LENGTH_SHORT).show()
                                            var intent = Intent(context , ShoppingCartDetails::class.java)
                                            context.startActivity(intent)

                                        } catch (ex: Exception) {
                                            Log.e("AddToCart", "Error", ex)
                                            Toast.makeText(
                                                context,
                                                "Something went wrong. Please try again.",
                                                Toast.LENGTH_SHORT
                                            ).show()
                                        }
                                    }
                                })
                            )
                        }
                    }
                    Spacer(Modifier.height(8.dp))
                    Row(
                        horizontalArrangement = Arrangement.SpaceBetween,
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Text("Items on Cart ${itemCountOnCart.value}", fontSize = 16.sp)
                        Text("⬅ Back", fontSize = 16.sp, modifier = Modifier.clickable(onClick = {
                            (context as? Activity)?.finish()
                        }))
                    }
                    Spacer(Modifier.height(16.dp))
                }
            }
        }
    }
}