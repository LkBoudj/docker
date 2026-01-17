FROM node:20

WORKDIR /app

# Install nodemon globally (simple for learning)
RUN npm i -g nodemon

# Enable polling for Windows bind-mounts (file change detection)
ENV CHOKIDAR_USEPOLLING=true

# Default command
CMD ["nodemon", "--legacy-watch", "index.js"]
