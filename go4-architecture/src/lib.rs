pub fn helloworld(print: &str) -> &str {
    print
}

#[no_mangle]
pub extern "C" fn go4_helloworld(print: *const core::ffi::c_char) -> *const core::ffi::c_char {
    print
}
