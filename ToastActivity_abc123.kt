package com.example.toastactivity

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // You would need to create this layout file
        
        // Display a toast message
        Toast.makeText(this, "Hello, this is a toast message!", Toast.LENGTH_LONG).show()
    }
}