# A two-line Docker upgrade

Build a small archive reader on Ubuntu 20.04 amd64 with Docker BuildKit.
The default branch uses Ubuntu packages. Compare it with the [upgrade branch](https://github.com/getpatched/examples/compare/main...docker-libarchive).

```sh
docker build --platform linux/amd64 -t archive-demo .
docker run --rm --network none archive-demo
```

The container prints the installed library version and checks an archive round trip through the libarchive C API from Python. This checks integration, not CVE remediation. The upgrade pins a GetPatched binary by SHA-256. Refresh the URL and digest together for subsequent updates. Restore the original package name and remove ADD to roll back.
