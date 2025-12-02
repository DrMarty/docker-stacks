$image_name = "python-conda-dev"
docker build -t $image_name .
docker run --rm -it $image_name
docker rmi $image_name