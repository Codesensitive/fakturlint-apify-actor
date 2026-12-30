FROM apify/actor-node:22

COPY --chown=myuser:myuser package.json ./
RUN npm install --omit=dev --omit=optional \
    && echo "Installed NPM packages:" \
    && (npm list --omit=dev --all || true) \
    && echo "Node.js version:" \
    && node --version

COPY --chown=myuser:myuser dist/actor-bundle.mjs ./dist/actor-bundle.mjs

CMD ["node", "dist/actor-bundle.mjs"]
