class DiningBalance {
  double diningDollars;
  double dragonDollars;
  int mealSwipesLeftToday;
  int guestSwipes;

  DiningBalance({ // constructor
    required this.diningDollars,
    required this.dragonDollars,
    required this.mealSwipesLeftToday,
    required this.guestSwipes,
  });

  void update({
    double? newDiningDollars, // works with decimals
    double? newDragonDollars,
    int? newMealSwipesLeftToday, // works with integers
    int? newGuestSwipes,
  }) {
    if (newDiningDollars != null) diningDollars = newDiningDollars; // updates the value if it is nott null
    if (newDragonDollars != null) dragonDollars = newDragonDollars;
    if (newMealSwipesLeftToday != null) mealSwipesLeftToday = newMealSwipesLeftToday;
    if (newGuestSwipes != null) guestSwipes = newGuestSwipes;
  }
}
