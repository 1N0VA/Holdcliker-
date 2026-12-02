#!/bin/bash
mkdir -p app/src/main/java/com/example/holdclicker
mkdir -p app/src/main/res/layout
mkdir -p app/src/main/res/values
mkdir -p app/src/main/res/xml
mkdir -p app/src/main/res/drawable

cat << 'EOF' > settings.gradle
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}
rootProject.name = "HoldClicker"
include ':app'
EOF

cat << 'EOF' > build.gradle
plugins {
    id 'com.android.application' version '8.2.0' apply false
}
EOF

cat << 'EOF' > gradle.properties
org.gradle.jvmargs=-Xmx2048m
android.useAndroidX=true
android.nonTransitiveRClass=true
EOF

cat << 'EOF' > app/build.gradle
plugins { id 'com.android.application' }

android {
    namespace 'com.example.holdclicker'
    compileSdk 34

    defaultConfig {
        applicationId "com.example.holdclicker"
        minSdk 24
        targetSdk 34
        versionCode 1
        versionName "1.0"
    }
    buildTypes {
        release {
            minifyEnabled false
        }
    }
    compileOptions {
        sourceCompatibility JavaVersion.VERSION_17
        targetCompatibility JavaVersion.VERSION_17
    }
}

dependencies {
    implementation 'androidx.appcompat:appcompat:1.6.1'
}
EOF

cat << 'EOF' > app/src/main/AndroidManifest.xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <uses-permission android:name="android.permission.SYSTEM_ALERT_WINDOW" />
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />

    <application
        android:allowBackup="true"
        android:icon="@drawable/ic_launcher"
        android:label="@string/app_name"
        android:theme="@style/Theme.HoldClicker">

        <activity
            android:name=".MainActivity"
            android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>

        <service
            android:name=".FloatingService"
            android:exported="false" />

        <service
            android:name=".ClickAccessibilityService"
            android:permission="android.permission.BIND_ACCESSIBILITY_SERVICE"
            android:exported="true">
            <intent-filter>
                <action android:name="android.accessibilityservice.AccessibilityService" />
            </intent-filter>
            <meta-data
                android:name="android.accessibilityservice"
                android:resource="@xml/accessibility_service_config" />
        </service>
    </application>
</manifest>
EOF

cat << 'EOF' > app/src/main/res/xml/accessibility_service_config.xml
<?xml version="1.0" encoding="utf-8"?>
<accessibility-service xmlns:android="http://schemas.android.com/apk/res/android"
    android:accessibilityEventTypes="typeAllMask"
    android:accessibilityFeedbackType="feedbackGeneric"
    android:accessibilityFlags="flagDefault"
    android:canPerformGestures="true"
    android:description="@string/accessibility_desc"
    android:notificationTimeout="100" />
EOF

cat << 'EOF' > app/src/main/res/values/strings.xml
<resources>
    <string name="app_name">Hold Clicker</string>
    <string name="accessibility_desc">Cho phép app thực hiện click tự động trong game.</string>
</resources>
EOF

cat << 'EOF' > app/src/main/res/values/themes.xml
<resources>
    <style name="Theme.HoldClicker" parent="Theme.AppCompat.Light.DarkActionBar" />
</resources>
EOF

cat << 'EOF' > app/src/main/res/drawable/ic_launcher.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="48dp" android:height="48dp"
    android:viewportWidth="48" android:viewportHeight="48">
    <path android:fillColor="#FF9800" android:pathData="M0,0h48v48h-48z"/>
    <path android:fillColor="#FFFFFF" android:pathData="M10,22h28v4h-28z"/>
    <path android:fillColor="#FFFFFF" android:pathData="M22,10h4v28h-4z"/>
</vector>
EOF

