# 🔐 Snippet Vault — Developer Code Snippet Management System

[![Java CI](https://github.com/YOUR-USERNAME/snippet-vault/actions/workflows/ci.yml/badge.svg)](https://github.com/YOUR-USERNAME/snippet-vault/actions/workflows/ci.yml)
![Java](https://img.shields.io/badge/Java-8%2B-orange)
![License](https://img.shields.io/badge/license-MIT-blue)

A menu-driven Java console application for storing, organizing, searching and
reusing code snippets in one place. Built as a project for **Learning Java
through Real World Projects** (Department of Cyber Security, Narsimha Reddy
Engineering College, 2026–2027).

## Features

- **Add** snippets with title, language, category, tags, description and
  **multi-line code**
- **Display** all stored snippets in a clear, readable format
- **Search** by keyword across ID, title, language, category, tags, description and code
- **Filter** by language, category or tag
- **Update** any field (press Enter to keep the current value)
- **Delete** outdated snippets
- **Persistent storage** in a plain-text file (`snippets.txt`) — data survives restarts
- **Input validation** and exception handling (invalid IDs, duplicate IDs, empty fields, corrupt files)
- Zero external dependencies — only the Java standard library

## Java concepts demonstrated

Classes and objects, constructors, encapsulation, `ArrayList` (Collections),
`Iterator` (safe deletion), `switch-case`, String handling, loops, file I/O
(`BufferedReader` / `BufferedWriter`), `LocalDate`, and `try-catch` exception handling.

## Project structure

```
snippet-vault/
├── src/
│   ├── main/java/com/snippetvault/
│   │   ├── Snippet.java          # Data model (one code snippet)
│   │   ├── SnippetStore.java     # Collection management, search/filter, file persistence
│   │   └── SnippetVault.java     # Console menu / user interface (main class)
│   └── test/java/com/snippetvault/
│       └── SnippetStoreTest.java # Dependency-free test suite
├── docs/
│   └── ARCHITECTURE.md           # Design notes and data-flow
├── .github/workflows/ci.yml      # GitHub Actions: build + test on JDK 8/11/17/21
├── build.sh / build.bat          # Compile
├── run.sh   / run.bat            # Run the application
├── test.sh  / test.bat           # Run the tests
├── LICENSE
└── README.md
```

## Getting started

### Requirements

- JDK 8 or newer (`javac -version` to check)

### Linux / macOS

```bash
git clone https://github.com/YOUR-USERNAME/snippet-vault.git
cd snippet-vault
./run.sh
```

### Windows

```bat
git clone https://github.com/YOUR-USERNAME/snippet-vault.git
cd snippet-vault
run.bat
```

### Manual compile and run

```bash
mkdir out
javac -d out src/main/java/com/snippetvault/*.java
java -cp out com.snippetvault.SnippetVault
```

### Run the tests

```bash
./test.sh        # or test.bat on Windows
```

## Usage

```
======================================
       SNIPPET VAULT SYSTEM
======================================
1. Add Snippet
2. Display All Snippets
3. Search Snippet
4. Filter Snippets (language / category / tag)
5. Update Snippet
6. Delete Snippet
7. Exit
======================================
```

When adding a snippet, enter the code over as many lines as you like and finish
with a line containing only `:end`:

```
Enter Code (type :end on a new line to finish):
public static int add(int a, int b) {
    return a + b;
}
:end
```

Example of a displayed snippet:

```
---------------------------------------
Snippet ID   : 1
Title        : Add two numbers
Language     : Java
Category     : Basics
Tags         : math, util
Created      : 2026-08-12
Description  : Simple addition helper
Code         :
    public static int add(int a, int b) {
        return a + b;
    }
```

## Data storage

Snippets are saved to `snippets.txt` in the directory you run the program from.
Each line is one snippet with TAB-separated fields; backslashes, tabs and line
breaks inside fields are escaped, so snippets can safely contain characters such
as `|` and multi-line code. The file is listed in `.gitignore` so your personal
snippets are not committed.

## Future enhancements

Database connectivity, user authentication, syntax highlighting, import/export,
snippet version history, cloud sync, and a graphical user interface.

## Team

| Name | Roll No. |
|------|----------|
| Ayesha Rameen | 25X01A6205 |
| Chennu Sravan Teja | 25X01A6225 |
| Kammari Sanjaychary | 25X01A6250 |
| Gajjala Amruth | 25X01A6231 |

**Guide:** Mrs. P. Chaitanya Balagiri, Assistant Professor, Department of Cyber Security
**Institution:** Narsimha Reddy Engineering College, Maisammaguda, Kompally

## License

Released under the [MIT License](LICENSE).
