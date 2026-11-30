package com.example.myapplication

import android.content.Intent
import android.os.Build
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.annotation.RequiresApi
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.google.gson.Gson
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request
import java.util.Base64

class UserDetails: ComponentActivity() {
    @RequiresApi(Build.VERSION_CODES.O)
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        var id = intent.getIntExtra("id" , 0)
        setContent {
            UserDetailsUI(id)
        }
    }
}
@RequiresApi(Build.VERSION_CODES.O)
@Composable
fun UserDetailsUI(id: Int){
     var user = remember { mutableStateOf<UserData?>(null) }
var context = LocalContext.current
    LaunchedEffect(Unit) {
        withContext(Dispatchers.IO){
            var req = Request.Builder().url("https://dummyjson.com/users/$id").build()
            var response = OkHttpClient().newCall(req).execute()
            if(!response.isSuccessful){
                return@withContext
            }else{
                var json = response.body?.string()
                user.value = Gson().fromJson(json , UserData::class.java)
            }
        }
    }
    user.value?.let {
        Column(modifier = Modifier.fillMaxSize()) {
            Spacer(Modifier.height(12.dp))
            Spacer(Modifier.height(12.dp))
            Spacer(Modifier.height(12.dp))

            Text("Personal Details" , fontSize = 24.sp , fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(12.dp))
            Text("Name : ${it.firstName} ${it.maidenName} ${it.lastName}")
            Spacer(Modifier.height(12.dp))
            Text("Age : ${it.age}")
            Spacer(Modifier.height(12.dp))
            Text("Birthday : ${it.birthDate}")
            Spacer(Modifier.height(12.dp))
            Spacer(Modifier.height(12.dp))
            Text("Address" ,fontSize = 24.sp , fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(12.dp))
            Text("${it.address?.address}")
            Spacer(Modifier.height(12.dp))
            Text("State : ${it.address?.state}")
            Spacer(Modifier.height(12.dp))
            Text("Country : ${it.address?.country}")
            Spacer(Modifier.height(12.dp))
            Spacer(Modifier.height(12.dp))
            Text("Card Information",fontSize = 24.sp , fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(12.dp))
            var cardNo =it.bank?.cardNumber
           var masked = "*".repeat(cardNo?.length?.minus(4) ?: 0).plus(cardNo?.takeLast(4))

            Text("Card Number : $masked")

            Spacer(Modifier.height(12.dp))
            Text("Expiry Date : ${it.bank?.cardExpire}")
            Button(modifier = Modifier.padding(50.dp) , onClick = {
                var intent = Intent(context, PostsPage::class.java)
                intent.putExtra("id", it.id)
                context.startActivity(intent)

            }) {
                Text("Posts")
            }


        }
    }

}