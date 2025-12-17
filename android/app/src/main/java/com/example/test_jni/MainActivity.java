package com.example.test_jni;

import android.content.Intent;
import android.os.Bundle;
import android.util.Log;

import androidx.annotation.Keep;
import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

import java.util.ArrayList;
import java.util.List;

import io.flutter.embedding.android.FlutterActivity;


public class MainActivity extends FlutterActivity {
  private static final String TAG = "flutter: MainActivity";
  private final List<Intent> intentBuffer = new ArrayList<>();
  @Nullable
  private AndroidIntentListener androidIntentListener = null;

  @Override
  public Intent getIntent() {
    return super.getIntent();
  }

  @Keep
  public void setAndroidIntentListener(@NonNull AndroidIntentListener androidIntentListener) {
    this.androidIntentListener = androidIntentListener;
    for (Intent intent : intentBuffer) {
      androidIntentListener.onIntent(intent, true);
    }
    intentBuffer.clear();
  }

  @Override
  protected void onCreate(@Nullable Bundle savedInstanceState) {
    Log.i(TAG, "onCreate(…)");

    Log.i(TAG, "super.onCreate(savedInstanceState);");
    super.onCreate(savedInstanceState);
    Log.i(TAG, "super.onCreate(savedInstanceState); done");
  }

  @Override
  protected void onNewIntent(@NonNull Intent intent) {
    Log.i(TAG, "onNewIntent(…)");

    Log.i(TAG, "androidIntentListener.onIntent(getIntent());");
    if (androidIntentListener == null) {
      intentBuffer.add(intent);
    } else if (androidIntentListener.onIntent(intent, false)) {
      Log.i(TAG, "androidIntentListener.onIntent(getIntent()); done");
      return;
    }
    Log.i(TAG, "androidIntentListener.onIntent(getIntent()); done");

    Log.i(TAG, "super.onNewIntent(intent);");
    super.onNewIntent(intent);
    Log.i(TAG, "super.onNewIntent(intent); done");
  }
}
