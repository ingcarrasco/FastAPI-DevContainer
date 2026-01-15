<div align="center">

  <h1>⚡ FastAPI DevContainer ⚡</h1>
  
  <p>
    <b>Development environment on steroids. Code locally, update instantly.</b>
  </p>

  <p>
    <a href="https://fastapi.tiangolo.com">
      <img src="https://img.shields.io/badge/FastAPI-005571?style=for-the-badge&logo=fastapi" alt="FastAPI" />
    </a>
    <a href="https://www.python.org">
      <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python" />
    </a>
    <a href="https://www.docker.com">
      <img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker" />
    </a>
    <a href="https://www.uvicorn.org">
      <img src="https://img.shields.io/badge/Uvicorn-Hot_Reload-20232A?style=for-the-badge&logo=gunicorn&logoColor=white" alt="Uvicorn" />
    </a>
  </p>
</div>

---

## 🧐 About The Project

Tired of rebuilding your Docker image every time you fix a typo? **This project is the solution.**

It is a pre-configured template designed to create a seamless bridge between your **Host Machine** (where you type code) and the **Docker Container** (where the code runs). 

### ✨ Key Features
* **Live Hot-Reload:** Uses Uvicorn watchers to detect changes instantly.
* **Volume Mapping:** Your local `./app` folder is mirrored inside the container.
* **Lightweight:** Based on `python:slim` images for fast build times.
* **Zero-Config:** Just `docker-compose up` and you are ready to code.

---

## 🗺️ The Architecture

The magic happens via Docker Volumes. We punch a hole through the container isolation to let your code breathe.

```text
📂 project-root
 ├── 📜 Dockerfile             # The blueprint for the container
 ├── 🐳 docker-compose.yml     # The orchestrator (Volume & Ports)
 ├── 📦 requirements.txt       # Python dependencies
 └── 📂 app                    # 🚧 YOUR WORKSPACE 🚧
      ├── 🐍 main.py           # The entry point
      └── 🐍 __init__.py

```
---

## 🚀 Ignite the Engines

Follow these steps to get your dev environment running in seconds.

### 1. Prerequisites

* Docker & Docker Compose installed on your machine.
* A code editor (VS Code recommended).

### 2. Launch

Clone this repo and run the following command in your terminal:

```bash
docker-compose up --build
```

### 3. Verify

Open your browser and navigate to:

> **http://localhost:8000**

You should see the JSON response.

---

## 🛠️ How to Develop (The Workflow)

1. Keep the terminal running with Docker.
2. Open `app/main.py` in your favorite local editor.
3. Change the return message:
```python
return {"message": "I just hacked the matrix!"}
```


4. **Save the file.**
5. Check your terminal; you will see:
> `WARNING:  WatchFiles detected changes in 'app/main.py'. Reloading...`


6. Refresh your browser. **Boom.** The changes are live.

---

## 📦 Adding New Packages

Since the container runs in isolation, if you need to add a new library (e.g., `requests` or `sqlalchemy`):

1. Add the package to `requirements.txt`.
2. Stop the container (`Ctrl+C`).
3. Rebuild to install the new dependency:
```bash
docker-compose up --build
```



---

<div align="center">
<sub>Built with ❤️ and Caffeine by <a href="https://github.com/ingcarrasco" target="_blank">@ingcarrasco</a></sub>
</div>

```