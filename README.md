# Mankala

Mankala offers a selection of games from the Mancala family.

## Building The Source

You need CMake 3.23+, a C++ compiler,
[ECM 6+](https://api.kde.org/frameworks/extra-cmake-modules/html/index.html) and
[MankalaEngine](https://invent.kde.org/joaotgouveia/mankalaengine) to build the
library. Optional build dependencies include Doxygen for documentation, and
cppcheck and clang-tidy for linting.

### Building Mankala

To build Mankala, follow this steps:

```sh
git clone https://invent.kde.org/joaotgouveia/mankala.git
cd mankala
mkdir build
cmake -S . -B build
cmake --build build
```



### Running The App

After you have built Mankala, you can run it and play a game:

```sh
./build/bin/Mankala
```

