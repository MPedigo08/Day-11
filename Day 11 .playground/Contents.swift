import UIKit

struct Car {
    let model: String
    let numbersOfSeats: Int
    private(set) var currentGear: Int
    
    private let minGear = 1
    private let maxGear = 10
    
    init(model: String, numberOfSeats: Int, startingGear: Int = 1) {
        self.model = model
        self.numbersOfSeats = numberOfSeats
        self.currentGear = max(min(startingGear, maxGear), minGear)
    }
    
    mutating func shiftGear(up: Bool) {
        if up {
            guard currentGear < maxGear else {
                print("already at max gear (\(maxGear)).")
                return
            }
            currentGear += 1
        } else {
            guard currentGear > minGear else {
                print("already at min gear (\(minGear)).")
                return
            }
            currentGear -= 1
        }
    }
}
var cool = Car(model: "Toyota Corolla", numberOfSeats: 4)
cool.currentGear 

