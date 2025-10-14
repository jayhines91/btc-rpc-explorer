FROM node:20 as builder
WORKDIR /workspace
COPY . .
RUN npm install

FROM node:20-alpine
WORKDIR /workspace
COPY --from=builder /workspace .
RUN apk --update add git
# Set default environment variables for Verium
ENV BTCEXP_COIN=VRM
ENV BTCEXP_HOST=0.0.0.0
ENV BTCEXP_PORT=3002
CMD npm start
EXPOSE 3002
