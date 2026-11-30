package com.example.socialdirectory

import android.annotation.SuppressLint
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Bundle
import android.util.Log
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.Image
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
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
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateMapOf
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
import java.net.URL

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        var users: MutableState<UsersData?> = mutableStateOf(null)
        lifecycleScope.launch {
            var req = Request.Builder().url("https://dummyjson.com/users").build()
            withContext(Dispatchers.IO) {
                var response = OkHttpClient().newCall(req).execute()
                if (!response.isSuccessful) {
                    null
                } else {
                    var json = response.body?.string()
                    users.value = (Gson().fromJson<UsersData>(json, UsersData::class.java))
                }

            }

        }
        setContent {
            MainUI(users)
        }
    }
}


@SuppressLint("CoroutineCreationDuringComposition")
@Composable
fun MainUI(users: MutableState<UsersData?>) {
    var context = LocalContext.current
    var scope = rememberCoroutineScope()
    var images = remember { mutableStateMapOf<String , Bitmap?>() }

      suspend  fun loadImage(url: String) : Bitmap ? {
        var bmp : Bitmap? = null
       return try{

            withContext(Dispatchers.IO) {
                var req = Request.Builder().url(url).build()
                var response = OkHttpClient().newCall(req).execute()
                if(!response.isSuccessful){
                    null
                }else{
                    BitmapFactory.decodeStream(response.body?.byteStream())
                }
            }
        }catch (ex: Exception){
            return null


    }
      }
    if (users.value == null) {
        Column(
            modifier = Modifier.fillMaxSize(),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            CircularProgressIndicator()
        }
    } else {
        var userChunk = users.value!!.users.chunked(3)



        Column(modifier = Modifier.fillMaxSize().padding(3.dp)) {
            Spacer(Modifier.height(16.dp))
            Text("Users", fontSize = 24.sp, fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(16.dp))
            LazyColumn(modifier = Modifier.fillMaxWidth()) {
                items(userChunk) { rowUsers ->
                    Row(
                        modifier = Modifier
                            .padding(2.dp)
                            .fillMaxWidth()
                    ) {
                        for (user in rowUsers) {
                            Card(
                                modifier = Modifier
                                    .padding(2.dp)
                                    .weight(1f).height(100.dp).clickable(onClick = {
var intent = Intent(context , UserDetails::class.java)
                                        intent.putExtra("id", user.id)
                                        context.startActivity(intent)

                                    })
                            ) {
                                Box(Modifier.fillMaxSize()  , contentAlignment = Alignment.Center) {
                                    Column(modifier = Modifier.fillMaxWidth()) {
                                        if(!images.containsKey(user.image)) {


                                            scope.launch {
                                                images[user.image] = withContext(Dispatchers.IO) {
                                                    loadImage(user.image)
                                                }
                                            }
                                        }
                                     images[user.image]?.let {
                                         Image(it.asImageBitmap(), null)
                                     }
                                        Text(
                                            "${user.firstName} ${user.maidenName.ifEmpty { "" }} ${user.lastName}",
                                            modifier = Modifier.weight(1f).padding(3.dp)
                                        )
                                        Text(user.email, modifier = Modifier.weight(1f).padding(3.dp))
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}