cat << 'EOF' > app/src/main/res/layout/activity_main.xml
<?xml version="1.0" encoding="utf-8"?>
<ScrollView xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent">

    <LinearLayout
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:orientation="vertical"
        android:padding="16dp">

        <Button android:id="@+id/btnAccessibility" android:layout_width="match_parent" android:layout_height="wrap_content" android:text="① Bật Accessibility Service (Trợ năng)" android:backgroundTint="#2196F3"/>
        <Button android:id="@+id/btnOverlay" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="8dp" android:text="② Cấp quyền vẽ trên app khác" />
        <Button android:id="@+id/btnStart" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="8dp" android:backgroundTint="#4CAF50" android:text="③ Hiển thị nút nổi" />
        <Button android:id="@+id/btnStop" android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="8dp" android:backgroundTint="#F44336" android:text="④ Ẩn nút nổi / Dừng" />

        <TextView android:layout_width="wrap_content" android:layout_height="wrap_content" android:layout_marginTop="20dp" android:text="Tốc độ click (ms):" android:textStyle="bold" />
        <EditText android:id="@+id/etDelay" android:layout_width="match_parent" android:layout_height="wrap_content" android:inputType="number" android:text="500" android:hint="Nhập 500 đến 800" />

        <TextView android:layout_width="match_parent" android:layout_height="wrap_content" android:layout_marginTop="20dp" android:background="#FFF3E0" android:padding="12dp" android:text="📌 HƯỚNG DẪN:\n\n• Bấm ① và bật 'Hold Clicker'.\n• Kéo quả cầu ĐỎ đến vị trí muốn click.\n• Bấm nút Ổ KHÓA 🔓 để ghim.\n• Nhấn GIỮ nút HOLD để click." android:textColor="#BF360C" />
    </LinearLayout>
</ScrollView>
EOF

cat << 'EOF' > app/src/main/java/com/example/holdclicker/MainActivity.java
package com.example.holdclicker;

import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;

public class MainActivity extends AppCompatActivity {
    private static final int OVERLAY_REQ = 1;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        Button btnAcc  = findViewById(R.id.btnAccessibility);
        Button btnOv   = findViewById(R.id.btnOverlay);
        Button btnGo   = findViewById(R.id.btnStart);
        Button btnStop = findViewById(R.id.btnStop);
        EditText etDelay = findViewById(R.id.etDelay);

        btnAcc.setOnClickListener(v -> {
            startActivity(new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS));
            Toast.makeText(this, "Bật 'Hold Clicker' trong danh sách", Toast.LENGTH_LONG).show();
        });

        btnOv.setOnClickListener(v -> {
            if (!Settings.canDrawOverlays(this)) {
                startActivityForResult(new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, Uri.parse("package:" + getPackageName())), OVERLAY_REQ);
            } else {
                Toast.makeText(this, "Đã có quyền Overlay", Toast.LENGTH_SHORT).show();
            }
        });

        btnGo.setOnClickListener(v -> {
            if (!Settings.canDrawOverlays(this)) {
                Toast.makeText(this, "Cần cấp quyền Overlay trước", Toast.LENGTH_SHORT).show();
                return;
            }
            int delay;
            try { delay = Integer.parseInt(etDelay.getText().toString().trim()); }
            catch (NumberFormatException e) { delay = 500; }
            if (delay < 50) delay = 50;

            Intent svc = new Intent(this, FloatingService.class);
            svc.putExtra("delay", delay);
            startService(svc);
            moveTaskToBack(true);
        });

        btnStop.setOnClickListener(v -> {
            stopService(new Intent(this, FloatingService.class));
            Toast.makeText(this, "Đã dừng", Toast.LENGTH_SHORT).show();
        });
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/holdclicker/ClickAccessibilityService.java
package com.example.holdclicker;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.graphics.Path;
import android.os.Handler;
import android.os.Looper;
import android.view.accessibility.AccessibilityEvent;

public class ClickAccessibilityService extends AccessibilityService {

    private static ClickAccessibilityService instance;
    public static ClickAccessibilityService getInstance() { return instance; }

    private final Handler handler = new Handler(Looper.getMainLooper());
    private Runnable clickTask;
    private volatile boolean running = false;
    private int clickX, clickY, delayMs;

    @Override
    protected void onServiceConnected() {
        super.onServiceConnected();
        instance = this;
    }

