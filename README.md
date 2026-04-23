# circlator
Small source-built container for `circlator`.

## Quick Usage

```bash
# Pull the image
docker pull docker.io/picotainers/circlator:latest

# Run the tool
docker run --rm docker.io/picotainers/circlator:latest circlator --help
```

## Run with mounted local data

```bash
docker run --rm -v "$(pwd):/data" docker.io/picotainers/circlator:latest circlator --help
```
