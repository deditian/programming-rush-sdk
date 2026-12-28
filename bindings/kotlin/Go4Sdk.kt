package dev.go4.architecture

object Go4Architecture {
    init {
        System.loadLibrary("go4_architecture")
    }

    external fun helloworld(print: String): String
}
