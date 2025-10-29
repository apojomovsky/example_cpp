#include <iostream>
#include "greeter/greeter.h"

int main() {
    Greeter greeter;
    std::cout << greeter.greet() << std::endl;
    return 0;
}
