# Flask Deployment on Cisco Modeling Labs (CML)

Déploiement automatisé de deux applications Flask (`flask_app` sur le port `5050` et `flask_app_login` sur le port `5555`) sur une VM Ubuntu (`10.123.0.254`) derrière un routeur Cisco IOSv avec Static PAT (`8050 -> 5050` et `8555 -> 5555`).

## Partie 1 : Environnement virtuel Python (`venv`)
Déploiement des applications dans un environnement virtuel isolé (`/data/.flask_venv`).

## Partie 2 : Conteneurisation Docker
- `flask_app/Dockerfile` : image Python 3.12-slim exposant le port `5050`
- `flask_app_login/Dockerfile` : image Python 3.12-slim exposant le port `5555`
- `deploy_docker.sh` : script d'automatisation construisant les deux images et lançant les conteneurs avec `--restart unless-stopped`

### Utilisation
```bash
./deploy_docker.sh
