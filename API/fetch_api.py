import requests
import json

url = "https://jsonplaceholder.typicode.com/posts/1"

try:
    response = requests.get(url, timeout=10)
    response.raise_for_status()

    data = response.json()

    with open("API/post.json", "w") as file:
        json.dump(data, file, indent=4)

    print("API request successful!")
    print("Data saved to API/post.json")
    print("Post Title:", data["title"])

except requests.exceptions.RequestException as error:
    print("API request failed:", error)
