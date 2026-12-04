# API Integration Summary

## 1. What is a REST API?

A REST API allows two applications to communicate with each other over the internet. It uses HTTP methods to request or send information between a client and a server. APIs commonly exchange data in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. GitHub API Integration

I used the GitHub REST API to retrieve my public GitHub profile information.

API URL:
`https://api.github.com/users/surbhi2007-delhi`

The response was saved in `API/github_profile.json`.

I used the following jq command to extract selected information:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

### Explanation of jq fields

- `.name` – extracts the profile name.
- `.public_repos` – extracts the number of public repositories.
- `.followers` – extracts the follower count.
- `.created_at` – extracts the account creation date.

## 4. JSONPlaceholder API Integration

I used JSONPlaceholder, a free testing API, to retrieve sample post data.

API URL:
`https://jsonplaceholder.typicode.com/posts`

The response was saved in `API/sample_posts.json`.

I used this command to count the number of posts:

```bash
cat API/sample_posts.json | jq length
```

**Output:** 100

## 5. Conclusion

Through this task, I learned how to use curl to retrieve data from REST APIs, save JSON responses into files, and use jq to extract and process specific information. I also understood the basic meaning of HTTP status codes.
