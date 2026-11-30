package com.example.myapplication

import android.annotation.SuppressLint
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Bundle
import android.util.Log
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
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
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material3.Card
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.painter.BitmapPainter
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.core.content.edit
import com.example.myapplication.ui.theme.MyApplicationTheme
import com.google.gson.Gson
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.HttpUrl.Companion.toHttpUrl
import okhttp3.OkHttpClient
import okhttp3.Request
import java.net.URL

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            MyApplicationTheme {
                Scaffold(modifier = Modifier.fillMaxSize()) { innerPadding ->
                    MainUi(

                        modifier = Modifier.padding(innerPadding)
                    )
                }
            }
        }
    }
}

@SuppressLint("CoroutineCreationDuringComposition")
@Composable
fun MainUi(modifier: Modifier = Modifier) {

    var users = remember { mutableStateListOf<UserData>() }
    var scope = rememberCoroutineScope()
    var context = LocalContext.current
    var f =
        context.getSharedPreferences("Favs", Context.MODE_PRIVATE).getString("ids", "")?.split(",")
    var favs = remember { mutableStateListOf<String>() }
    f?.forEach { favs.add(it) }
    LaunchedEffect(Unit) {
        scope.launch {
            withContext(Dispatchers.IO) {
                var req = Request.Builder().url("https://dummyjson.com/users").build()
                var result = OkHttpClient().newCall(req).execute()
                if (!result.isSuccessful) {
                    null
                }
                var json = result.body?.string()
                users.addAll(Gson().fromJson<UsersData>(json, UsersData::class.java).users)

            }

        }

    }
    if (users.isEmpty()) {
        Column(
            modifier = Modifier.fillMaxSize(),
            verticalArrangement = Arrangement.SpaceBetween,
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            CircularProgressIndicator()
        }
    } else {
        var userschunked = users.chunked(3)
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(3.dp)
        ) {
            Spacer(Modifier.height(32.dp))
            Text("Users : ", fontSize = 24.sp, fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(24.dp))
            LazyColumn(modifier.fillMaxWidth()) {
                items(userschunked) { item ->
                    Row(
                        modifier
                            .fillMaxWidth()
                            .padding(3.dp)
                    ) {
                        item.forEach { u ->
                            Card(
                                modifier = Modifier
                                    .weight(1f)
                                    .height(250.dp)
                                    .padding(3.dp)
                                    .clickable(onClick = {
                                        var intent = Intent(context, UserDetails::class.java)
                                        intent.putExtra("id", u.id)
                                        context.startActivity(intent)
                                    })
                            ) {
                                Column(
                                    horizontalAlignment = Alignment.CenterHorizontally,
                                    verticalArrangement = Arrangement.SpaceEvenly
                                    , modifier = Modifier.fillMaxSize()
                                ) {
                                    var bmp by remember { mutableStateOf<Bitmap?>(null) }
                                    LaunchedEffect(u.image) {

                                        try {

                                            bmp = withContext(Dispatchers.IO) {
                                                BitmapFactory.decodeStream(
                                                    URL(u.image).openStream()
                                                )
                                            }

                                        } catch (e: Exception) {

                                            Log.e("IMG", e.toString())

                                        }
                                    }
                                    var isFav = favs.contains(u.id.toString()) ?: false
                                    Spacer(Modifier.height(4.dp))
//
                                     Image( bmp?.asImageBitmap()?.let { BitmapPainter(it) }
                                         ?: painterResource(R.drawable.ic_launcher_background), null)
                                    Spacer(Modifier.height(4.dp))
                                    Text("${u.firstName} ${u.maidenName} ${u.lastName}")
                                    Text(u.email)
                                    Spacer(Modifier.height(4.dp))
                                    Icon(
                                        if (isFav) Icons.Default.Favorite else Icons.Default.FavoriteBorder,
                                        null,
                                        modifier = Modifier.clickable(onClick = {

                                            if (isFav) {
                                                favs.remove(u.id.toString())

                                            } else {
                                                favs.add(u.id.toString())
                                            }
                                            context.getSharedPreferences(
                                                "Favs",
                                                Context.MODE_PRIVATE
                                            ).edit(commit = true) {
                                                putString("ids", favs.joinToString(","))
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

}

