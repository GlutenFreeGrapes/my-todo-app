"""Todo App - Client-Side UI."""

import from "@jac/runtime" { jacSignup, jacLogin, jacLogout, jacIsLoggedIn }

import "./styles.css";

import from .components.TodoItem { TodoItem }
import from .components.AuthForm { AuthForm }
import from .components.IngredientItem { IngredientItem }

sv import from main {
    AddTodo, ListTodos, ToggleTodo, DeleteTodo,
    GenerateShoppingList, ListMealPlan, ClearMealPlan, 
    ListMode, ToggleMode
}

def:pub app -> any {
    has isLoggedIn: bool = False,
        checkingAuth: bool = True,
        isSignup: bool = False,
        username: str = "",
        password: str = "",
        error: str = "",
        loading: bool = False,
        todos: list = [],
        newTodoText: str = "",
        todosLoading: bool = True,
        mealInput: str = "",
        ingredients: list = [],
        ingredientsLoading: bool = False,
        dark_mode: bool = True;

    can with entry {
        isLoggedIn = jacIsLoggedIn();
        checkingAuth = False;
    }

    can with [isLoggedIn] entry {
        if isLoggedIn {
            fetchTodos();
            fetchMealPlan();
            # fetchMode();
        }
    }

    # Method declarations (implementations in frontend.impl.jac)
    async def fetchTodos -> None;
    async def addTodo -> None;
    async def toggleTodo(todoId: str) -> None;
    async def deleteTodo(todoId: str) -> None;
    async def handleLogin -> None;
    async def handleSignup -> None;
    def handleLogout -> None;
    async def handleSubmit(e: any) -> None;
    def handleTodoKeyPress(e: any) -> None;
    async def fetchMealPlan -> None;
    async def generateIngredients -> None;
    async def clearIngredients -> None;
    def handleMealKeyPress(e: any) -> None;
    def getIngredientsTotal -> float;

    # async def fetchMode -> None;
    def toggleMode -> None;

    if checkingAuth {
        return
            <div style={{"display": "flex", "justifyContent": "center",
                         "alignItems": "center", "minHeight": "100vh",
                         "color": "rgba(255,255,255,0.6)", "fontFamily": "system-ui"}}>
                Loading...
            </div>;
    }

    if isLoggedIn {
        totalCost = getIngredientsTotal();
        return
            <div className={"app-container"+("-light" if not dark_mode else "")}>
                <div className="app-content">
                    <div className={"card"+("-light" if not dark_mode else "")}>
                        <div className="card-header">
                            <div>
                                <h1 className={"app-title"+("-light" if not dark_mode else "")}>TaskFlow</h1>
                                <p className={"app-subtitle"+("-light" if not dark_mode else "")}>
                                    Todo list with AI meal planning
                                </p>
                            </div>
                            <div className="button-div">
                                <button onClick={toggleMode} className="btn-darkmode">
                                    Toggle Light/Dark Mode
                                </button>
                                <button onClick={handleLogout} className="btn-signout">
                                    Sign Out
                                </button>
                            </div>
                        </div>
                    </div>
                    <div className="two-column-layout">
                        <div className="column-left">
                            <div className={"card"+("-light" if not dark_mode else "")}>
                                <div className="add-row">
                                    <input
                                        type="text"
                                        value={newTodoText}
                                        onChange={lambda e: any -> None { newTodoText = e.target.value; }}
                                        onKeyPress={handleTodoKeyPress}
                                        placeholder="What needs to be done?"
                                        className={"todo-input"+("-light" if not dark_mode else "")}
                                    />
                                    <button
                                        onClick={lambda -> None { addTodo(); }}
                                        className="btn-add"
                                    >
                                        Add
                                    </button>
                                </div>
                            </div>
                            <div className={"card"+("-light" if not dark_mode else "")}>
                                {(
                                    <div className={"loading-message"+("-light" if not dark_mode else "")}>Loading tasks...</div>
                                ) if todosLoading else (
                                    <div>
                                        {(
                                            <div className={"empty-message"+("-light" if not dark_mode else "")}>
                                                No tasks yet. Add one above!
                                            </div>
                                        ) if todos.length == 0 else (
                                            <div>
                                                {[
                                                    <TodoItem
                                                        key={todo.id}
                                                        todo={todo}
                                                        onToggle={toggleTodo}
                                                        onDelete={deleteTodo}
                                                        dark_mode={dark_mode}
                                                    /> for todo in todos
                                                ]}
                                            </div>
                                        )}
                                    </div>
                                )}
                            </div>
                            <div className="remaining-count">
                                {todos.filter(
                                    lambda t: any -> bool { return not t.completed; }
                                ).length} items remaining
                            </div>
                        </div>
                        <div className="column-right">
                            <div className={"card"+("-light" if not dark_mode else "")}>
                                <h2 className={"panel-title"+("-light" if not dark_mode else "")}>Meal Planner</h2>
                                <p className={"panel-subtitle"+("-light" if not dark_mode else "")}>
                                    Describe a meal to generate a shopping list
                                </p>
                                <div className="add-row">
                                    <input
                                        type="text"
                                        value={mealInput}
                                        onChange={lambda e: any -> None { mealInput = e.target.value; }}
                                        onKeyPress={handleMealKeyPress}
                                        placeholder="e.g. spaghetti bolognese for 4"
                                        className={"todo-input"+("-light" if not dark_mode else "")}
                                    />
                                    <button
                                        onClick={lambda -> None { generateIngredients(); }}
                                        disabled={ingredientsLoading}
                                        className="btn-generate"
                                    >
                                        {("Generating..." if ingredientsLoading else "Generate")}
                                    </button>
                                </div>
                            </div>
                            <div className={"card"+("-light" if not dark_mode else "")}>
                                {(
                                    <div className={"loading-message"+("-light" if not dark_mode else "")}>
                                        <div className={"generating-spinner"+("-light" if not dark_mode else "")}></div>
                                        Generating shopping list with AI...
                                    </div>
                                ) if ingredientsLoading else (
                                    <div>
                                        {(
                                            <div className={"empty-message"+("-light" if not dark_mode else "")}>
                                                Enter a meal above to generate ingredients.
                                            </div>
                                        ) if ingredients.length == 0 else (
                                            <div>
                                                {[
                                                    <IngredientItem
                                                        key={ing.name}
                                                        ingredient={ing}
                                                        dark_mode={dark_mode}
                                                    /> for ing in ingredients
                                                ]}
                                                <div className="ingredients-footer">
                                                    <div className={"ingredients-total"+("-light" if not dark_mode else "")}>
                                                        Total: ${totalCost.toFixed(2)}
                                                    </div>
                                                    <button
                                                        onClick={lambda -> None { clearIngredients(); }}
                                                        className={"btn-clear"+("-light" if not dark_mode else "")}
                                                    >
                                                        Clear
                                                    </button>
                                                </div>
                                            </div>
                                        )}
                                    </div>
                                )}
                            </div>
                        </div>
                    </div>
                </div>
            </div>;
    }

    return
        <AuthForm
            isSignup={isSignup}
            username={username}
            password={password}
            error={error}
            loading={loading}
            onUsernameChange={lambda e: any -> None { username = e.target.value; }}
            onPasswordChange={lambda e: any -> None { password = e.target.value; }}
            onSubmit={handleSubmit}
            onToggleMode={lambda -> None { isSignup = not isSignup; error = ""; }}
        />;
}