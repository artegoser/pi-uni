enum class TravelMode { CAR, FOOT }

data class RoutePoint(
    val address: String, val latitude: Double, val longitude: Double,
)

data class Trip(
    val base: RoutePoint,
    val stops: List<RoutePoint>,
    val mode: TravelMode,
) {
    init { require(stops.size <= 50) }
}

data class Route(
    val points: List<RoutePoint>,
    val distanceMeters: Double,
)

interface RoadNetwork {
    fun distanceMeters(
        from: RoutePoint, to: RoutePoint, mode: TravelMode,
    ): Double?
}

interface RouteCalculator {
    fun calculate(trip: Trip, roads: RoadNetwork): Route?
}
