FROM node:22-slim

ENV NODE_ENV=production
WORKDIR /app
RUN chown node:node /app

COPY --chown=node:node package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY --chown=node:node . .

USER node
# The Firebase key arrives as a secret env var; utils/firebase.js requires it as a file.
CMD ["sh", "-c", "printf '%s' \"$FIREBASE_SERVICE_ACCOUNT\" > serviceAccountKey.json && exec node index.js"]
