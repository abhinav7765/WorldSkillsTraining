package com.example.bellecroissantlyonnais_driver

import android.os.Build
import android.os.Bundle
import android.os.Looper
import android.os.SystemClock
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.annotation.RequiresApi
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.BottomAppBar
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.DatePicker
import androidx.compose.material3.DatePickerDialog
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.ExposedDropdownMenuAnchorType
import androidx.compose.material3.ExposedDropdownMenuBox
import androidx.compose.material3.ExposedDropdownMenuDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TimePicker
import androidx.compose.material3.TimePickerDialog
import androidx.compose.material3.getSelectedDate
import androidx.compose.material3.isPm
import androidx.compose.material3.rememberDatePickerState
import androidx.compose.material3.rememberTimePickerState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.delay
import java.text.DateFormat
import java.time.LocalDateTime
import java.time.format.DateTimeFormatter
import java.util.Locale

class MainActivity : ComponentActivity() {
    @RequiresApi(Build.VERSION_CODES.O)
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            MainUi()
        }
    }
}

@Preview(showBackground = true)
@OptIn(ExperimentalMaterial3Api::class)
@RequiresApi(Build.VERSION_CODES.O)
@Composable
fun MainUi() {
    var username by remember { mutableStateOf("") }
    var password by remember { mutableStateOf("") }
    var driver by remember { mutableStateOf<Driver?>(null) }
    var isLoggedIn by remember { mutableStateOf(false) }
    Looper.getMainLooper().run {

    }
    var context = LocalContext.current
    var scope = rememberCoroutineScope()
    var state1 = rememberDatePickerState()
    var state2 = rememberTimePickerState()
    var selectedItem by remember { mutableStateOf("Select") }
    var show1 by remember { mutableStateOf(false) }
    var show2 by remember { mutableStateOf(false) }
    var spinnerShow by remember { mutableStateOf(false) }
    var date1 by remember { mutableStateOf("") }
    var time by remember { mutableStateOf("") }
    var items = listOf<String>("Item1", "Item2", "Item3", "Item4", "Item5")
    var isRunning by remember { mutableStateOf(false) }
    var elapsed by remember { mutableLongStateOf(0) }
    var startTIme by remember { mutableLongStateOf(0L) }
var dateformat = DateTimeFormatter.ofPattern("dd/MM/yyyy")
    var date = String.format( LocalDateTime.now().format(dateformat))



    LaunchedEffect(isRunning) {
        startTIme = SystemClock.elapsedRealtime() - elapsed
        while (isRunning) {
            elapsed = SystemClock.elapsedRealtime() - startTIme
            delay(10)
        }
    }

    Scaffold(
        bottomBar = {

            NavigationBar {

                NavigationBarItem(
                    selected = true,
                    onClick = { },
                    icon = {
                        Icon(
                            Icons.Default.Home,
                            contentDescription = null
                        )
                    },
                    label = {
                        Text("Home")
                    }
                )

                NavigationBarItem(
                    selected = false,
                    onClick = { },
                    icon = {
                        Icon(
                            Icons.Default.Settings,
                            contentDescription = null
                        )
                    },
                    label = {
                        Text("Settings")
                    }
                )
            }
        }
    ) { padding ->
    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(8.dp)
    ) {

        Row() {
            Button(onClick = { show1 = true }) { Text("Picker1") }
            Button(onClick = { show2 = true }) { Text("Picker2") }
            Button(onClick = { isRunning = true }) { Text("Start") }
            Button(onClick = { isRunning = false }) { Text("Pause") }
            Button(onClick = { isRunning = false; elapsed = 0 }) { Text("Reset") }

        }
        Text(date1)
        Text(time)
        Text(selectedItem)
        Text(
            String.format(
                "%02d:%02d:%02d",
                (elapsed / 1000) / 60,
                (elapsed / 1000) % 60,
                elapsed % 100
            )
        )
Text("Today : $date")
        ExposedDropdownMenuBox(expanded = spinnerShow, onExpandedChange = { e ->
            spinnerShow = e
        }) {
            OutlinedTextField(
                value = selectedItem,
                onValueChange = {},
                readOnly = true,
                trailingIcon = { ExposedDropdownMenuDefaults.TrailingIcon(spinnerShow) },
                modifier = Modifier.menuAnchor(
                    ExposedDropdownMenuAnchorType.PrimaryNotEditable,
                    true
                )
            )
            DropdownMenu(expanded = spinnerShow, onDismissRequest = { spinnerShow = false }) {
                items.forEach {
                    DropdownMenuItem({ Text(it) }, onClick = {
                        selectedItem = it
                        spinnerShow = false
                    })
                }
            }
        }


        if (show1) {
            DatePickerDialog(
                onDismissRequest = { show1 = false },
                confirmButton = {
                    Button(onClick = {
                        var millis = state1.getSelectedDate()
                        date1 = millis.toString()
//                    date1 =  Instant.ofEpochMilli(millis).atZone(ZoneId.systemDefault()).toLocalDate().toString()
                        show1 = false
                    }) { Text("Confirm") }
                }
            ) {
                DatePicker(state1)
            }
        }
        if (show2) {
            TimePickerDialog(
                title = { Text("Pick Time:") },
                onDismissRequest = { show2 = false },
                confirmButton = {
                    Button(onClick = {

                        time = String.format(
                            Locale.getDefault(),
                            "%02d : %02d %s",
                            state2.hour,
                            state2.minute,
                            if (state2.isPm) "PM" else "AM"
                        )
                        show2 = false
//                    date1 =  Instant.ofEpochMilli(millis).atZone(ZoneId.systemDefault()).toLocalDate().toString()
                    }) { Text("Confirm") }
                }
            ) {
                TimePicker(state2)
            }

        }
//    if(!isLoggedIn) {
//        Column(
//            modifier = Modifier.fillMaxSize(),
//            verticalArrangement = Arrangement.Center,
//            horizontalAlignment = Alignment.CenterHorizontally
//        ) {
//            TextField(
//                value = username,
//                onValueChange = { e -> username = e },
//                placeholder = { Text("Please Enter Email") })
//            TextField(
//                value = password,
//                onValueChange = { e -> password = e },
//                placeholder = { Text("Please Enter Password") },
//                visualTransformation = PasswordVisualTransformation('*'))
//            Button(
//                onClick = {
//                    scope.launch {
//                         var auth ="User:WSC2026"
//                        var base64 = android.util.Base64.encodeToString(auth.toByteArray() , android.util.Base64.NO_WRAP)
//
//
//                        var loginReq = LoginReq(username.trim() , password.trim()  )
//                        var body = Gson().toJson(loginReq).toRequestBody("application/json".toMediaType())
//var req = Request.Builder()
//    .post(body)
//    .addHeader("Authorization" , "Basic $base64")
//    .url("http://10.0.2.2:5294/login").build()
//                      withContext(Dispatchers.IO) {
//                          var response =    OkHttpClient().newCall(req).execute()
//
//                        if (!response.isSuccessful) {
//                            Toast.makeText(
//                                context,
//                                "Login Failed : ${response.message}",
//                                Toast.LENGTH_SHORT
//                            ).show()
//                        } else {
//                            var json = response.body?.string()
//                            driver = Gson().fromJson(json, Driver::class.java)
//                            isLoggedIn = true
//                        }
//                    }
//                    }
//
//
//                }
//
//            ){
//                Text("Login")
//            }
//        }
//    }else{
//        Column(modifier = Modifier.fillMaxSize() , horizontalAlignment = Alignment.CenterHorizontally) {
//Spacer(Modifier.height(8.dp))
//            driver?.let {
//                Text(it.firstName + it.lastName , fontSize = 24.sp , fontWeight = FontWeight.Bold)
//            }
//        }
//    }


        }
    }

}

data class LoginReq(
    var username: String,
    var password: String
)

enum class Destinations(name: String, icon: Int) {
    HOME("Home", R.drawable.ic_launcher_background)
    }
