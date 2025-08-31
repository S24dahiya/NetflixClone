////
////  GlobalHelper2.swift
////  NetflixClone
////f
////  Created by shivam.raj.kanwar on 05/06/25.
////
//
//import Foundation
//
//let expEpsiodeInfo1 = CurrentEpisodeInfo(episodeName: "Pilot", description: "The journey begins with a mysterious twist.", season: 1, epsiode: 1)
//let expVideoURL = URL(string: "https://embed-ssl.wistia.com/deliveries/cc8402e8c16cc8f36d3f63bd29eb82f99f4b5f88/accudvh5jy.mp4")!
//
//let expTrailers: [Trailer] = []
//let exampleMovies: [Movie] = []
//
//let movie1 = Movie(id: UUID().uuidString, name: "Star Force", thumbnailURL: URL(string: "https://picsum.photos/201/301")!, category: ["Sci-fi", "Trending now"], genre: .Action, year: 2022, rating: "TV-14", episode: episodes, noOfSeasons: 1, creators: "J.J. Abrams", casts: "Alice, Bob", accentColor: .blue, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "starForce", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie2 = Movie(id: UUID().uuidString, name: "Laugh Riot", thumbnailURL: URL(string: "https://picsum.photos/202/302")!, category: ["Standup"], genre: .Comedy, year: 2021, rating: "TV-MA", episode: episodes, noOfSeasons: 1, creators: "Dave Chappelle", casts: "Dave, Joe", accentColor: .yellow, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "laughRiot", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie3 = Movie(id: UUID().uuidString, name: "Echoes", thumbnailURL: URL(string: "https://picsum.photos/203/303")!, category: ["New-release"], genre: .Horror, year: 2023, rating: "TV-14", episode: episodes, noOfSeasons: 2, creators: "Sarah Connor", casts: "Tom, Jerry", accentColor: .purple, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "echoes", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie4 = Movie(id: UUID().uuidString, name: "Back Again", thumbnailURL: URL(string: "https://picsum.photos/204/304")!, category: ["Watch it again"], genre: .Action, year: 2020, rating: "TV-PG", episode: episodes, noOfSeasons: 3, creators: "Chris Nolan", casts: "Leo, Hardy", accentColor: .green, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "backAgain", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie5 = Movie(id: UUID().uuidString, name: "Reboot Earth", thumbnailURL: URL(string: "https://picsum.photos/205/305")!, category: ["Sci-fi", "New-release"], genre: .Thriller, year: 2024, rating: "TV-MA", episode: episodes, noOfSeasons: 1, creators: "Neil B", casts: "Carter, Mia", accentColor: .gray, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "rebootEarth", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie6 = Movie(id: UUID().uuidString, name: "The Standups", thumbnailURL: URL(string: "https://picsum.photos/206/306")!, category: ["Standup", "Trending now"], genre: .Comedy, year: 2019, rating: "TV-14", episode: episodes, noOfSeasons: 2, creators: "Jane Doe", casts: "Nate, Tina", accentColor: .orange, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "theStandups", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie7 = Movie(id: UUID().uuidString, name: "Nightfall", thumbnailURL: URL(string: "https://picsum.photos/207/307")!, category: ["New-release", "Watch it again"], genre: .Horror, year: 2022, rating: "TV-MA", episode: episodes, noOfSeasons: 1, creators: "Jordan P", casts: "Eva, Clark", accentColor: .black, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "nightfall", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie8 = Movie(id: UUID().uuidString, name: "Time Machine", thumbnailURL: URL(string: "https://picsum.photos/208/308")!, category: ["Sci-fi", "Watch it again"], genre: .Action, year: 2018, rating: "TV-14", episode: episodes, noOfSeasons: 4, creators: "Doc Brown", casts: "Marty, Doc", accentColor: .blue, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "timeMachine", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//// Repeat similar for movie9 to movie20 with unique names and data
//
//let movie9 = Movie(id: UUID().uuidString, name: "Ghost Lens", thumbnailURL: URL(string: "https://picsum.photos/209/309")!, category: ["Trending now"], genre: .Thriller, year: 2023, rating: "TV-PG", episode: episodes, noOfSeasons: 1, creators: "Lens Crew", casts: "Ghost A, Ghost B", accentColor: .white, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "ghostLens", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//let movie10 = Movie(id: UUID().uuidString, name: "Future Wars", thumbnailURL: URL(string: "https://picsum.photos/210/310")!, category: ["Sci-fi"], genre: .Horror, year: 2024, rating: "TV-MA", episode: episodes, noOfSeasons: 1, creators: "SpaceTime Inc.", casts: "X, Y", accentColor: .red, moreLikeThisMovies: [], trailers: expTrailers, previewImageName: "futureWars", previewVideoURL: expVideoURL, defaultEpsiode: expEpsiodeInfo1)
//
//
//// For brevity, let me know if you want me to continue generating movies 11 to 20 in the same format.
//
//let movie11 = Movie(id: UUID().uuidString, name: "Binary Dreams", thumbnailURL: URL(string: "https://picsum.photos/211/311")!, category: ["Sci-fi", "New-release"], genre: .Horror, year: 2023, rating: "TV-14", episode: episodes, noOfSeasons: 2, creators: "Ada Lovelace", casts: "Alan, Turing", accentColor: .cyan, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "binaryDreams", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie12 = Movie(id: UUID().uuidString, name: "Stage Blazers", thumbnailURL: URL(string: "https://picsum.photos/212/312")!, category: ["Standup", "Watch it again"], genre: .Comedy, year: 2020, rating: "TV-MA", episode: episodes, noOfSeasons: 3, creators: "Comedy Central", casts: "Leo, Amy", accentColor: .yellow, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "stageBlazers", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie13 = Movie(id: UUID().uuidString, name: "The Surge", thumbnailURL: URL(string: "https://picsum.photos/213/313")!, category: ["Trending now"], genre: .Action, year: 2021, rating: "TV-14", episode: episodes, noOfSeasons: 1, creators: "Mike Johnson", casts: "Rick, Morty", accentColor: .orange, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "theSurge", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie14 = Movie(id: UUID().uuidString, name: "Rewired", thumbnailURL: URL(string: "https://picsum.photos/214/314")!, category: ["Watch it again", "Sci-fi"], genre: .Thriller, year: 2022, rating: "TV-MA", episode: episodes, noOfSeasons: 1, creators: "Neural Vision", casts: "Zoe, Ethan", accentColor: .gray, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "rewired", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie15 = Movie(id: UUID().uuidString, name: "Neon Jungle", thumbnailURL: URL(string: "https://picsum.photos/215/315")!, category: ["New-release"], genre: .Action, year: 2023, rating: "TV-MA", episode: episodes, noOfSeasons: 2, creators: "Urban Pulse", casts: "Neo, Luna", accentColor: .pink, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "neonJungle", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie16 = Movie(id: UUID().uuidString, name: "Punchline City", thumbnailURL: URL(string: "https://picsum.photos/216/316")!, category: ["Standup", "New-release"], genre: .Comedy, year: 2024, rating: "TV-14", episode: episodes, noOfSeasons: 1, creators: "StandUp Night", casts: "Chad, Liza", accentColor: .red, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "punchlineCity", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie17 = Movie(id: UUID().uuidString, name: "Code Red", thumbnailURL: URL(string: "https://picsum.photos/217/317")!, category: ["Sci-fi", "Trending now"], genre: .Thriller, year: 2023, rating: "TV-MA", episode: episodes, noOfSeasons: 1, creators: "Cypher Studios", casts: "Ada, Zack", accentColor: .red, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "codeRed", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie18 = Movie(id: UUID().uuidString, name: "Binge Therapy", thumbnailURL: URL(string: "https://picsum.photos/218/318")!, category: ["Watch it again"], genre: .Horror, year: 2020, rating: "TV-PG", episode: episodes, noOfSeasons: 3, creators: "MindMaze", casts: "Nina, Dave", accentColor: .purple, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "bingeTherapy", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie19 = Movie(id: UUID().uuidString, name: "Stand Up Tonight", thumbnailURL: URL(string: "https://picsum.photos/219/319")!, category: ["Standup"], genre: .Comedy, year: 2022, rating: "TV-MA", episode: episodes, noOfSeasons: 1, creators: "Laugh Arena", casts: "Jess, Bryan", accentColor: .yellow, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "standUpTonight", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let movie20 = Movie(id: UUID().uuidString, name: "Galactic Rift", thumbnailURL: URL(string: "https://picsum.photos/220/320")!, category: ["Sci-fi", "Trending now"], genre: .Action, year: 2024, rating: "TV-14", episode: episodes, noOfSeasons: 1, creators: "StarZone", casts: "Nova, Titan", accentColor: .blue, moreLikeThisMovies: [], trailers: exampleTrailers, previewImageName: "galacticRift", previewVideoURL: exampleVideoURL, defaultEpsiode: exampleEpsiodeInfo1)
//
//let allMovies = [movie1, movie2, movie3, movie4, movie5, movie6, movie7, movie8, movie9, movie10 , movie11, movie12, movie13, movie14, movie15, movie16, movie17, movie18, movie19, movie20]