    public void startHold(int x, int y, int delay) {
        stopHold();
        clickX = x; clickY = y; delayMs = Math.max(delay, 10);
        running = true;
        clickTask = new Runnable() {
            @Override public void run() {
                if (!running) return;
                fireClick(clickX, clickY);
                handler.postDelayed(this, delayMs);
            }
        };
        handler.post(clickTask);
    }

    public void stopHold() {
        running = false;
        handler.removeCallbacksAndMessages(null);
    }

    private void fireClick(int x, int y) {
        Path p = new Path();
        p.moveTo(x, y);
        // Dùng thời gian chạm 50ms để lách Anti-cheat của game
        GestureDescription.StrokeDescription stroke = new GestureDescription.StrokeDescription(p, 0, 50);
        GestureDescription gd = new GestureDescription.Builder().addStroke(stroke).build();
        dispatchGesture(gd, null, null);
    }

    @Override public void onAccessibilityEvent(AccessibilityEvent event) {}
    @Override public void onInterrupt() { stopHold(); }

    @Override
    public void onDestroy() {
        stopHold();
        instance = null;
        super.onDestroy();
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/holdclicker/FloatingService.java
package com.example.holdclicker;

import android.app.Service;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.IBinder;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.TextView;
import android.widget.Toast;

public class FloatingService extends Service {

    private WindowManager wm;
    private View targetView, holdView, lockView;
    private WindowManager.LayoutParams targetParams, holdParams, lockParams;
    private int delayMs = 500;
    private int targetSizePx, holdSizePx;
    private boolean isLocked = false;

    @Override public IBinder onBind(Intent i) { return null; }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent != null && intent.hasExtra("delay")) delayMs = intent.getIntExtra("delay", 500);
        return START_STICKY;
    }

    @Override
    public void onCreate() {
        super.onCreate();
        wm = (WindowManager) getSystemService(WINDOW_SERVICE);
        
        targetSizePx = (int) (63 * getResources().getDisplayMetrics().density);
        holdSizePx = (int) (95 * getResources().getDisplayMetrics().density);

        createTarget();
        createHoldButton();
        createLockButton();
    }

