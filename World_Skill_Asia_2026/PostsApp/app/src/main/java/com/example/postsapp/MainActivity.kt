package com.example.postsapp

import android.R
import android.annotation.SuppressLint
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Bundle
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBar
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
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.postsapp.ui.theme.PostsAppTheme
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.HttpUrl.Companion.toHttpUrl
import okhttp3.OkHttpClient
import okhttp3.Request
import java.nio.file.WatchEvent

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            PostsAppTheme {
                MainScreen()
                }
            }
        }
    }

@Preview(showBackground = true)
@SuppressLint("CoroutineCreationDuringComposition")
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun MainScreen(){
    var context = LocalContext.current
    var posts = remember{ mutableStateListOf<Post>()}
    var scope = rememberCoroutineScope  ()
    LaunchedEffect(Unit) {
        while(posts.isEmpty()) {
            try {
                withContext(Dispatchers.IO) {
                    var req = Request.Builder().url("https://dummyjson.com/posts").build()
                    var response = OkHttpClient().newCall(req).execute()
                    if (!response.isSuccessful) throw (Exception(response.message))
                    var json = response.body?.string()
                    var type = object : TypeToken<Posts>() {}.type
                    posts.addAll(Gson().fromJson<Posts>(json, type).posts)
                }
            } catch (ex: Exception) {
                Toast.makeText(context, ex.message, Toast.LENGTH_SHORT).show()
                null
            }
        }
    }
    Scaffold(topBar = {
        TopAppBar(title = {
            Text("Posts")
        })
      }) {paddingValues ->

        when{
            posts.isEmpty() -> Box(modifier = Modifier.padding(paddingValues).fillMaxSize() , contentAlignment = Alignment.Center ){
                CircularProgressIndicator()
            }
        else ->

            Column(modifier = Modifier.fillMaxSize().padding(paddingValues)) {
                Button(onClick = {
                    var intent = Intent(context, Login::class.java)
                    context.startActivity(intent)
                }) {Text("Login") }
            LazyColumn(modifier =  Modifier.quickwidth()) {
                items(posts){
                    item  ->
                    Card(modifier = Modifier.quickwidth()  ) {
                        Column(modifier = Modifier.quickwidth() , verticalArrangement = Arrangement.spacedBy(8.dp)) {
                       Row(modifier = Modifier.quickwidth()) {
                           var user : User? by remember { mutableStateOf<User?>(null) }
                           var image: Bitmap? by remember { mutableStateOf<Bitmap?>(null) }
                           scope.launch {

                               try {
                              user=    withContext(Dispatchers.IO) {
                                       var req = Request.Builder().url("https://dummyjson.com/users/${item.userId}").build()
                                       var response = OkHttpClient().newCall(req).execute()
                                       if (!response.isSuccessful) throw(Exception( response.message))
                                       var json = response.body?.string()
                                    Gson().fromJson<User>(json , User::class.java)
                                   }
                                image =  withContext(Dispatchers.IO) {

                                   BitmapFactory.decodeStream(user?.image?.toHttpUrl()?.toUrl()
                                       ?.openStream())
                               }
                               }catch (ex: Exception){
                                   Toast.makeText(context, ex.message, Toast.LENGTH_SHORT).show()
                                   null
                               }

                           }
                           user?.let {
                               Image(if(image== null) painterResource(R.drawable.star_on)
                               else BitmapPainter( image!!.asImageBitmap()), null , modifier = Modifier.height(30.dp) , contentScale = ContentScale.Fit)
                               Text(it.username)
                           }
                           }

                       }
                            Text(
                                "Title : ${item.title}",
                                fontWeight = FontWeight.Bold,
                                fontSize = 18.sp
                            )
                            Text(item.body)
                            Text("Tags :#${item.tags.joinToString("#")}" , fontWeight = FontWeight.Bold)
                            Row(modifier = Modifier.quickwidth()) {
                               Text("👍 ${item.reactions.likes}   ")
                               Text("👎 ${item.reactions.dislikes}   ")
                               Text("👁️ ${item.views}   ")
                            }
                        }
                    }
                }
            }

        }
        }

    }



fun Modifier.quickwidth() : Modifier{
    return this.fillMaxWidth().padding(5.dp)
}