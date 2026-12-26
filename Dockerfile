FROM maheshivara/sf3000-toolchain:latest

COPY src /SDLPoP/src
COPY vendored /SDLPoP/vendored

WORKDIR /SDLPoP/src

ENTRYPOINT ["make","-f", "Makefile.sf3000"]
CMD ["all","-j4"]
