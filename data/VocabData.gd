extends Node
class_name VocabData

static var VOCABULARY  := {
	# Numbers from 0 to twelve
	"n0": "NULL", "n1": "EINS", "n2": "ZWEI", "n3": "DREI", "n4": "VIER",
	"n5": "FUENF", "n6": "SECHS", "n7": "SIEBEN", "n8": "ACHT", "n9": "NEUN",
	"n10": "ZEHN", "n11": "ELF", "n12": "ZWOELF",
	# Colors
	"c1": "ROT", "c2": "BLAU", "c3": "GRUEN", "c4": "GELB", 
	"c5": "WEISS", "c6": "SCHWARZ", "c7": "BRAUN", "c8": "ROSA", "c9": "GRAU", "c10": "LILA",
	# Animals
	"a1": "HUND", "a2": "KATZE", "a3": "VOGEL", "a4": "FISCH", "a5": "MAUS",
	"a6": "PFERD", "a7": "KUH", "a8": "SCHAF", "a9": "HUHN", "a10": "BAER",
	"a11": "ENTE", "a12": "HASE", "a13": "ZIEGE", "a14": "ESEL", "a15": "WOLF",
	# Objects 
	"o1": "HAUS", "o2": "BUCH", "o3": "TISCH", "o4": "STUHL", "o5": "TUER",
	"o6": "AUTO", "o7": "BETT", "o8": "LAMPE", "o9": "UHR", "o10": "BILD",
	"o11": "SOFA", "o12": "REGAL", "o13": "SCHRANK", "o14": "TASSE", "o15": "GLAS",
	"o16": "BRIEF", "o17": "ZEITUNG", "o18": "TASCHE", "o19": "KOFFER", "o20": "SCHLUESSEL",
	# Nature
	"t1": "BAUM", "t2": "BLUME", "t3": "SONNE", "t4": "MOND", "t5": "STERN",
	"t6": "BERG", "t7": "SEE", "t8": "WALD", "t9": "GRAS", "t10": "STEIN",
	"t11": "REGEN", "t12": "SCHNEE", "t13": "WIND", "t14": "WOLKE", "t15": "HIMMEL",
	# Food & Drink
	"f1": "BROT", "f2": "WASSER", "f3": "MILCH", "f4": "APFEL", "f5": "EI",
	"f6": "KAESE", "f7": "REIS", "f8": "SALZ", "f9": "ZUCKER", "f10": "BUTTER",
	"f11": "WEIN", "f12": "BIER", "f13": "SAFT", "f14": "KAFFEE", "f15": "TEE",
	"f16": "SUPPE", "f17": "FLEISCH", "f18": "KUCHEN", "f19": "ORANGE", "f20": "BIRNE",
	# Body
	"b1": "KOPF", "b2": "HAND", "b3": "FUSS", "b4": "AUGE", "b5": "NASE",
	"b6": "MUND", "b7": "OHR", "b8": "ARM", "b9": "BEIN", "b10": "HERZ",
	"b11": "HAAR", "b12": "ZAHN", "b13": "FINGER", "b14": "RUECKEN", "b15": "SCHULTER",
	# People & Family
	"p1": "MANN", "p2": "FRAU", "p3": "KIND", "p4": "JUNGE", "p5": "BABY",
	"p6": "VATER", "p7": "MUTTER", "p8": "BRUDER", "p9": "SCHWESTER", "p10": "FREUND",
	"p11": "OMA", "p12": "OPA", "p13": "ONKEL", "p14": "TANTE", "p15": "LEHRER",
	# Adjectives
	"j1": "GUT", "j2": "GROSS", "j3": "KLEIN", "j4": "ALT", "j5": "NEU",
	"j6": "KALT", "j7": "WARM", "j8": "LANG", "j9": "KURZ", "j10": "NETT",
	"j11": "SCHNELL", "j12": "LANGSAM", "j13": "SCHWER", "j14": "LEICHT", "j15": "BILLIG",
	# Places
	"l1": "STADT", "l2": "DORF", "l3": "PARK", "l4": "SCHULE", "l5": "KIRCHE",
	"l6": "MARKT", "l7": "LADEN", "l8": "BAHNHOF", "l9": "HOTEL", "l10": "KINO",
	# Clothes
	"k1": "HEMD", "k2": "HOSE", "k3": "KLEID", "k4": "ROCK", "k5": "JACKE",
	"k6": "SCHUH", "k7": "HUT", "k8": "MANTEL", "k9": "SOCKE", "k10": "PULLOVER",
	# Days & Time
	"d1": "TAG", "d2": "NACHT", "d3": "MONTAG", "d4": "FREITAG", "d5": "SAMSTAG",
	"d6": "SONNTAG", "d7": "HEUTE", "d8": "MORGEN", "d9": "GESTERN", "d10": "JAHR"
}

