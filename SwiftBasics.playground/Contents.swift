import UIKit


// constant and variables
var currentLoginAttempt = 0
currentLoginAttempt = 1
currentLoginAttempt = 2


let maximumNumberOfLoginAttempts = 3

//birden fazla degisken tanımlama
var x=0.0, y=0.0, z=0.0

//Type Annotations

let name: String = "Talha"
let age: Int = 24
let price: Double = 19.99
let isActive: Bool = true

 //Ne zaman type annotation yazılır?
// deger sonradan atanacaksa annotation yazarız

var message: String
message = "HELLLOO"


//SEMİCOLONS
//aynı satırda bırden fazla kod yazmamızı sağlar
let cat = "🐱"; print(cat)

//Data Types

//ınt
let yas = 12

// type annotatıons
let count: Int = 10

//float double
let speed: Float = 12.5
let pricee: Double = 19.99
//double kullan

var usernamee: String? = nil
 let display = usernamee ?? "unknown"

print(display)


//STRİNGS

let firstName = "Talha"
let lastName = "Pakdil"

let fullName = firstName + " " + lastName

//Tuple / Demet Yapısı

let status = (code: 200, message: "OK")

print(status.code)
print(status.message)


