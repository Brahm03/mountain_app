class MountainModel {
    String id;
    String name;
    String description;
    String altitude;
    bool hasDeathZone;
    String location;
    String firstClimber;
    String firstClimbedDate;
    String mountainImg;
    String countryFlagImg;

    MountainModel({
        required this.id,
        required this.name,
        required this.description,
        required this.altitude,
        required this.hasDeathZone,
        required this.location,
        required this.firstClimber,
        required this.firstClimbedDate,
        required this.mountainImg,
        required this.countryFlagImg,
    });

    factory MountainModel.fromJson(Map<String, dynamic> json) => MountainModel(
        id: json["_id"],
        name: json["name"],
        description: json["description"],
        altitude: json["altitude"],
        hasDeathZone: json["has_death_zone"],
        location: json["location"],
        firstClimber: json["first_climber"],
        firstClimbedDate: json["first_climbed_date"],
        mountainImg: json["mountain_img"],
        countryFlagImg: json["country_flag_img"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "description": description,
        "altitude": altitude,
        "has_death_zone": hasDeathZone,
        "location": location,
        "first_climber": firstClimber,
        "first_climbed_date": firstClimbedDate,
        "mountain_img": mountainImg,
        "country_flag_img": countryFlagImg,
    };
}
