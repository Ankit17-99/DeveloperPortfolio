# API Integration and JSON Handling

## 1. Objective
To retrieve data from a public REST API using Python and store the response in JSON format.

## 2. API Used
JSONPlaceholder - a free fake REST API for testing and learning.

## 3. API Endpoint
https://jsonplaceholder.typicode.com/posts/1

## 4. HTTP Method
GET

## 5. Tools and Libraries
- Python 3
- Requests library
- JSON module
- Ubuntu WSL2 terminal

## 6. Implementation
The Python script `fetch_api.py` sends a GET request to the API endpoint.
It checks the response status, converts the response into JSON data,
and saves the result in `post.json`.

## 7. Output
The API returned a post containing:
- User ID
- Post ID
- Title
- Body

The response was successfully saved in API/post.json.

## 8. Conclusion
The practical demonstrates how to access a public REST API,
retrieve JSON data using Python, and store the response in a file.
