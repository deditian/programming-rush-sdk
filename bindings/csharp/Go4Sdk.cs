using System;
using System.Runtime.InteropServices;

namespace Go4.Architecture
{
    public static class Go4Architecture
    {
        private const string LibName = "go4_architecture";

        [DllImport(LibName, CallingConvention = CallingConvention.Cdecl)]
        private static extern IntPtr go4_helloworld([MarshalAs(UnmanagedType.LPUTF8Str)] string print);

        public static string Helloworld(string print) =>
            Marshal.PtrToStringUTF8(go4_helloworld(print)) ?? print;
    }
}
