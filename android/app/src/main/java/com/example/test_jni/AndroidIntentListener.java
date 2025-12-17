package com.example.test_jni;

import android.content.Intent;

import androidx.annotation.NonNull;

public interface AndroidIntentListener {
  boolean onIntent(@NonNull Intent intent, boolean buffered);
}
