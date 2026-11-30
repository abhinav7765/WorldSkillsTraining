package com.example.socialdirectory

import android.os.Bundle
import android.util.Log
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.mutableStateOf
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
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

class Posts: ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        var posts: MutableState<PostsData?> = mutableStateOf(null)
        var id = intent.getIntExtra("id", 0)
        lifecycleScope.launch {
            var req = Request.Builder().url("https://dummyjson.com/users/$id/posts").build()
            withContext(Dispatchers.IO) {
                var response = OkHttpClient().newCall(req).execute()
                if (!response.isSuccessful) {
                    null
                } else {
                    var json = response.body?.string()
                    Log.i("Posts" , json.toString())
                    posts.value = (Gson().fromJson<PostsData>(json, PostsData::class.java))
                }

            }
        }
        setContent { PostsUi(posts) }
    }
}
@Composable
fun PostsUi(posts : MutableState<PostsData?>){

    if (posts.value == null) {
        Column(
            modifier = Modifier.fillMaxSize(),
            verticalArrangement = Arrangement.Center,
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            CircularProgressIndicator()
        }
    } else {
        var p = posts.value!!
        Column(
            modifier = Modifier.fillMaxSize(),
            verticalArrangement = Arrangement.SpaceBetween
        ) {
            Spacer(Modifier.height(24.dp))
           Text("Posts", fontSize = 24.sp , fontWeight = FontWeight.Bold)
            Spacer(Modifier.height(24.dp))
            LazyColumn(){
                items(p.posts){
                    item->
                    Text("Title : ${item.title}")
                     Text("Description : ${item.body}")
                }
            }
            Text("Count of Posts ${p.total}")
    }
    }
}