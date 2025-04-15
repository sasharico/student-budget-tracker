class DiningBalance {
  double diningDollars;
  double dragonDollars;
  int mealSwipesLeftToday;
  int guestSwipes;

  DiningBalance({
    required this.diningDollars,
    required this.dragonDollars,
    required this.mealSwipesLeftToday,
    required this.guestSwipes,
  });

  void update({
    double? newDiningDollars,
    double? newDragonDollars,
    int? newMealSwipesLeftToday,
    int? newGuestSwipes,
  }) {
    if (newDiningDollars != null) diningDollars = newDiningDollars;
    if (newDragonDollars != null) dragonDollars = newDragonDollars;
    if (newMealSwipesLeftToday != null) mealSwipesLeftToday = newMealSwipesLeftToday;
    if (newGuestSwipes != null) guestSwipes = newGuestSwipes;
  }
}
