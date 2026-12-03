.carModels
| sort_by(-.enginePower)
| map({
    model: .modelName.en,
    enginePower,
    inStock: ([.cars[]? | select(.dealer)] | length),
    sold: ([.cars[]? | select(.buyer)] | length)
  })
