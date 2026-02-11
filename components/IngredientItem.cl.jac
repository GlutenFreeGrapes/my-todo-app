"""Ingredient item component for the shopping list."""

def:pub IngredientItem(ingredient: dict, dark_mode: bool) -> any {
    return
        <div className={"ingredient-item"+("-light" if not dark_mode else "")}>
            <div className={"ingredient-info"+("-light" if not dark_mode else "")}>
                <span className={"ingredient-name"+("-light" if not dark_mode else "")}>{ingredient.name}</span>
                <span className={"ingredient-qty"+("-light" if not dark_mode else "")}>
                    {ingredient.quantity} {ingredient.unit}
                </span>
            </div>
            <div className={"ingredient-meta"+("-light" if not dark_mode else "")}>
                {(
                    <span className={"carb-badge"+("-light" if not dark_mode else "")}>Carbs</span>
                ) if ingredient.carby else None}
                <span className={"cost-label"+("-light" if not dark_mode else "")}>${ingredient.cost.toFixed(2)}</span>
            </div>
        </div>;
}