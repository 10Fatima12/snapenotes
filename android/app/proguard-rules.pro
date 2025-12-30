# ML Kit common rules
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**

# Rules for specific Text Recognition languages (since they are mentioned as missing)
-keep class com.google.mlkit.vision.text.chinese.** { *; }
-keep class com.google.mlkit.vision.text.devanagari.** { *; }
-keep class com.google.mlkit.vision.text.japanese.** { *; }
-keep class com.google.mlkit.vision.text.korean.** { *; }

# For other ML Kit components you might use (e.g., Face Detection, Barcode Scanning)
#-keep class com.google.android.gms.internal.mlkit_vision_text_common.** { *; }
#-keep class com.google.android.gms.internal.mlkit_vision_barcode.** { *; }