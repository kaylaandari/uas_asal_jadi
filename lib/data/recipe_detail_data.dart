import 'package:project_uts/models/recipe_detail_model.dart';

class RecipeDetailData {
  static List<RecipeDetail> details = [
    RecipeDetail(
      recipeId: "1",
      description:
          "Fluffy pancakes stacked on a plate, topped with strawberries, blueberries, and sweet syrup.",
      servings: 2,
      time: 15,
      kcal: 400,
      ingredients: [
        "1 cup flour",
        "1 tbsp sugar",
        "1 cup milk",
        "1 egg",
        "2 tbsp melted butter",
        "Strawberries",
        "Blueberries",
        "Maple syrup",
      ],
      steps: [
        "In a bowl, mix flour, sugar, baking powder, and salt.",
        "Add milk, egg, and melted butter. Stir until smooth.",
        "Heat a pan over medium heat and pour batter to form pancakes.",
        "Cook until bubbles appear, then flip and  cook the other side.",
        "Stack the pancakes and top with strawberries, blueberries, and syrup.",
      ],
    ),

    RecipeDetail(
      recipeId: "10",
      description:
          "Thick slices of golden French toast drizzled with syrup and lightly dusted with powdered sugar.",
      servings: 2,
      time: 15,
      kcal: 350,
      ingredients: [
        "4 slices thick bread",
        "2 eggs",
        "1/2 cup milk",
        "1 tsp vanilla extract",
        "1 tbsp sugar",
        "Butter",
        "Maple syrup",
        "Powdered sugar",
      ],
      steps: [
        "Whisk eggs, milk, vanilla, and sugar in a bowl.",
        "Dip each bread slice into the mixture.",
        "Cook the bread for 2–3 time on each side until golden.",
        "Serve with syrup and powdered sugar.",
      ],
    ),

    RecipeDetail(
      recipeId: "8",
      description:
          "Fresh romaine lettuce mixed with grilled chicken, crunchy croutons, parmesan cheese, and creamy dressing.",
      servings: 2,
      time: 20,
      kcal: 450,
      ingredients: [
        "romaine lettuce",
        "1 grilled chicken breast (sliced)",
        "1/2 cup croutons",
        "2 tbsp grated parmesan cheese",
        "3 tbsp Caesar dressing",
        "Salt and black pepper",
      ],
      steps: [
        "Wash and chop the romaine lettuce.",
        "Place lettuce in a large bowl.",
        "Add grilled chicken slices and croutons.",
        "Pour Caesar dressing and toss gently.",
        "Sprinkle parmesan cheese, salt, and pepper before serving.",
      ],
    ),

    RecipeDetail(
      recipeId: "19",
      description:
          "A thick berry smoothie served in a bowl and topped with banana slices, strawberries, blueberries, and granola.",
      servings: 1,
      time: 5,
      kcal: 350,
      ingredients: [
        "1 frozen banana",
        "1/2 cup frozen berries",
        "1/2 cup milk (or yogurt)",
        "Granola",
        "Fresh strawberries",
        "Banana slices",
        "Blueberries",
      ],
      steps: [
        "Blend frozen banana, berries, and milk until thick and smooth.",
        "Pour the smoothie into a bowl.",
        "ServAdd toppings: granola, strawberries, banana slices, and blueberries",
        "Serve immediately.",
      ],
    ),

    RecipeDetail(
      recipeId: "6",
      description:
          "A flavorful fried rice dish with shrimp, vegetables, and spices, topped with a sunnyside-up egg.",
      servings: 2,
      time: 20,
      kcal: 430,
      ingredients: [
        "2 cups cooked rice",
        "150 g shrimp (peeled and deveined)",
        "1 egg (for topping)",
        "2 cloves garlic (minced)",
        "2 tbsp cooking oil",
        "2 tbsp soy sauce",
        "1/4 cup diced carrots",
        "1/4 cup chopped green onions",
        "1/4 cup diced bell peppers",
        "Salt and black pepper",
        "Lime wedges (optional for serving)",
      ],
      steps: [
        "Heat oil in a large pan or wok over medium heat.",
        "Sauté garlic until fragrant.",
        "Add shrimp and cook until pink.",
        "Add carrots and bell peppers, stir-fry for 2–3 time.",
        "Add cooked rice and mix well.",
        "Pour soy sauce, then stir-fry until evenly mixed.",
        "Cook a sunny-side-up egg in a separate pan.",
        "Serve fried rice on a plate, top with the egg, garnish with green onions and lime.",
      ],
    ),

    RecipeDetail(
      recipeId: "11",
      description:
          "Crispy fried squid rings served with a flavorful spicy dipping sauce that adds a tangy and slightly hot kick.",
      servings: 2,
      time: 15,
      kcal: 320,
      ingredients: [
        "250 g squid rings",
        "1/2 cup all-purpose flour",
        "1/4 cup cornstarch",
        "1/2 tsp salt",
        "1/2 tsp black pepper",
        "Oil for frying",
        "3 tbsp mayonnaise",
        "1 tbsp chili sauce or hot sauce",
        "1 tsp lemon juice",
        "1/2 tsp garlic powder",
      ],
      steps: [
        "In a bowl, mix flour, cornstarch, salt, and black pepper.",
        "Coat the squid rings evenly with the flour mixture.",
        "Heat oil in a deep pan over medium-high heat.",
        "Fry squid rings for about 2–3 time until golden and crispy.",
        "Remove and drain excess oil on paper towels.",
        "In a small bowl, mix mayonnaise, chili sauce, lemon juice, and garlic powder.",
        "Stir until smooth.",
        "Serve the crispy calamari with the spicy dipping sauce.",
      ],
    ),

    RecipeDetail(
      recipeId: "4",
      description:
          "A refreshing drink made with fresh strawberries and lemon juice, served cold with sliced strawberries and lemons.",
      servings: 2,
      time: 10,
      kcal: 120,
      ingredients: [
        "1 cup fresh strawberries",
        "1/2 cup lemon juice",
        "3 cups cold water",
        "2–3 tbsp sugar or honey",
        "Ice cubes",
        "Strawberry slices (for topping)",
        "Lemon slices (for topping)",
        "Fresh mint leaves (for garnish)",
      ],
      steps: [
        "Blend fresh strawberries until smooth.",
        "In a pitcher, mix the strawberry puree, lemon juice, water, and sugar.",
        "Stir well until the sugar dissolves.",
        "Add ice cubes, sliced strawberries, and lemon slices.",
        "Pour into glasses and garnish with mint leaves on top.",
      ],
    ),

    RecipeDetail(
      recipeId: "17",
      description:
          "A rich and thick chocolate drink served warm and topped with fluffy whipped cream and sprinkle of cocoa powder.",
      servings: 1,
      time: 10,
      kcal: 230,
      ingredients: [
        "2 cups milk",
        "80 g dark chocolate (chopped)",
        "1 tbsp cocoa powder",
        "2 tbsp sugar",
        "1/4 tsp vanilla extract",
        "Whipped cream (for topping)",
        "Cocoa powder (for garnish)",
      ],
      steps: [
        "Heat the milk in a saucepan over medium heat until warm.",
        "Add chopped dark chocolate and stir until melted.",
        "Whisk in cocoa powder and sugar until smooth and thick. Add vanilla extract and mix well.",
        "Pour the hot chocolate into a mug.",
        "Top with whipped cream and sprinkle a little cocoa powder on top.",
      ],
    ),

    RecipeDetail(
      recipeId: "13",
      description:
          "Rich chocolate brownies with gooey and chewy texture. These brownies are dense, moist, and perfect for chocolate lovers.",
      servings: 3,
      time: 35,
      kcal: 220,
      ingredients: [
        "1/2 cup butter (melted)",
        "1 cup sugar",
        "2 eggs",
        "1 tsp vanilla extract",
        "1/3 cup cocoa powder",
        "1/2 cup all-purpose flour",
        "1/4 tsp salt",
        "1/2 cup chocolate chips (optional)",
      ],
      steps: [
        "Preheat the oven to 180°C.",
        "In a bowl, mix melted butter and sugar until smooth.",
        "Add eggs and vanilla extract, then mix well.",
        "Stir in cocoa powder, flour, and salt until combined.",
        "Fold in chocolate chips if using.",
        "Pour the batter into a lined baking pan.",
        "Bake for 20–25 time until the center is set but still soft.",
        "Let cool before cutting into squares.",
      ],
    ),

    RecipeDetail(
      recipeId: "16",
      description:
          "A refreshing sorbet made from blended strawberries, with fresh strawberry halves as topping for extra sweetness.",
      servings: 3,
      time: 4,
      kcal: 120,
      ingredients: [
        "2 cups fresh strawberries",
        "1/3 cup sugar",
        "1 tbsp lemon juice",
        "1/2 cup water",
        "Fresh strawberries (cut in half, for topping)",
      ],
      steps: [
        "Blend the strawberries until smooth to make a puree.",
        "In a bowl, mix the strawberry puree with sugar, lemon juice, and water.",
        "Stir until the sugar fully dissolves.",
        "Pour the mixture into a container.",
        "Freeze for about 3–4 hours, stirring every hour for a smoother texture.",
        "Scoop the sorbet into a bowl.",
        "Stir until smooth.",
        "Top with fresh strawberry halves before serving.",
      ],
    ),
  ];

  static RecipeDetail? getDetail(String id) {
    try {
      return details.firstWhere((d) => d.recipeId == id);
    } catch (e) {
      return null;
    }
  }
}
