# circlator

[Circlator](https://github.com/sanger-pathogens/circlator) improves and circularizes genome assemblies, especially for bacterial genomes built from long-read data.

## Quick Usage

```bash
docker run --rm docker.io/picotainers/circlator:latest circlator --help
```

## Usage

```bash
# Show help
docker run --rm docker.io/picotainers/circlator:latest circlator --help

# Example command pattern (replace with your assembly inputs)
docker run --rm -v "$(pwd):/data" docker.io/picotainers/circlator:latest \
  circlator all /data/assembly.fasta /data/reads.fastq /data/output
```

## Building

```bash
docker build -t docker.io/picotainers/circlator:latest .
```
