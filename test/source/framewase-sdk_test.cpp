#include "lib.hpp"

auto main() -> int
{
  auto const lib = library {};

  return lib.name == "framewase-sdk" ? 0 : 1;
}
