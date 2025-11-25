# 🗨️ Go RPC Chatroom (Dockerized)

This project contains a simple RPC-based chatroom server written in Go and fully containerized using Docker as required in **Assignment 03**.

The server receives chat messages from connected clients, stores them in memory, and broadcasts the full chat history.

---

## 📦 Project Structure

```
rpc-docker-chat/
│── server.go
│── go.mod
│── Dockerfile
└── README.md
```

---

## 🐳 Docker Hub Image

This project’s Docker image is publicly available on Docker Hub:

👉 **https://hub.docker.com/repository/docker/maze67n/chatroom-rpc/general**

---

## ▶️ How to Run the Docker Image

To pull and run the container:

```bash
docker pull maze67n/chatroom-rpc
docker run -p 1234:1234 maze67n/chatroom-rpc
```

The server will start on:

```
localhost:1234
```

---

## 🛠️ How to Build the Image (Optional)

If you want to rebuild locally:

```bash
docker build -t maze67n/chatroom-rpc .
```

---

## 🚀 How the App Works

- The server listens for RPC calls on port **1234**  
- Clients send messages via `ChatService.SendMessage`
- The server stores messages and returns the full chat history

This is a lightweight demo showcasing Go RPC + Docker containerization.

---