package com.example.postsapp

import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.os.Message
import android.widget.Button
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.unit.dp
import androidx.lifecycle.LifecycleCoroutineScope
import com.google.gson.Gson
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody

class Login: ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
    setContent {
        LoginUI()
    }
    }
}

@Composable
fun LoginUI(){
    var isLoggedIn by remember { mutableStateOf(false  ) }
    var context = LocalContext.current
    var scope = rememberCoroutineScope ()
    var username by remember { mutableStateOf("") }
    var password by remember { mutableStateOf("") }

    Column(modifier = Modifier
        .fillMaxSize()
        .padding(16.dp) , verticalArrangement = Arrangement.Center , horizontalAlignment = Alignment.CenterHorizontally){
        OutlinedTextField(value =  username , modifier = Modifier.fillMaxWidth()  , label = {Text("Username")}, onValueChange = { username = it})
        Spacer(Modifier.height(8.dp))
        OutlinedTextField(value =  password , modifier = Modifier.fillMaxWidth() ,label = {Text("Password")} , onValueChange = { password = it}  , visualTransformation = PasswordVisualTransformation())
        Spacer(Modifier.height(8.dp))
        androidx.compose.material3.Button(onClick = {
         scope.launch {
             isLoggedIn = IsLoggedIn(username.trim(), password.trim())
             if (isLoggedIn) {
                 Toast.makeText(context, "Logged In Successfully", Toast.LENGTH_SHORT).show()
                 var intent = Intent(context, MainActivity::class.java)
                 context.startActivity(intent)
             } else {
                 Toast.makeText(context, "Invalid Credentials", Toast.LENGTH_SHORT).show()
             }
         }
        }){
            Text("Login")
        }

    }
}
suspend fun IsLoggedIn(
    username: String,
    password: String
): Boolean {

    return withContext(Dispatchers.IO) {

        try {

            val client = OkHttpClient()

            // LOGIN REQUEST
            var loginReq = LoginReq(username, password)

            var body = Gson()
                .toJson(loginReq)
                .toRequestBody("application/json".toMediaType())

            var req = Request.Builder()
                .post(body)
                .url("http://10.0.2.2:5294/login")
                .build()

            var response = client.newCall(req).execute()

            if (!response.isSuccessful) {
                return@withContext false
            }

            // NOTIFICATION REQUEST


            body = "New Logged In ${Build.MANUFACTURER} - ${Build.MODEL}"
                .toRequestBody("application/json".toMediaType())

            req = Request.Builder()
                .post(body)
                .url("http://10.0.2.2:5294/api/AndroidWindowInteraction/notification/$username")
                .build()

            response = client.newCall(req).execute()

            if (!response.isSuccessful) {
                return@withContext false
            }

            true

        } catch (e: Exception) {
            e.printStackTrace()
            false
        }
    }
}
data class LoginReq(
        val username : String,
        val password: String
        )