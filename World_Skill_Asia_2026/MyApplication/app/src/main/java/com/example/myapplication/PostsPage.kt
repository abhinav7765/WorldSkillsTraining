package com.example.myapplication

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.google.gson.Gson
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request

class PostsPage : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val id = intent.getIntExtra("id", 0)
        setContent {
            PostsUI(id)
        }
    }
}

@Composable
fun PostsUI(id: Int) {
    var posts = remember { mutableStateOf<Posts?>(null) }
    LaunchedEffect(Unit) {
        withContext(Dispatchers.IO) {
            var req = Request.Builder().url("https://dummyjson.com/users/$id/posts").build()
            var response = OkHttpClient().newCall(req).execute()
            if (!response.isSuccessful) {
                return@withContext
            } else {
                var json = response.body?.string()
                posts.value = Gson().fromJson(json, Posts::class.java)
            }
        }
    }
    posts.value?.let {
        Column(modifier = Modifier.fillMaxSize() , verticalArrangement = Arrangement.SpaceBetween) {
            Column(modifier = Modifier.fillMaxWidth()) {
                Spacer(Modifier.height(12.dp))
                Spacer(Modifier.height(12.dp))
                Text("Post" ,fontSize = 24.sp , fontWeight = FontWeight.Bold)
                Spacer(Modifier.height(12.dp))
                LazyColumn() {
                    items(it.posts) { item ->
                        Box(
                            modifier = Modifier.padding(8.dp)
                                .border(
                                    2.dp,
                                    androidx.compose.ui.graphics.Color.Black
                                )
                                .padding(8.dp)
                        ) {

Column() {
    Spacer(Modifier.height(12.dp))
    Text("Title :${item.title}")
    Spacer(Modifier.height(12.dp))
    Text("Description :\n${item.body}")
    Spacer(Modifier.height(12.dp))
}
                        }
                    }
                }
            }
            Text("Number of Posts : ${posts.value!!.total}")
        }
    }
}