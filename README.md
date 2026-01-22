# Todo CLI

A tiny Node CLI that manages a todo list stored in a local JSON file.

## Installation

```bash
# Clone or download the project
cd todo-cli

# Install globally to use 'todo' command anywhere
npm link
```

Or run directly with Node:

```bash
node index.js <command>
```

## Usage

### Add a todo

```bash
todo add "Buy groceries"
# Output: Added: "Buy groceries"

todo add "Finish homework"
# Output: Added: "Finish homework"
```

### List all todos

```bash
todo list
# Output:
# 1. [ ] Buy groceries
# 2. [ ] Finish homework
```

### Mark a todo as done

```bash
todo done 1
# Output: Completed: "Buy groceries"

todo list
# Output:
# 1. [x] Buy groceries
# 2. [ ] Finish homework
```

## Data Storage

Todos are stored in a `todos.json` file in the current working directory. The file is created automatically when you add your first todo.

## Running Tests

```bash
npm test
```
