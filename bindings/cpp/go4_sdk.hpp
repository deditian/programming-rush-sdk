#pragma once

#include <string>

extern "C" const char* go4_helloworld(const char* print);

namespace go4 {

class Architecture {
public:
  static std::string helloworld(const std::string& print) {
    const char* res = go4_helloworld(print.c_str());
    return res ? std::string(res) : print;
  }
};

} // namespace go4
