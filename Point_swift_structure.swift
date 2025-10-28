import Foundation

/// A structure representing a point in 2D space with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a new point with the given x and y coordinates
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    /// Returns a point at the origin (0, 0)
    static let origin = Point(x: 0.0, y: 0.0)
    
    /// Calculates the distance from this point to another point
    func distance(to otherPoint: Point) -> Double {
        let deltaX = self.x - otherPoint.x
        let deltaY = self.y - otherPoint.y
        return sqrt(deltaX * deltaX + deltaY * deltaY)
    }
}

// Example usage:
let point1 = Point(x: 3.0, y: 4.0)
let point2 = Point(x: 0.0, y: 0.0)

print("Point 1: (\(point1.x), \(point1.y))")
print("Point 2: (\(point2.x), \(point2.y))")
print("Distance between points: \(point1.distance(to: point2))")