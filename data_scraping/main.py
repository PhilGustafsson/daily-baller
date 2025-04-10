import requests


# FotMob API League IDs of notable leagues
LEAGUES = [
    47,  # Premier League
    87,  # LaLiga
    54,  # Bundesliga
    53,  # Ligue 1
    55,  # Serie A
]

EXTERNAL_TROPHIES = [
    42,  # UEFA Champions League
    73,  # UEFA Europa League
    77,  # FIFA World Cup
]

# PLAYERS = [
#     961995,  # Bukayo Saka
#     1077894,  # Bellingham
#     184138,  # Antoine Griezmann
#     93447,  # Robert Lewandowski
#     769895,  # Matthijs de Ligt
#     194165,  # Harry Kane
#     155066,  # Juan Cuadrado
#     181276,  # Romelu Lukaku
#     701154,  # Kylian Mbappé
# ]


def get_request(url):
    headers = {
        "authority": "www.fotmob.com",
        "referer": "https://www.fotmob.com/sv/players/1580528/raul-asencio",
        "X-Mas": "eyJib2R5Ijp7InVybCI6Ii9hcGkvbGVhZ3Vlcz9pZD00NyZjY29kZTM9U1dFIiwiY29kZSI6MTc0NDEyMjE4ODQ1MiwiZm9vIjoicHJvZHVjdGlvbjo4Y2M5ZDMwMDBmNzhkNmNkOWFmZWUzZTI0ZTYwODQ2YTY3NzEzZWNjLXVuZGVmaW5lZCJ9LCJzaWduYXR1cmUiOiIyMEExMURBODI2QzdBQzZCNUE2Mjk3M0FFMTAxODAwMSJ9",
    }
    response = requests.get(url, headers=headers)
    if response.status_code == 200:
        data = response.json()
        return data
    else:
        print(f"Error: {response.status_code}")


def export_league_data_json(league_id):
    club_ids = []

    # make request to FotMob API

    league_data = {
        "image_url": f"https://images.fotmob.com/image_resources/logo/leaguelogo/dark/{league_id}.png",
        "league_id": league_id,
    }

    # team_id = 8650
    # team_logo_url = (
    #     f"https://images.fotmob.com/image_resources/logo/teamlogo/{team_id}_small.png"
    # )


def main():
    for i in range(480790, 481790, 1):
        url = f"https://www.fotmob.com/api/playerData?id={i}"


if __name__ == "__main__":
    main()
