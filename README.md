# my-todo-app
## Name
Daniel Lian

## Uniqname
dylian

## Feature added
Light mode/dark mode toggle button. The theme does not persist after server turns off, though I tried to get it to.

## Instructions
Before attempting to run, make sure that `jaseci` is installed. For this implementation of the app, I chose to use `ollama/gemma3:4b` as the model for `byllm`, but you may substitute with any LiteLLM-supported model. 

1. Clone the repository. 
2. Navigating the terminal inside the repository folder
3. In the terminal, execute `jac start main.jac` to start the application (optionally specify a port in the format `--port 3000` to run the app on a specific port). Wait for the client bundle to finish being built. 
4. Navigate to the server at http://localhost:8000/ (replace 8000 with whichever port was specified, if at all), and the application will have started up. 
5. Make sure you have signed into the application. If you have not, sign up with an account. 

## Relevant Code
The feature uses `jaseci`'s mix of Python, HTML, and CSS to switch specific components between an HTML class with CSS for light mode and an HTML class with CSS for dark mode. Toggling the button always works, no matter if a process is running - the theme automatically switches and all components switch likewise. 

Aside from `style.css`, which contains all of the CSS changes, I had to change `main.jac`, `IngredientItem.jac`, and `TodoItem.jac` to implement the switching between classes. Keeping track of which mode was on was done by modifying `frontend.cl.jac` and `frontend.impl.jac`. 