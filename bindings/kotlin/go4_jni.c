#include <jni.h>

extern const char* go4_helloworld(const char* print);

JNIEXPORT jstring JNICALL
Java_dev_go4_architecture_Go4Architecture_helloworld(JNIEnv* env, jobject thiz, jstring text) {
  (void)thiz;
  const char* input = (*env)->GetStringUTFChars(env, text, NULL);
  const char* out = go4_helloworld(input);
  jstring result = (*env)->NewStringUTF(env, out ? out : "");
  (*env)->ReleaseStringUTFChars(env, text, input);
  return result;
}
