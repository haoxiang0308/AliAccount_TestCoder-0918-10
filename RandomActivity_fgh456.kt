package com.example.randomactivity

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class RandomActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message
        Toast.makeText(this, "Hello! This is a toast message from RandomActivity!", Toast.LENGTH_LONG).show()
        
        // Finish the activity since we're just showing a toast
        finish()
    }
}