    private WindowManager.LayoutParams newParams(int x, int y) {
        int type = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY : WindowManager.LayoutParams.TYPE_PHONE;
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT, WindowManager.LayoutParams.WRAP_CONTENT, type,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL,
                PixelFormat.TRANSLUCENT);
        p.gravity = Gravity.TOP | Gravity.START;
        p.x = x; p.y = y;
        return p;
    }

    private void createTarget() {
        View v = new View(this);
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.OVAL); 
        gd.setColor(0xAAFF0000); 
        gd.setStroke(4, Color.RED);
        v.setBackground(gd);
        
        targetParams = newParams(200, 400);
        targetParams.width = targetSizePx; targetParams.height = targetSizePx;
        targetView = v;

        v.setOnTouchListener(new View.OnTouchListener() {
            float sx, sy; int px, py;
            @Override public boolean onTouch(View view, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN: sx = e.getRawX(); sy = e.getRawY(); px = targetParams.x; py = targetParams.y; return true;
                    case MotionEvent.ACTION_MOVE: 
                        if (!isLocked) {
                            targetParams.x = px + (int) (e.getRawX() - sx); 
                            targetParams.y = py + (int) (e.getRawY() - sy); 
                            wm.updateViewLayout(targetView, targetParams); 
                        }
                        return true;
                }
                return false;
            }
        });
        wm.addView(v, targetParams);
    }

    private void createHoldButton() {
        TextView btn = new TextView(this);
        btn.setText("HOLD"); btn.setTextColor(Color.WHITE); btn.setTextSize(12); btn.setGravity(Gravity.CENTER);
        btn.setTypeface(null, android.graphics.Typeface.BOLD); 
        
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.OVAL); gd.setColor(0xEEFF9800); 
        btn.setBackground(gd); btn.setAlpha(0.92f);
        
        holdParams = newParams(200, 550); 
        holdParams.width = holdSizePx; holdParams.height = holdSizePx;
        holdView = btn;

        btn.setOnTouchListener(new View.OnTouchListener() {
            float sx, sy; int px, py; boolean dragging = false; boolean active = false;
            @Override public boolean onTouch(View view, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        sx = e.getRawX(); sy = e.getRawY(); px = holdParams.x; py = holdParams.y; dragging = false;
                        startClicking();
                        active = true;
                        return true; // Đã sửa lại thành true để nhận ACTION_UP

                    case MotionEvent.ACTION_MOVE:
                        if (!isLocked) {
                            float dx = e.getRawX() - sx; float dy = e.getRawY() - sy;
                            if (!dragging && Math.hypot(dx, dy) > 24) { 
                                if (active) { stopClicking(); active = false; } 
                                dragging = true; 
                            }
                            if (dragging) { 
                                holdParams.x = px + (int) dx; 
                                holdParams.y = py + (int) dy; 
                                wm.updateViewLayout(holdView, holdParams); 
                            }
                        }
                        return true;

                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        if (active) { stopClicking(); active = false; }
                        return true;
                }
                return false;
            }
        });
        wm.addView(btn, holdParams);
    }

    private void createLockButton() {
        TextView btn = new TextView(this);
        btn.setText("🔓"); btn.setTextSize(14); btn.setGravity(Gravity.CENTER);
        
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.OVAL); gd.setColor(0xEE607D8B);
        btn.setBackground(gd); btn.setAlpha(0.9f);

        lockParams = newParams(320, 580); 
        lockParams.width = (int)(holdSizePx * 0.6); lockParams.height = (int)(holdSizePx * 0.6);
        lockView = btn;

        btn.setOnTouchListener(new View.OnTouchListener() {
            float sx, sy; int px, py; boolean dragging = false;
            @Override public boolean onTouch(View view, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        sx = e.getRawX(); sy = e.getRawY(); 
                        px = lockParams.x; py = lockParams.y; 
                        dragging = false;
                        return true;

                    case MotionEvent.ACTION_MOVE:
                        float dx = e.getRawX() - sx; float dy = e.getRawY() - sy;
                        if (!dragging && Math.hypot(dx, dy) > 20) { 
                            dragging = true; 
                        }
                        if (dragging) { 
                            lockParams.x = px + (int) dx; 
                            lockParams.y = py + (int) dy; 
                            wm.updateViewLayout(lockView, lockParams); 
                        }
                        return true;

                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        if (!dragging) { 
                            isLocked = !isLocked;
                            btn.setText(isLocked ? "🔒" : "🔓");
                            btn.setAlpha(isLocked ? 1.0f : 0.9f);
                            
                            GradientDrawable bg = new GradientDrawable();
                            bg.setShape(GradientDrawable.OVAL);
                            bg.setColor(isLocked ? 0xEEF44336 : 0xEE607D8B);
                            btn.setBackground(bg);
                        }
                        return true;
                }
                return false;
            }
        });
        wm.addView(btn, lockParams);
    }

    private void startClicking() {
        ClickAccessibilityService svc = ClickAccessibilityService.getInstance();
        if (svc == null) { 
            Toast.makeText(this, "Chưa bật Accessibility! Vào Cài đặt -> Trợ năng để bật.", Toast.LENGTH_LONG).show(); 
            return; 
        }
        int cx = targetParams.x + targetSizePx / 2;
        int cy = targetParams.y + targetSizePx / 2;
        svc.startHold(cx, cy, delayMs);
    }

    private void stopClicking() {
        ClickAccessibilityService svc = ClickAccessibilityService.getInstance();
        if (svc != null) svc.stopHold();
    }

    @Override
    public void onDestroy() {
        stopClicking();
        if (targetView != null) try { wm.removeView(targetView); } catch (Exception ignored) {}
        if (holdView != null) try { wm.removeView(holdView); } catch (Exception ignored) {}
        if (lockView != null) try { wm.removeView(lockView); } catch (Exception ignored) {}
        super.onDestroy();
    }
}
EOF
rm setup.sh
