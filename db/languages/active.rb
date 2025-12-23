@languages ||= []
@languages +=
[
  # --- Utilities ---
  {
    id: 43,
    name: "Plain Text",
    is_archived: false,
    source_file: "text.txt",
    run_cmd: "/bin/cat text.txt"
  },
  {
    id: 44,
    name: "Executable",
    is_archived: false,
    source_file: "a.out",
    run_cmd: "/bin/chmod +x a.out && ./a.out"
  },

  # --- C (GCC) ---
  {
    id: 148,
    name: "C (GCC 12.4.0)",
    is_archived: false,
    source_file: "main.c",
    compile_cmd: "/usr/local/gcc-12.4.0/bin/gcc %s main.c",
    run_cmd: "./a.out"
  },
  {
    id: 149,
    name: "C (GCC 13.3.0)",
    is_archived: false,
    source_file: "main.c",
    compile_cmd: "/usr/local/gcc-13.3.0/bin/gcc %s main.c",
    run_cmd: "./a.out"
  },
  {
    id: 150,
    name: "C (GCC 14.2.0)",
    is_archived: false,
    source_file: "main.c",
    compile_cmd: "/usr/local/gcc-14.2.0/bin/gcc %s main.c",
    run_cmd: "./a.out"
  },

  # --- C++ (GCC) ---
  {
    id: 151,
    name: "C++ (GCC 12.4.0)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/local/gcc-12.4.0/bin/g++ %s main.cpp",
    run_cmd: "./a.out"
  },
  {
    id: 152,
    name: "C++ (GCC 13.3.0)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/local/gcc-13.3.0/bin/g++ %s main.cpp",
    run_cmd: "./a.out"
  },
  {
    id: 153,
    name: "C++ (GCC 14.2.0)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/local/gcc-14.2.0/bin/g++ %s main.cpp",
    run_cmd: "./a.out"
  },

  # --- Fortran (only enabled for GCC 14.2.0 in your Dockerfile) ---
  {
    id: 154,
    name: "Fortran (GFortran 14.2.0)",
    is_archived: false,
    source_file: "main.f90",
    compile_cmd: "/usr/local/gcc-14.2.0/bin/gfortran %s main.f90",
    run_cmd: "./a.out"
  },

  # --- C / C++ (Clang 11) ---
  {
    id: 75,
    name: "C (Clang 11)",
    is_archived: false,
    source_file: "main.c",
    compile_cmd: "/usr/bin/clang-11 %s main.c",
    run_cmd: "./a.out"
  },
  {
    id: 76,
    name: "C++ (Clang 11)",
    is_archived: false,
    source_file: "main.cpp",
    compile_cmd: "/usr/bin/clang++-11 %s main.cpp",
    run_cmd: "./a.out"
  },

  # --- Objective-C (Clang 11 + GNUstep) ---
  {
    id: 79,
    name: "Objective-C (Clang 11)",
    is_archived: false,
    source_file: "main.m",
    compile_cmd: "/usr/bin/clang-11 `gnustep-config --objc-flags | sed 's/-W[^ ]* //g'` `gnustep-config --base-libs | sed 's/-shared-libgcc//'` -I/usr/lib/gcc/x86_64-linux-gnu/10/include main.m %s",
    run_cmd: "./a.out"
  },

  # --- Bash ---
  {
    id: 46,
    name: "Bash",
    is_archived: false,
    source_file: "script.sh",
    run_cmd: "/bin/bash script.sh"
  },

  # --- Java (OpenJDK 23.0.1) ---
  {
    id: 162,
    name: "Java (OpenJDK 23.0.1)",
    is_archived: false,
    source_file: "Main.java",
    compile_cmd: "/usr/local/bin/javac %s Main.java",
    run_cmd: "/usr/local/bin/java Main"
  },

  # --- JavaScript (Node.js 24.12.0) ---
  {
    id: 163,
    name: "JavaScript (Node.js 24.12.0)",
    is_archived: false,
    source_file: "script.js",
    run_cmd: "/usr/local/node-24.12.0/bin/node script.js"
  },

  # --- TypeScript (5.7.2 + Node 24) ---
  {
    id: 164,
    name: "TypeScript (5.7.2)",
    is_archived: false,
    source_file: "script.ts",
    compile_cmd: "/usr/bin/tsc %s script.ts",
    run_cmd: "/usr/local/node-24.12.0/bin/node script.js"
  },

  # --- Python ---
  {
    id: 170,
    name: "Python (3.11.11)",
    is_archived: false,
    source_file: "script.py",
    run_cmd: "/usr/local/python-3.11.11/bin/python3 script.py"
  },
  {
    id: 171,
    name: "Python (3.12.8)",
    is_archived: false,
    source_file: "script.py",
    run_cmd: "/usr/local/python-3.12.8/bin/python3 script.py"
  },
  {
    id: 172,
    name: "Python (3.13.1)",
    is_archived: false,
    source_file: "script.py",
    run_cmd: "/usr/local/python-3.13.1/bin/python3 script.py"
  },

  # --- Ruby ---
  {
    id: 72,
    name: "Ruby (2.7.0)",
    is_archived: false,
    source_file: "script.rb",
    run_cmd: "/usr/local/ruby-2.7.0/bin/ruby script.rb"
  },
  {
    id: 173,
    name: "Ruby (3.4.8)",
    is_archived: false,
    source_file: "script.rb",
    run_cmd: "/usr/local/ruby-3.4.8/bin/ruby script.rb"
  },

  # --- Rust ---
  {
    id: 174,
    name: "Rust (1.83.0)",
    is_archived: false,
    source_file: "main.rs",
    compile_cmd: "/usr/local/rust-1.83.0/bin/rustc %s main.rs",
    run_cmd: "./main"
  },

  # --- Go ---
  {
    id: 175,
    name: "Go (1.23.4)",
    is_archived: false,
    source_file: "main.go",
    compile_cmd: "GOCACHE=/tmp/.cache/go-build /usr/local/go-1.23.4/bin/go build %s main.go",
    run_cmd: "./main"
  },

  # --- Swift ---
  {
    id: 176,
    name: "Swift (6.0.3)",
    is_archived: false,
    source_file: "Main.swift",
    compile_cmd: "/usr/local/swift-6.0.3/usr/bin/swiftc %s Main.swift",
    run_cmd: "./Main"
  },

  # --- Kotlin ---
  {
    id: 177,
    name: "Kotlin (2.1.0)",
    is_archived: false,
    source_file: "Main.kt",
    compile_cmd: "/usr/local/kotlin-2.1.0/bin/kotlinc %s Main.kt",
    run_cmd: "/usr/local/kotlin-2.1.0/bin/kotlin MainKt"
  },

  # --- C# (Mono) ---
  {
    id: 178,
    name: "C# (Mono 6.12.0.200)",
    is_archived: false,
    source_file: "Main.cs",
    compile_cmd: "/usr/local/mono-6.12.0.200/bin/mcs %s Main.cs",
    run_cmd: "/usr/local/mono-6.12.0.200/bin/mono Main.exe"
  },

  # --- SQL (SQLite) ---
  {
    id: 82,
    name: "SQL (SQLite 3)",
    is_archived: false,
    source_file: "script.sql",
    run_cmd: "/bin/cat script.sql | /usr/bin/sqlite3 db.sqlite"
  },

  # --- Multi-file placeholder ---
  {
    id: 89,
    name: "Multi-file program",
    is_archived: false
  }
]