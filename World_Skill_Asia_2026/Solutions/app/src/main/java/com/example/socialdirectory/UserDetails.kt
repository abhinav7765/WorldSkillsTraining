package com.example.socialdirectory

import android.content.Intent
import android.os.Build
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.annotation.RequiresApi
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.material3.Button
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.mutableStateOf
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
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
import java.time.LocalDate
import java.time.format.DateTimeFormatter

class UserDetails: ComponentActivity() {
    @RequiresApi(Build.VERSION_CODES.O)
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
var user = mutableStateOf<UserDetailsData?>(null)
        var id = intent.getIntExtra("id", 0)
        lifecycleScope.launch {
            var req = Request.Builder().url("https://dummyjson.com/users/$id").build()
            withContext(Dispatchers.IO) {
                var response = OkHttpClient().newCall(req).execute()
                if (!response.isSuccessful) {
                    null
                } else {
                    var json = response.body?.string()
                    user.value = (Gson().fromJson<UserDetailsData>(json, UserDetailsData::class.java))
                }

            }

        }
        setContent {
            UserDetailsUI(user)
        }
    }

}
@RequiresApi(Build.VERSION_CODES.O)
@Composable
fun UserDetailsUI(user : MutableState<UserDetailsData?>){

var context = LocalContext.current
    if (user.value == null) {
        Column(
            modifier = Modifier.fillMaxSize(),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            CircularProgressIndicator()
        }
    } else {
        var u : UserDetailsData = user.value!!
        Column(modifier = Modifier.fillMaxSize()) {
            Spacer(Modifier.height(24.dp))
            Text("Personal Details", fontSize = 24.sp , fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(8.dp))
            Text("Name  :${user.value!!.firstName} ${u.maidenName.ifEmpty { "" }} ${u.lastName}")

            Spacer(Modifier.height(8.dp))
            Text("Age : ${u.age}")
            Spacer(Modifier.height(8.dp))
//            var birthday = LocalDate.parse( u.birthDate)
            Text("Birthday : ${u.birthDate}")
            Spacer(Modifier.height(24.dp))
            Text("Address", fontSize = 24.sp , fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(8.dp))
            Text(u.address.address)
            Spacer(Modifier.height(8.dp))
            Text("City : ${u.address.city} , State : ${u.address.state}")
            Spacer(Modifier.height(8.dp))
            Text("Pincode : ${u.address.postalCode}")
            Spacer(Modifier.height(24.dp))

            Text("Card Details", fontSize = 24.sp , fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(8.dp))
            var maskedcard = ""
            for( i in 0 until  u.bank.cardNumber.length ){
                if(i > u.bank.cardNumber.length-5 ) maskedcard+=u.bank.cardNumber[i]
                else maskedcard+="*"

            }

            Text("Card Number :  $maskedcard")
            Spacer(Modifier.height(24.dp))

            Text("Expiry : ${u.bank.cardExpire}")
            Spacer(Modifier.height(24.dp))
            Button(onClick = {

                var intent = Intent(context , Posts::class.java)
                intent.putExtra("id", u.id)
                context.startActivity(intent)
            }) {
                Text("Posts")
            }
        }
    }
}