static var PROMPTS := {
	# Numbers
	"n0": "Zero", "n1": "One", "n2": "Two", "n3": "Three", "n4": "Four",
	"n5": "Five", "n6": "Six", "n7": "Seven", "n8": "Eight", "n9": "Nine",
	"n10": "Ten", "n11": "Eleven", "n12": "Twelve",
	# Colors
	"c1": "Red", "c2": "Blue", "c3": "Green", "c4": "Yellow",
	"c5": "White", "c6": "Black", "c7": "Brown", "c8": "Pink", "c9": "Gray", "c10": "Purple",
	# Animals
	"a1": "Dog", "a2": "Cat", "a3": "Bird", "a4": "Fish", "a5": "Mouse",
	"a6": "Horse", "a7": "Cow", "a8": "Sheep", "a9": "Chicken", "a10": "Bear",
	"a11": "Duck", "a12": "Rabbit", "a13": "Goat", "a14": "Donkey", "a15": "Wolf",
	# Objects
	"o1": "House", "o2": "Book", "o3": "Table", "o4": "Chair", "o5": "Door",
	"o6": "Car", "o7": "Bed", "o8": "Lamp", "o9": "Clock", "o10": "Picture",
	"o11": "Sofa", "o12": "Shelf", "o13": "Cupboard", "o14": "Cup", "o15": "Glass",
	"o16": "Letter", "o17": "Newspaper", "o18": "Bag", "o19": "Suitcase", "o20": "Key",
	# Nature
	"t1": "Tree", "t2": "Flower", "t3": "Sun", "t4": "Moon", "t5": "Star",
	"t6": "Mountain", "t7": "Lake", "t8": "Forest", "t9": "Grass", "t10": "Stone",
	"t11": "Rain", "t12": "Snow", "t13": "Wind", "t14": "Cloud", "t15": "Sky",
	# Food & Drink
	"f1": "Bread", "f2": "Water", "f3": "Milk", "f4": "Apple", "f5": "Egg",
	"f6": "Cheese", "f7": "Rice", "f8": "Salt", "f9": "Sugar", "f10": "Butter",
	"f11": "Wine", "f12": "Beer", "f13": "Juice", "f14": "Coffee", "f15": "Tea",
	"f16": "Soup", "f17": "Meat", "f18": "Cake", "f19": "Orange", "f20": "Pear",
	# Body
	"b1": "Head", "b2": "Hand", "b3": "Foot", "b4": "Eye", "b5": "Nose",
	"b6": "Mouth", "b7": "Ear", "b8": "Arm", "b9": "Leg", "b10": "Heart",
	"b11": "Hair", "b12": "Tooth", "b13": "Finger", "b14": "Back", "b15": "Shoulder",
	# People & Family
	"p1": "Man", "p2": "Woman", "p3": "Child", "p4": "Boy", "p5": "Baby",
	"p6": "Father", "p7": "Mother", "p8": "Brother", "p9": "Sister", "p10": "Friend",
	"p11": "Grandma", "p12": "Grandpa", "p13": "Uncle", "p14": "Aunt", "p15": "Teacher",
	# Adjectives
	"j1": "Good", "j2": "Big", "j3": "Small", "j4": "Old", "j5": "New",
	"j6": "Cold", "j7": "Warm", "j8": "Long", "j9": "Short", "j10": "Nice",
	"j11": "Fast", "j12": "Slow", "j13": "Heavy", "j14": "Light", "j15": "Cheap",
	# Places
	"l1": "City", "l2": "Village", "l3": "Park", "l4": "School", "l5": "Church",
	"l6": "Market", "l7": "Shop", "l8": "Station", "l9": "Hotel", "l10": "Cinema",
	# Clothes
	"k1": "Shirt", "k2": "Pants", "k3": "Dress", "k4": "Skirt", "k5": "Jacket",
	"k6": "Shoe", "k7": "Hat", "k8": "Coat", "k9": "Sock", "k10": "Sweater",
	# Days & Time
	"d1": "Day", "d2": "Night", "d3": "Monday", "d4": "Friday", "d5": "Saturday",
	"d6": "Sunday", "d7": "Today", "d8": "Tomorrow", "d9": "Yesterday", "d10": "Year"
}
