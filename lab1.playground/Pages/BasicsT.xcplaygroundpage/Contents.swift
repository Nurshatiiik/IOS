import Swift

var firstName: String = "Nurshat"
var lastName: String = "Serik"
//var age: Int = 20
let birthYear: Int = 2005
var isStudent: Bool = true
var height: Double = 1.65
var weight: Double = 53.5
var isMarried: Bool = false
var course: Int = 4
let currentYear: Int = 2025
var age: Int = currentYear - birthYear

var hobby: [String] = ["Running", "watching films"]
var numberOfHobbies: Int = hobby.count
var favoriteNumber: Int = 2
var isHobbyCreative: Bool = true
var favouriteSport: String = "Football"
var favouriteFilm: String = "Gone girl"
var favouriteBook: String = "The Sorrows of Satan"
var favouriteCharacter: String = "Black Widow"
var hobbyIsGoodForHealth: Bool = true
var InterestInProgramming: Bool = false
let heart = "\u{1F496}"
let smile = "\u{1F600}"


let lifeStory = """
My name is \(firstName) \(lastName)\(heart). I am \(age) years old, so I was born in \(birthYear). \
Currently, I am a student in my \(course) year at KBTU. My height is \(height)m and my weight is \(weight)kg. \
Am I married? \(isMarried). My favorite number is \(favoriteNumber), so I have \(numberOfHobbies) hobbies: \(hobby.joined(separator: " and ")). \
Are my hobbies creative? \(isHobbyCreative). Are they good for health? \(hobbyIsGoodForHealth). \
I love \(favouriteSport), because football players are hot. My favorite film is "\(favouriteFilm)", my favorite book is "\(favouriteBook)", \
and my favorite character is \(favouriteCharacter). \
Do I have an interest in programming? \(InterestInProgramming)\(smile).
"""
print(lifeStory)

var goals: String = "gets another higher education, achieves all their goals, earns money and travels a lot"
let angel = "😇"

let futureGoals = """
I see myself as a person who \(goals). Or I have a plan B, my husband \(goals) with me\(angel).
"""
print(futureGoals)
