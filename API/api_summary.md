# API Summary

## What is a REST API?

A REST API is a way for two programs to talk to each other over the internet using normal HTTP requests. A client, like my terminal using curl, sends a request to a URL, and the server sends back data, usually in JSON format. Each URL represents a resource, for example a user profile or a list of posts.

## HTTP Status Codes Observed

- **200 OK** means the request was successful and the server returned the data I asked for. I got this when I fetched my GitHub profile and the JSONPlaceholder posts.
- **404 Not Found** means the server is working but the resource I asked for does not exist, for example a GitHub username that is not registered.

## jq Filter Used
