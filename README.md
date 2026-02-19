# 🎈 Blank app template

A simple Streamlit app template for you to modify!

[![Open in Streamlit](https://static.streamlit.io/badges/streamlit_badge_black_white.svg)](https://blank-app-template.streamlit.app/)

### How to run it on your own machine

1. Install the requirements

   ```
   $ pip install -r requirements.txt
   ```

2. Run the app

   ```
   $ streamlit run streamlit_app.py
   ```

## Docker image (CI publishes to GitHub Container Registry)

If the repository runs the included GitHub Actions workflow, the image will be published to GitHub Container Registry as `ghcr.io/<owner>/blank-app`.

Pull and run the published image:

```
# replace <owner> with your GitHub user or org (the repository owner)
docker pull ghcr.io/<owner>/blank-app:latest
docker run -p 8501:8501 ghcr.io/<owner>/blank-app:latest
```

Or build locally with the included `Dockerfile`:

```
docker build -t blank-app .
docker run -p 8501:8501 blank-app
```
