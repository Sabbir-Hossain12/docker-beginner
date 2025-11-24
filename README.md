# Save the code as Dockerfile.

# Build the image:
`` docker build -t hello  .  ``

### docker build → Tells Docker to create a new image.

### -t hello → Names (tags) the image as hello.

### . → Tells Docker to use the current directory (where your Dockerfile is located) as the build context.


# Run the container:
``docker run -d -p 80:80  hello``

### docker run → Starts a new container

### -d → Runs the container in detached mode (in the background)

### -p 80:80 → Maps port 80 on your computer → to → port 80 inside the container

### hello → The name of the image to run (the one you built)

## List of Docker commands and syntax, from beginner basics to advanced usage.
1. Docker Image Commands

Build an image
``docker build -t image_name .``

List images
``docker images``

Remove an image
``docker rmi image_name``

Pull image from registry
``docker pull image_name``

Tag image
``docker tag source_image new_name:tag``

🐳 2. Docker Container Commands

Run a container
``docker run image_name``

Run in background (detached)
``docker run -d image_name``

Run with port mapping
``docker run -d -p host_port:container_port image_name``

Run with volume
``docker run -v host_path:container_path image_name``

Assign name to container
``docker run --name myapp image_name``

List running containers
``docker ps``

List ALL containers
``docker ps -a``

Stop a container
``docker stop container_id``

Start a container
``docker start container_id``

Restart container
``docker restart container_id``

Remove container
``docker rm container_id``

🐳 3. Inspect / Logs / Debug

View logs
``docker logs container_id``

Follow logs in realtime
``docker logs -f container_id``

Inspect container details
``docker inspect container_id``

Enter running container (shell)
``docker exec -it container_id bash``


Or for Alpine:
``docker exec -it container_id sh``

🐳 4. Docker Volume Commands

List volumes
``docker volume ls``

Create volume
``docker volume create myvolume``

Remove volume
``docker volume rm myvolume``

🐳 5. Docker Network Commands

List networks
``docker network ls``

Create a network
``docker network create mynet``

Connect a container to a network
``docker network connect mynet container_name``

Remove a network
``docker network rm mynet``

🐳 6. Docker Compose Commands

Start all services
``docker compose up``

Start in background
``docker compose up -d``

Stop all services
``docker compose down``

Rebuild images
``docker compose up --build``

List compose services
``docker compose ps``

🐳 7. Docker System Commands (Cleanup)

Clean unused containers, images, networks
``docker system prune``

Clean EVERYTHING (dangerous!)
``docker system prune -a --volumes``

Disk usage summary
``docker system df``
