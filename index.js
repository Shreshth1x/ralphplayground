#!/usr/bin/env node

const fs = require('fs');
const path = require('path');

const TODOS_FILE = path.join(process.cwd(), 'todos.json');

/**
 * Read todos from todos.json, returning empty array if file doesn't exist
 */
function readTodos() {
  try {
    const data = fs.readFileSync(TODOS_FILE, 'utf8');
    return JSON.parse(data);
  } catch (err) {
    if (err.code === 'ENOENT') {
      return [];
    }
    throw err;
  }
}

/**
 * Write todos array to todos.json with pretty formatting
 */
function writeTodos(todos) {
  fs.writeFileSync(TODOS_FILE, JSON.stringify(todos, null, 2) + '\n');
}

const args = process.argv.slice(2);
const command = args[0];

switch (command) {
  case 'add': {
    const text = args[1];
    if (!text) {
      console.log('Usage: todo add "text"');
      process.exit(1);
    }
    const todos = readTodos();
    todos.push({ text, completed: false });
    writeTodos(todos);
    console.log(`Added: "${text}"`);
    break;
  }
  case 'list': {
    const todos = readTodos();
    if (todos.length === 0) {
      console.log('No todos yet. Add one with: todo add "text"');
    } else {
      todos.forEach((todo, index) => {
        const status = todo.completed ? '[x]' : '[ ]';
        console.log(`${index + 1}. ${status} ${todo.text}`);
      });
    }
    break;
  }
  case 'done': {
    const indexArg = args[1];
    if (!indexArg) {
      console.log('Usage: todo done <index>');
      process.exit(1);
    }
    const index = parseInt(indexArg, 10);
    if (isNaN(index) || index < 1) {
      console.log('Error: index must be a positive number');
      process.exit(1);
    }
    const todos = readTodos();
    if (index > todos.length) {
      console.log(`Error: no todo at index ${index}`);
      process.exit(1);
    }
    const todo = todos[index - 1];
    todo.completed = true;
    writeTodos(todos);
    console.log(`Completed: "${todo.text}"`);
    break;
  }
  default:
    console.log('Usage: todo <command>');
    console.log('Commands:');
    console.log('  add "text"  - Add a new todo');
    console.log('  list        - List all todos');
    console.log('  done <n>    - Mark todo #n as done');
    break;
}
