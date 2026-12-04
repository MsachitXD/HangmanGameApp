//
//  HangmanData.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 30/11/26.
//

//
//  HangmanData.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 30/11/26.
//

import Foundation

struct HangmanData {

    // MARK: - Levels
    static let levels: [Level] = [
        Level(id: "easy",       label: "Easy",
              description: "Short simple words",     minLen: 3, maxLen: 5),
        Level(id: "medium",     label: "Medium",
              description: "Medium length words",    minLen: 6, maxLen: 8),
        Level(id: "hard",       label: "Hard",
              description: "Long challenging words",  minLen: 8, maxLen: 11),
        Level(id: "impossible", label: "Impossible",
              description: "Very long tricky words",  minLen: 9, maxLen: 99),
        Level(id: "random",     label: "Random",
              description: "Any word, any length!",   minLen: 1, maxLen: 99), // ← ADD
    ]
    
    // MARK: - Categories
    static let categories: [Category] = [

        // ── Sports ──
        Category(id: "sports", label: "Sports", icon: "⚽", words: [
            // Easy (3-5)
            "RUN", "BAT", "NET", "SKI", "GYM",
            "SWIM", "KICK", "JUMP", "BALL", "RACE",
            "GOLF", "DIVE", "PASS", "SHOT", "GOAL",
            "SPIN", "FLIP", "PUSH", "PULL", "TOSS",
            // Medium (6-8)
            "SOCCER", "TENNIS", "BOXING", "HOCKEY", "RACING",
            "CRICKET", "CYCLING", "SURFING", "ARCHERY", "FISHING",
            "ROWING", "FENCING", "HUNTING", "SAILING", "KARATE",
            "SQUASH", "HURDLES", "BOWLING", "JUDO", "RUGBY",
            // Hard (8-11)
            "FOOTBALL", "BASEBALL", "SWIMMING", "MARATHON", "CLIMBING",
            "HANDBALL", "TRIATHLON", "WRESTLING", "DECATHLON", "DISCUS",
            // Impossible (9+)
            "BASKETBALL", "VOLLEYBALL", "GYMNASTICS", "CHAMPIONSHIP", "SKATEBOARD",
            "BADMINTON", "TAEKWONDO", "MOTOCROSS", "PARAGLIDING", "SNOWBOARDING",
        ]),

        // ── Science ──
        Category(id: "science", label: "Science", icon: "🔬", words: [
            // Easy (3-5)
            "ATOM", "GENE", "CELL", "HEAT", "WAVE",
            "MASS", "FORCE", "LIGHT", "SOUND", "WATER",
            "ACID", "BASE", "IRON", "GOLD", "RUST",
            "MOON", "STAR", "SOIL", "ROCK", "WIND",
            // Medium (6-8)
            "ENERGY", "ROCKET", "PLANET", "MAGNET", "OXYGEN",
            "CARBON", "PROTON", "NEUTRON", "NUCLEUS", "GRAVITY",
            "FOSSIL", "LIQUID", "PLASMA", "PHOTON", "BOTANY",
            "COMET", "METEOR", "FUNGUS", "POLLEN", "VACUUM",
            // Hard (8-11)
            "SKELETON", "ASTEROID", "MOLECULE", "ELECTRON", "CHEMICAL",
            "ORGANISM", "BACTERIA", "DIAGNOSE", "TITANIUM", "RADIATION",
            // Impossible (9+)
            "TELESCOPE", "LABORATORY", "EXPERIMENT", "ATMOSPHERE", "MICROSCOPE",
            "EVOLUTION", "ECOSYSTEM", "COMBUSTION", "THERMOMETER", "PSYCHOLOGY",
        ]),

        // ── Animals ──
        Category(id: "animals", label: "Animals", icon: "🐾", words: [
            // Easy (3-5)
            "CAT", "DOG", "COW", "LION", "BEAR",
            "FROG", "DEER", "WOLF", "DUCK", "FISH",
            "CRAB", "GOAT", "MULE", "SWAN", "WORM",
            "TOAD", "WASP", "MOTH", "LYNX", "NEWT",
            // Medium (6-8)
            "MONKEY", "PARROT", "RABBIT", "TURTLE", "DONKEY",
            "JAGUAR", "FALCON", "PENGUIN", "DOLPHIN", "GORILLA",
            "LIZARD", "PIGEON", "TURKEY", "SALMON", "COUGAR",
            "TOUCAN", "IGUANA", "WEASEL", "BADGER", "OYSTER",
            // Hard (8-11)
            "ELEPHANT", "CROCODILE", "BUTTERFLY", "SCORPION", "KANGAROO",
            "HEDGEHOG", "FLAMINGO", "SQUIRREL", "MONGOOSE", "PLATYPUS",
            // Impossible (9+)
            "CHIMPANZEE", "RHINOCEROS", "ORANGUTAN", "HIPPOPOTAMUS", "SALAMANDER",
            "WOODPECKER", "BARRACUDA", "PORCUPINE", "CHAMELEON", "TARANTULA",
        ]),

        // ── Countries ──
        Category(id: "countries", label: "Countries", icon: "🌍", words: [
            // Easy (3-5)
            "CUBA", "IRAN", "PERU", "IRAQ", "CHAD",
            "INDIA", "CHINA", "JAPAN", "ITALY", "SPAIN",
            "MALI", "TOGO", "LAOS", "FIJI", "OMAN",
            "NIGER", "KENYA", "GHANA", "EGYPT", "NEPAL",
            // Medium (6-8)
            "FRANCE", "BRAZIL", "MEXICO", "RUSSIA", "CANADA",
            "TURKEY", "GREECE", "SWEDEN", "NORWAY", "POLAND",
            "JORDAN", "KUWAIT", "ISRAEL", "SERBIA", "UKRAINE",
            "PANAMA", "ANGOLA", "ZAMBIA", "SENEGAL", "MYANMAR",
            // Hard (8-11)
            "AUSTRALIA", "ARGENTINA", "INDONESIA", "PORTUGAL", "MALAYSIA",
            "THAILAND", "ETHIOPIA", "COLOMBIA", "CAMEROON", "TANZANIA",
            // Impossible (9+)
            "NETHERLANDS", "SWITZERLAND", "PHILIPPINES", "MOZAMBIQUE", "BANGLADESH",
            "LUXEMBOURG", "KYRGYZSTAN", "TAJIKISTAN", "AZERBAIJAN", "SINGAPORE",
        ]),

        // ── Food ──
        Category(id: "food", label: "Food", icon: "🍕", words: [
            // Easy (3-5)
            "RICE", "CAKE", "MILK", "SOUP", "EGGS",
            "MEAT", "FISH", "CORN", "TACO", "TOFU",
            "BEEF", "PORK", "LAMB", "MAYO", "JAM",
            "BUN", "RYE", "OAT", "FIG", "YAM",
            // Medium (6-8)
            "BURGER", "PIZZA", "MANGO", "COFFEE", "NOODLE",
            "YOGURT", "WAFFLE", "BISCUIT", "POPCORN", "PRETZEL",
            "COOKIE", "MUFFIN", "HOTDOG", "FALAFEL", "SAMOSA",
            "LENTIL", "ALMOND", "PAPAYA", "CHERRY", "QUINOA",
            // Hard (8-11)
            "SANDWICH", "CHOCOLATE", "SPAGHETTI", "CROISSANT", "MEATBALL",
            "DUMPLING", "TORTILLA", "MACARONI", "BROCCOLI", "TIRAMISU",
            // Impossible (9+)
            "CHEESECAKE", "WATERMELON", "STRAWBERRY", "BLUEBERRY", "GINGERBREAD",
            "GUACAMOLE", "QUESADILLA", "CAPPUCCINO", "BRUSCHETTA", "RATATOUILLE",
        ]),

        // ── Movies ──
        Category(id: "movies", label: "Movies", icon: "🎬", words: [
            // Easy (3-5)
            "FILM", "CAST", "PLOT", "HERO", "ROLE",
            "SCENE", "DRAMA", "ACTOR", "AWARD", "STAGE",
            "CLIP", "REEL", "STAR", "TAKE", "SHOT",
            "EPIC", "SAGA", "NOIR", "CULT", "IDOL",
            // Medium (6-8)
            "COMEDY", "HORROR", "ACTION", "FROZEN", "BATMAN",
            "TITANIC", "PIRATES", "WESTERN", "FANTASY", "ROMANCE",
            "SHINING", "GREASE", "MATRIX", "AVATAR", "ALIENS",
            "GODFATHER", "ROCKY", "JAWS", "PSYCHO", "ALIEN",
            // Hard (8-11)
            "AVENGERS", "GLADIATOR", "INCEPTION", "SPIDERMAN", "INTERSTELLAR",
            "CINDERELLA", "WOLVERINE", "BRAVEHEART", "SHAWSHANK", "RATATOUILLE",
            // Impossible (9+)
            "TERMINATOR", "TRANSFORMER", "INCREDIBLES", "JURASSIC", "GHOSTBUSTERS",
            "APOCALYPSE", "ENDGAME", "DARKNIGHT", "SCHINDLER", "GOODFELLAS",
        ]),

        // ── Technology ──
        Category(id: "tech", label: "Technology", icon: "💻", words: [
            // Easy (3-5)
            "APP", "BUG", "CODE", "DATA", "FILE",
            "WIFI", "CHIP", "BYTE", "DISK", "PORT",
            "RAM", "CPU", "GPU", "USB", "API",
            "LOOP", "HASH", "NODE", "GRID", "ICON",
            // Medium (6-8)
            "IPHONE", "LAPTOP", "SERVER", "ROUTER", "PYTHON",
            "GOOGLE", "SAFARI", "CURSOR", "GITHUB", "ANDROID",
            "CAMERA", "SCREEN", "TABLET", "MODEM", "BINARY",
            "COOKIE", "DOMAIN", "FILTER", "WIDGET", "PLUGIN",
            // Hard (8-11)
            "KEYBOARD", "DATABASE", "INTERNET", "SOFTWARE", "HARDWARE",
            "DOWNLOAD", "FIREWALL", "TERMINAL", "COMPILER", "ETHERNET",
            // Impossible (9+)
            "BLUETOOTH", "PROCESSOR", "ALGORITHM", "JAVASCRIPT", "DEVELOPER",
            "CYBERSECURITY", "BLOCKCHAIN", "METAVERSE", "SMARTWATCH", "ARTIFICIAL",
        ]),

        // ── Music ──
        Category(id: "music", label: "Music", icon: "🎵", words: [
            // Easy (3-5)
            "BEAT", "SONG", "BASS", "NOTE", "ROCK",
            "JAZZ", "DRUM", "TUNE", "BAND", "SOLO",
            "HYMN", "RAP", "POP", "FOLK", "SOUL",
            "RIFF", "CLAP", "SING", "HARP", "LUTE",
            // Medium (6-8)
            "GUITAR", "VIOLIN", "SINGER", "REGGAE", "CHORUS",
            "HIPHOP", "MELODY", "RHYTHM", "CONCERT", "PODCAST",
            "FLUTE", "PIANO", "OPERA", "ALBUM", "STUDIO",
            "BRIDGE", "TREBLE", "BALLAD", "LYRICS", "OCTAVE",
            // Hard (8-11)
            "SYMPHONY", "PLAYLIST", "MICROPHONE", "CLASSICAL", "ACOUSTIC",
            "HARMONICA", "CONDUCTOR", "ORCHESTRA", "TURNTABLE", "BACKSTAGE",
            // Impossible (9+)
            "SAXOPHONE", "ELECTRONIC", "HARMONICS", "SOUNDTRACK", "HEADPHONES",
            "DRUMSTICKS", "MAINSTREAM", "SYNTHESIZER", "COMPOSITION", "PERFORMANCE",
        ]),

        // ── Nature ──
        Category(id: "nature", label: "Nature", icon: "🌿", words: [
            // Easy (3-5)
            "TREE", "LAKE", "RAIN", "WIND", "SNOW",
            "LEAF", "ROCK", "CAVE", "HILL", "SAND",
            "MIST", "DUNE", "REEF", "POND", "MOSS",
            "TWIG", "FERN", "CLAY", "LAVA", "TIDE",
            // Medium (6-8)
            "FOREST", "DESERT", "JUNGLE", "FLOWER", "STREAM",
            "CANYON", "VALLEY", "BREEZE", "GLACIER", "VOLCANO",
            "MEADOW", "SWAMP", "TUNDRA", "RAPIDS", "LAGOON",
            "AURORA", "MANGROVE", "ESTUARY", "PLATEAU", "SUMMIT",
            // Hard (8-11)
            "MOUNTAIN", "RAINFALL", "SUNSHINE", "WATERFALL", "LIGHTNING",
            "ERUPTION", "BLIZZARD", "MONSOON", "STALACTITE", "WHIRLPOOL",
            // Impossible (9+)
            "RAINFOREST", "EARTHQUAKE", "ATMOSPHERE", "HURRICANE", "ECOSYSTEM",
            "WILDERNESS", "THUNDERSTORM", "AVALANCHE", "LANDSCAPE", "PERMAFROST",
        ]),

        // ── Human Body ──
        Category(id: "body", label: "Human Body", icon: "🫀", words: [
            // Easy (3-5)
            "ARM", "LEG", "EAR", "EYE", "JAW",
            "KNEE", "NECK", "SHIN", "WRIST", "CHEST",
            "RIB", "HIP", "TOE", "LIP", "GUM",
            "VEIN", "BONE", "SKIN", "HAIR", "NAIL",
            // Medium (6-8)
            "FINGER", "MUSCLE", "TONGUE", "KIDNEY", "STOMACH",
            "ELBOW", "THROAT", "TEMPLE", "NOSTRIL", "EYEBROW",
            "BLADDER", "EARDRUM", "TONSIL", "PALATE", "CORNEA",
            "TEMPLE", "BICEP", "PELVIS", "TENDON", "RETINA",
            // Hard (8-11)
            "SKELETON", "BACKBONE", "SHOULDER", "FOREHEAD", "KNEECAP",
            "LIGAMENT", "MEMBRANE", "PANCREAS", "APPENDIX", "CEREBRUM",
            // Impossible (9+)
            "INTESTINE", "COLLARBONE", "FINGERNAIL", "THUMBNAIL", "DIAPHRAGM",
            "CEREBELLUM", "ESOPHAGUS", "CARTILAGE", "TONSILLITIS", "HEMORRHAGE",
        ]),
    ]

    // MARK: - Random Word
    static func randomWord(level: Level, category: Category) -> String {
        let filtered = category.words.filter {
            $0.count >= level.minLen && $0.count <= level.maxLen
        }
        let word = (filtered.isEmpty ? category.words : filtered).randomElement() ?? "SWIFT"
        return word.uppercased()
    }
    
    // MARK: - Random Word (any level)
    static func randomWordAny(category: Category) -> String {
        return category.words.randomElement()?.uppercased() ?? "SWIFT"
    }
}
