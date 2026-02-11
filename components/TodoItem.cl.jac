"""Todo item component."""

def:pub TodoItem(todo: dict, onToggle: any, onDelete: any, dark_mode: bool) -> any {
    return
        <div className={"todo-item"+("-light" if not dark_mode else "")}>
            <input
                type="checkbox"
                checked={todo.completed}
                onChange={lambda -> None { onToggle(todo.id); }}
                className="todo-checkbox"
            />
            <span className={("todo-title-completed"+("-light" if not dark_mode else "") if todo.completed else "todo-title"+("-light" if not dark_mode else ""))}>
                {todo.title}
            </span>
            {(
                <span className="category-badge">{todo.category}</span>
            ) if todo.category and todo.category != "other" else None}
            <button
                onClick={lambda -> None { onDelete(todo.id); }}
                className="todo-delete-btn"
            >
                ×
            </button>
        </div>;
}